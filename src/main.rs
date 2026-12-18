// Fonty jsou zabudované přímo do programu, aby nezáleželo na fontech v systému.
const NOTO_SANS_REGULAR: &[u8] = include_bytes!("../assets/fonts/NotoSans-Regular.ttf");
const NOTO_SANS_ITALIC: &[u8] = include_bytes!("../assets/fonts/NotoSans-Italic.ttf");
const NOTO_SANS_BOLD: &[u8] = include_bytes!("../assets/fonts/NotoSans-Bold.ttf");
const NOTO_SANS_BOLD_ITALIC: &[u8] = include_bytes!("../assets/fonts/NotoSans-BoldItalic.ttf");
const NOTO_SANS_MATH: &[u8] = include_bytes!("../assets/fonts/NotoSansMath-Regular.ttf");

const KARTICKY_SOURCE: &str = include_str!("karticky.typ");

// Adresář s balíčky, relativně k aktuálnímu pracovnímu adresáři.
const DECKS_DIR: &str = "balicky";

const CARD_KINDS: [&str; 6] = ["definice", "veta", "lemma", "tvrzeni", "dusledek", "postup"];

// Adresář s výsledky učení, relativně k aktuálnímu pracovnímu adresáři.
const RESULTS_DIR: &str = "vysledky";

// Výchozí parametry FSRS-6 (w0 až w20).
const FSRS_PARAMETERS: [f64; 21] = [
    0.212, 1.2931, 2.3065, 8.2956, 6.4133, 0.8334, 3.0194, 0.001, 1.8722, 0.1666, 0.796,
    1.4835, 0.0614, 0.2629, 1.6483, 0.6014, 1.8729, 0.5425, 0.0912, 0.0658, 0.1542,
];

// Cílová pravděpodobnost vybavení kartičky v den, kdy je na řadě.
const DESIRED_RETENTION: f64 = 0.9;

// Nejvyšší počet nových kartiček v jednom zkoušení.
const MAX_NEW_CARDS: usize = 5;

// Prostředí pro překlad jednoho balíčku. Hlavní soubor jen nastaví vzhled a vloží balíček,
// soubor karticky.typ je zabudovaný. K jiným souborům nemá Typst přístup.
struct TypstWorld {
    library: typst::utils::LazyHash<typst::Library>,
    book: typst::utils::LazyHash<typst::text::FontBook>,
    fonts: Vec<typst::text::Font>,
    main: typst::syntax::Source,
    karticky: typst::syntax::Source,
    deck: typst::syntax::Source,
}

impl typst::World for TypstWorld {
    fn library(&self) -> &typst::utils::LazyHash<typst::Library> {
        &self.library
    }

    fn book(&self) -> &typst::utils::LazyHash<typst::text::FontBook> {
        &self.book
    }

    fn main(&self) -> typst::syntax::FileId {
        self.main.id()
    }

    fn source(&self, id: typst::syntax::FileId) -> typst::diag::FileResult<typst::syntax::Source> {
        if id == self.main.id() {
            Ok(self.main.clone())
        } else if id == self.karticky.id() {
            Ok(self.karticky.clone())
        } else if id == self.deck.id() {
            Ok(self.deck.clone())
        } else {
            Err(typst::diag::FileError::AccessDenied)
        }
    }

    fn file(&self, _id: typst::syntax::FileId) -> typst::diag::FileResult<typst::foundations::Bytes> {
        Err(typst::diag::FileError::AccessDenied)
    }

    fn font(&self, index: usize) -> Option<typst::text::Font> {
        self.fonts.get(index).cloned()
    }

    fn today(&self, _offset: Option<typst::foundations::Duration>) -> Option<typst::foundations::Datetime> {
        None
    }
}

struct Card {
    id: String,
}

// Stav kartičky podle FSRS-6 po posledním opakování. Nová kartička stav nemá.
#[derive(Clone, Copy, Debug, serde::Serialize, serde::Deserialize)]
struct CardState {
    // Obtížnost od 1 do 10.
    difficulty: f64,
    // Stabilita ve dnech, tedy za jak dlouho klesne pravděpodobnost vybavení na 90 %.
    stability: f64,
    #[serde(with = "time::serde::rfc3339")]
    last_review: time::OffsetDateTime,
}

// Obsah souboru s výsledky balíčku. Stavy podle id kartiček, zůstávají v něm i stavy kartiček,
// které už v balíčku nejsou, aby se neztratily například při dočasném zakomentování kartičky.
#[derive(Clone, Debug, serde::Serialize, serde::Deserialize)]
struct DeckResults {
    cards: std::collections::BTreeMap<String, CardState>,
}

// Úspěšně načtený balíček. Strana 0 přeloženého dokumentu je popis balíčku,
// kartička s indexem i má líc na straně 1 + 2 * i a rub na straně 2 + 2 * i.
struct LoadedDeck {
    name: String,
    cards: Vec<Card>,
    document: typst_layout::PagedDocument,
    results: DeckResults,
}

struct Deck {
    // Název souboru bez přípony.
    id: String,
    // Načtený balíček nebo popis chyby pro uživatele.
    loaded: Result<LoadedDeck, String>,
}

// Počty kartiček podle prvního hodnocení během zkoušení.
#[derive(Clone, Copy, Debug)]
struct Results {
    again: usize,
    hard: usize,
    good: usize,
}

enum Screen {
    Selection,
    Exam {
        // Indexy kartiček, které se ještě budou zkoušet. První je právě zkoušená kartička,
        // kartička ohodnocená „Znovu“ se zařadí na konec.
        queue: std::collections::VecDeque<usize>,
        answer_shown: bool,
        // Zda už byla kartička ohodnocena, do výsledků se počítá jen první hodnocení.
        rated: Vec<bool>,
        results: Results,
        // Počet kartiček na začátku zkoušení.
        card_count: usize,
    },
    Summary { results: Results, card_count: usize },
}

struct App {
    // Chyba při čtení adresáře s balíčky.
    decks_error: Option<String>,
    decks: Vec<Deck>,
    // Index vybraného balíčku, vždy jde o úspěšně načtený balíček.
    selected: Option<usize>,
    screen: Screen,
    // Vykreslené strany podle indexu balíčku a strany spolu s měřítkem (pixely na bod),
    // pro které byly vykresleny. Při změně měřítka se strana vykreslí znovu, aby byla ostrá.
    textures: std::collections::HashMap<(usize, usize), (f32, eframe::egui::TextureHandle)>,
}

// Vrátí indexy kartiček pro zkoušení v den today (juliánské číslo dne v UTC): nejdřív splatné
// kartičky podle dne, kdy byly na řadě (nejstarší první), a pak nové kartičky v pořadí ze souboru.
// Nových je nejvýše MAX_NEW_CARDS minus počet splatných kartiček se stabilitou pod 1 den.
fn plan_exam(loaded: &LoadedDeck, today: i32) -> (Vec<usize>, Vec<usize>) {
    let decay = -FSRS_PARAMETERS[20];
    let factor = 0.9f64.powf(1.0 / decay) - 1.0;
    let mut due = Vec::new();
    let mut new = Vec::new();
    let mut very_hard = 0;
    for (index, card) in loaded.cards.iter().enumerate() {
        match loaded.results.cards.get(&card.id) {
            None => new.push(index),
            Some(state) => {
                // Interval ve dnech, po kterém klesne pravděpodobnost vybavení na DESIRED_RETENTION.
                let interval = (state.stability / factor * (DESIRED_RETENTION.powf(1.0 / decay) - 1.0)).round().clamp(1.0, 36500.0) as i32;
                let due_day = state.last_review.to_offset(time::UtcOffset::UTC).date().to_julian_day() + interval;
                if due_day <= today {
                    due.push((due_day, index));
                    if state.stability < 1.0 {
                        very_hard += 1;
                    }
                }
            }
        }
    }
    due.sort();
    new.truncate(MAX_NEW_CARDS.saturating_sub(very_hard));
    (due.into_iter().map(|(_, index)| index).collect(), new)
}

// Vrátí texturu se stranou přeloženého balíčku, kterou podle potřeby vykreslí.
fn page_texture(
    ctx: &eframe::egui::Context,
    textures: &mut std::collections::HashMap<(usize, usize), (f32, eframe::egui::TextureHandle)>,
    deck_index: usize,
    document: &typst_layout::PagedDocument,
    page: usize,
) -> eframe::egui::load::SizedTexture {
    let pixels_per_point = ctx.pixels_per_point();
    let up_to_date = textures.get(&(deck_index, page)).is_some_and(|(ppp, _)| *ppp == pixels_per_point);
    if !up_to_date {
        let pixmap = typst_render::render(
            &document.pages()[page],
            &typst_render::RenderOptions {
                pixel_per_pt: typst::utils::Scalar::new(pixels_per_point as f64),
                render_bleed: false,
            },
        );
        // tiny-skia ukládá pixely jako RGBA s předem vynásobenou alfou.
        let image = eframe::egui::ColorImage::from_rgba_premultiplied(
            [pixmap.width() as usize, pixmap.height() as usize],
            pixmap.data(),
        );
        let texture = ctx.load_texture(format!("deck-{deck_index}-page-{page}"), image, eframe::egui::TextureOptions::LINEAR);
        tracing::info!(
            deck_index,
            page,
            width = pixmap.width(),
            height = pixmap.height(),
            pixels_per_point,
            "Rendered deck page"
        );
        textures.insert((deck_index, page), (pixels_per_point, texture));
    }
    let (ppp, texture) = textures.get(&(deck_index, page)).expect("Absurd");
    eframe::egui::load::SizedTexture::new(texture.id(), texture.resolution_vec2() / *ppp)
}

impl eframe::App for App {
    fn ui(&mut self, ui: &mut eframe::egui::Ui, _frame: &mut eframe::Frame) {
        let ctx = ui.ctx().clone();
        let mut next_screen = None;
        // Dny pro plánování začínají o půlnoci UTC.
        let today = time::OffsetDateTime::now_utc().date().to_julian_day();

        eframe::egui::CentralPanel::default().show(ui, |ui| {
            match &mut self.screen {
                Screen::Selection => {
                    eframe::egui::ScrollArea::vertical().show(ui, |ui| {
                        ui.heading("Zkoušení matematiky");
                        ui.add_space(8.0);
                        if let Some(error) = &self.decks_error {
                            ui.colored_label(ui.visuals().error_fg_color, error);
                        } else if self.decks.is_empty() {
                            ui.label(format!("V adresáři „{DECKS_DIR}“ nejsou žádné balíčky."));
                        } else {
                            ui.label("Vyberte balíček, ze kterého chcete být zkoušeni:");
                            ui.add_space(4.0);
                            for (index, deck) in self.decks.iter().enumerate() {
                                match &deck.loaded {
                                    Ok(loaded) => {
                                        if ui.selectable_label(self.selected == Some(index), &loaded.name).clicked() {
                                            self.selected = Some(index);
                                        }
                                        // Stav balíčku: kartičky rozdělené podle stability. Počítají se jen
                                        // kartičky, které v balíčku jsou, ne staré stavy ze souboru s výsledky.
                                        let mut new_count = 0;
                                        let mut learning_count = 0;
                                        let mut young_count = 0;
                                        let mut mature_count = 0;
                                        for card in &loaded.cards {
                                            match loaded.results.cards.get(&card.id) {
                                                None => new_count += 1,
                                                Some(state) if state.stability < 1.0 => learning_count += 1,
                                                Some(state) if state.stability < 21.0 => young_count += 1,
                                                Some(_) => mature_count += 1,
                                            }
                                        }
                                        let (due, new) = plan_exam(loaded, today);
                                        ui.indent(("deck-status", index), |ui| {
                                            ui.weak(format!(
                                                "Kartiček: {} (nové {}, učí se {}, mladé {}, zralé {})",
                                                loaded.cards.len(),
                                                new_count,
                                                learning_count,
                                                young_count,
                                                mature_count
                                            ));
                                            ui.weak(format!("Dnes ke zkoušení: {} k opakování a {} nových", due.len(), new.len()));
                                        });
                                        ui.add_space(4.0);
                                    }
                                    Err(error) => {
                                        ui.colored_label(
                                            ui.visuals().error_fg_color,
                                            format!("{}: balíček nejde načíst\n{error}", deck.id),
                                        );
                                    }
                                }
                            }
                        }
                        ui.add_space(8.0);
                        let queue: Option<std::collections::VecDeque<usize>> = self.selected.map(|index| {
                            let (due, new) = plan_exam(self.decks[index].loaded.as_ref().expect("Absurd"), today);
                            due.into_iter().chain(new).collect()
                        });
                        let can_start = queue.as_ref().is_some_and(|queue| !queue.is_empty());
                        ui.horizontal(|ui| {
                            if ui.add_enabled(can_start, eframe::egui::Button::new("Zkoušet")).clicked() {
                                let queue = queue.as_ref().expect("Absurd").clone();
                                let deck_card_count = self.decks[self.selected.expect("Absurd")].loaded.as_ref().expect("Absurd").cards.len();
                                next_screen = Some(Screen::Exam {
                                    card_count: queue.len(),
                                    queue,
                                    answer_shown: false,
                                    rated: vec![false; deck_card_count],
                                    results: Results { again: 0, hard: 0, good: 0 },
                                });
                            }
                            if queue.as_ref().is_some_and(|queue| queue.is_empty()) {
                                ui.label("Dnes v tomto balíčku není nic k opakování.");
                            }
                        });
                        if let Some(index) = self.selected {
                            let loaded = self.decks[index].loaded.as_ref().expect("Absurd");
                            ui.add_space(8.0);
                            ui.separator();
                            ui.image(page_texture(&ctx, &mut self.textures, index, &loaded.document, 0));
                        }
                    });
                }
                Screen::Exam { queue, answer_shown, rated, results, card_count } => {
                    let index = self.selected.expect("Absurd");
                    let loaded = self.decks[index].loaded.as_ref().expect("Absurd");
                    let card = *queue.front().expect("Absurd");
                    ui.heading(&loaded.name);
                    ui.horizontal(|ui| {
                        ui.label(format!("Zbývá kartiček: {}", queue.len()));
                        if ui.button("Ukončit zkoušení").clicked() {
                            next_screen = Some(Screen::Summary { results: *results, card_count: *card_count });
                        }
                    });
                    ui.separator();
                    let mut rating = None;
                    eframe::egui::ScrollArea::vertical().show(ui, |ui| {
                        ui.image(page_texture(&ctx, &mut self.textures, index, &loaded.document, 1 + 2 * card));
                        ui.add_space(8.0);
                        if *answer_shown {
                            ui.separator();
                            ui.add_space(8.0);
                            ui.image(page_texture(&ctx, &mut self.textures, index, &loaded.document, 2 + 2 * card));
                            ui.add_space(8.0);
                            ui.horizontal(|ui| {
                                for (name, text, fill) in [
                                    ("again", "Znovu", eframe::egui::Color32::from_rgb(220, 60, 60)),
                                    ("hard", "Těžké", eframe::egui::Color32::from_rgb(210, 150, 0)),
                                    ("good", "Dobré", eframe::egui::Color32::from_rgb(60, 160, 70)),
                                ] {
                                    let button = eframe::egui::Button::new(eframe::egui::RichText::new(text).color(eframe::egui::Color32::WHITE))
                                        .fill(fill)
                                        .min_size(eframe::egui::vec2(100.0, 32.0));
                                    if ui.add(button).clicked() {
                                        rating = Some(name);
                                    }
                                }
                            });
                        } else if ui.button("Ukázat odpověď").clicked() {
                            *answer_shown = true;
                        }
                    });

                    if let Some(rating) = rating {
                        let deck = &mut self.decks[index];
                        let deck_id = &deck.id;
                        let loaded = deck.loaded.as_mut().expect("Absurd");
                        let card_id = &loaded.cards[card].id;

                        // Nový stav kartičky podle FSRS-6.
                        let now = time::OffsetDateTime::now_utc().replace_nanosecond(0).expect("Absurd");
                        let grade = match rating {
                            "again" => 1.0,
                            "hard" => 2.0,
                            "good" => 3.0,
                            _ => panic!("Absurd"),
                        };
                        let w = &FSRS_PARAMETERS;
                        // Počáteční obtížnost pro hodnocení od 1 do 4, zatím bez omezení na rozsah 1 až 10.
                        let initial_difficulty = |grade: f64| w[4] - (w[5] * (grade - 1.0)).exp() + 1.0;
                        let state = match loaded.results.cards.get(card_id) {
                            None => CardState {
                                difficulty: initial_difficulty(grade).clamp(1.0, 10.0),
                                stability: w[grade as usize - 1],
                                last_review: now,
                            },
                            Some(state) => {
                                let elapsed_days = (now.date().to_julian_day() - state.last_review.to_offset(time::UtcOffset::UTC).date().to_julian_day()).max(0) as f64;
                                // Obtížnost se mění tím méně, čím blíž je k 10, a navíc se stahuje
                                // k počáteční obtížnosti pro hodnocení 4.
                                let damped = state.difficulty - w[6] * (grade - 3.0) * (10.0 - state.difficulty) / 9.0;
                                let difficulty = (w[7] * initial_difficulty(4.0) + (1.0 - w[7]) * damped).clamp(1.0, 10.0);
                                let stability = if elapsed_days < 1.0 {
                                    // Opakování ve stejný den. Úspěšné opakování stabilitu nesníží.
                                    let mut increase = (w[17] * (grade - 3.0 + w[18])).exp() * state.stability.powf(-w[19]);
                                    if grade >= 2.0 {
                                        increase = increase.max(1.0);
                                    }
                                    state.stability * increase
                                } else {
                                    let decay = -w[20];
                                    let factor = 0.9f64.powf(1.0 / decay) - 1.0;
                                    let retrievability = (1.0 + factor * elapsed_days / state.stability).powf(decay);
                                    if grade == 1.0 {
                                        // Zapomenutá kartička.
                                        let long_term = w[11]
                                            * state.difficulty.powf(-w[12])
                                            * ((state.stability + 1.0).powf(w[13]) - 1.0)
                                            * (w[14] * (1.0 - retrievability)).exp();
                                        long_term.min(state.stability / (w[17] * w[18]).exp())
                                    } else {
                                        let hard_penalty = if grade == 2.0 { w[15] } else { 1.0 };
                                        state.stability
                                            * (w[8].exp()
                                                * (11.0 - state.difficulty)
                                                * state.stability.powf(-w[9])
                                                * ((w[10] * (1.0 - retrievability)).exp() - 1.0)
                                                * hard_penalty
                                                + 1.0)
                                    }
                                };
                                CardState { difficulty, stability: stability.max(0.001), last_review: now }
                            }
                        };
                        tracing::info!(
                            deck = %deck_id,
                            card = %card_id,
                            rating,
                            difficulty = state.difficulty,
                            stability = state.stability,
                            "Card rated"
                        );
                        loaded.results.cards.insert(card_id.clone(), state);

                        // Výsledky se ukládají po každém hodnocení přes dočasný soubor, aby se při pádu
                        // programu soubor s výsledky nepoškodil.
                        let path = format!("{RESULTS_DIR}/{deck_id}.json");
                        let temporary_path = format!("{path}.tmp");
                        let json = serde_json::to_string_pretty(&loaded.results).expect("Absurd");
                        std::fs::create_dir_all(RESULTS_DIR)
                            .and_then(|()| std::fs::write(&temporary_path, json + "\n"))
                            .and_then(|()| std::fs::rename(&temporary_path, &path))
                            .inspect_err(|error| tracing::error!(path, error = %error, "Failed to save results"))
                            .expect("Failed to save results");

                        if !rated[card] {
                            rated[card] = true;
                            match rating {
                                "again" => results.again += 1,
                                "hard" => results.hard += 1,
                                "good" => results.good += 1,
                                _ => panic!("Absurd"),
                            }
                        }
                        queue.pop_front();
                        if rating == "again" {
                            queue.push_back(card);
                        }
                        *answer_shown = false;
                        // Vykreslené strany ohodnocené kartičky už nejsou potřeba.
                        self.textures.retain(|(_, page), _| *page == 0);
                        if queue.is_empty() {
                            next_screen = Some(Screen::Summary { results: *results, card_count: *card_count });
                        }
                    }
                }
                Screen::Summary { results, card_count } => {
                    let index = self.selected.expect("Absurd");
                    let loaded = self.decks[index].loaded.as_ref().expect("Absurd");
                    ui.heading(&loaded.name);
                    ui.add_space(8.0);
                    ui.label(format!(
                        "Zkoušení skončilo. Zodpovězeno {} z {} kartiček.",
                        results.again + results.hard + results.good,
                        card_count
                    ));
                    ui.label(format!(
                        "První hodnocení: znovu {}, těžké {}, dobré {}.",
                        results.again,
                        results.hard,
                        results.good
                    ));
                    ui.add_space(8.0);
                    if ui.button("Zpět na výběr balíčků").clicked() {
                        next_screen = Some(Screen::Selection);
                    }
                }
            }
        });

        if let Some(screen) = next_screen {
            // Vykreslené kartičky už nebudou potřeba, popisy balíčků jsou malé a mohou zůstat.
            self.textures.retain(|(_, page), _| *page == 0);
            self.screen = screen;
        }
    }
}

fn main() {
    tracing_subscriber::fmt().json().init();
    tracing::info!("Starting application");

    let fonts: Vec<typst::text::Font> = [NOTO_SANS_REGULAR, NOTO_SANS_ITALIC, NOTO_SANS_BOLD, NOTO_SANS_BOLD_ITALIC, NOTO_SANS_MATH]
        .into_iter()
        .flat_map(|data| typst::text::Font::iter(typst::foundations::Bytes::new(data)))
        .collect();
    let book = typst::text::FontBook::from_fonts(&fonts);
    for family in book.families() {
        tracing::info!(family = family.0, "Loaded Typst font family");
    }
    let library = typst::utils::LazyHash::new(<typst::Library as typst::LibraryExt>::default());
    let book = typst::utils::LazyHash::new(book);

    // Načtení balíčků. Chybný balíček se v seznamu zobrazí s popisem chyby.
    let mut decks_error = None;
    let mut decks = Vec::new();
    match std::fs::read_dir(DECKS_DIR) {
        Err(error) => {
            tracing::error!(dir = DECKS_DIR, error = %error, "Failed to read decks directory");
            decks_error = Some(format!("Nepodařilo se přečíst adresář „{DECKS_DIR}“: {error}"));
        }
        Ok(entries) => {
            let mut paths = Vec::new();
            for entry in entries {
                match entry {
                    Ok(entry) => paths.push(entry.path()),
                    Err(error) => tracing::error!(dir = DECKS_DIR, error = %error, "Failed to read decks directory entry"),
                }
            }
            paths.retain(|path| {
                path.extension().is_some_and(|extension| extension == "typ")
                    && path.file_name().is_some_and(|name| name != "karticky.typ")
            });
            paths.sort();

            for path in paths {
                let id = path.file_stem().expect("Absurd").to_string_lossy().into_owned();
                let started = std::time::Instant::now();
                let loaded = (|| -> Result<LoadedDeck, String> {
                    if id.is_empty() || !id.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-') {
                        return Err(format!("Neplatné id balíčku „{id}“. Povolená jsou jen malá písmena bez diakritiky, číslice a pomlčky."));
                    }
                    let text = std::fs::read_to_string(&path).map_err(|error| format!("Nepodařilo se přečíst soubor: {error}"))?;

                    let file_id = |path: &str| {
                        typst::syntax::RootedPath::new(
                            typst::syntax::VirtualRoot::Project,
                            typst::syntax::VirtualPath::new(path).expect("Absurd"),
                        ).intern()
                    };
                    let main_source = format!(
                        "#set page(width: 600pt, height: auto, margin: 4pt, fill: none)\n\
                         #set text(font: \"Noto Sans\", size: 14pt, lang: \"cs\")\n\
                         #show math.equation: set text(font: \"Noto Sans Math\")\n\
                         #include \"{DECKS_DIR}/{id}.typ\"\n"
                    );
                    let world = TypstWorld {
                        library: library.clone(),
                        book: book.clone(),
                        fonts: fonts.clone(),
                        main: typst::syntax::Source::new(file_id("/main.typ"), main_source),
                        karticky: typst::syntax::Source::new(file_id(&format!("/{DECKS_DIR}/karticky.typ")), KARTICKY_SOURCE.to_owned()),
                        deck: typst::syntax::Source::new(file_id(&format!("/{DECKS_DIR}/{id}.typ")), text),
                    };

                    // Popis chyby nebo varování z Typstu včetně místa v souboru.
                    let describe = |diagnostic: &typst::diag::SourceDiagnostic| {
                        let mut description = String::new();
                        if let Some(file) = diagnostic.span.id() {
                            let source = typst::World::source(&world, file);
                            let range = typst::WorldExt::range(&world, diagnostic.span);
                            if let (Ok(source), Some(range)) = (source, range) {
                                let (line, column) = source.lines().byte_to_line_column(range.start).expect("Absurd");
                                description.push_str(&format!(
                                    "{}:{}:{}: ",
                                    file.get().vpath().get_without_slash(),
                                    line + 1,
                                    column + 1
                                ));
                            }
                        }
                        description.push_str(&diagnostic.message);
                        for hint in &diagnostic.hints {
                            description.push_str(&format!(" (nápověda: {})", hint.v));
                        }
                        description
                    };

                    let compiled = typst::compile::<typst_layout::PagedDocument>(&world);
                    for warning in &compiled.warnings {
                        tracing::warn!(deck = %id, diagnostic = %describe(warning), "Typst warning");
                    }
                    let document = compiled.output.map_err(|errors| {
                        let descriptions: Vec<String> = errors.iter().map(describe).collect();
                        format!("Balíček se nepodařilo přeložit:\n{}", descriptions.join("\n"))
                    })?;

                    // Kontrola popisu balíčku a kartiček podle metadat v pořadí, v jakém jsou v dokumentu.
                    let balicek_label = typst::foundations::Label::new(typst::utils::PicoStr::intern("balicek")).expect("Absurd");
                    let karticka_label = typst::foundations::Label::new(typst::utils::PicoStr::intern("karticka")).expect("Absurd");
                    let selector = typst::foundations::Selector::Elem(
                        typst::foundations::Element::of::<typst::introspection::MetadataElem>(),
                        None,
                    );
                    let mut name = None;
                    let mut cards: Vec<Card> = Vec::new();
                    for content in typst::introspection::Introspector::query(document.introspector().as_ref(), &selector) {
                        let label = content.label();
                        if label != Some(balicek_label) && label != Some(karticka_label) {
                            continue;
                        }
                        let metadata = content.to_packed::<typst::introspection::MetadataElem>().expect("Absurd");
                        let typst::foundations::Value::Dict(fields) = &metadata.value else {
                            panic!("Absurd");
                        };
                        if label == Some(balicek_label) {
                            if name.is_some() {
                                return Err("Popis balíčku (balicek) je v souboru vícekrát.".to_owned());
                            }
                            if !cards.is_empty() {
                                return Err("Popis balíčku (balicek) musí být před první kartičkou.".to_owned());
                            }
                            name = Some(match fields.get("nazev").expect("Absurd") {
                                typst::foundations::Value::Content(content) => content.plain_text().to_string(),
                                typst::foundations::Value::Str(text) => text.to_string(),
                                _ => return Err("Popis balíčku (balicek) nemá název (nazev).".to_owned()),
                            });
                        } else {
                            let typst::foundations::Value::Str(card_id) = fields.get("id").expect("Absurd") else {
                                return Err(format!("Kartička číslo {} nemá id.", cards.len() + 1));
                            };
                            let card_id = card_id.to_string();
                            if card_id.is_empty() || !card_id.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-') {
                                return Err(format!("Neplatné id kartičky „{card_id}“. Povolená jsou jen malá písmena bez diakritiky, číslice a pomlčky."));
                            }
                            if cards.iter().any(|card| card.id == card_id) {
                                return Err(format!("Id kartičky „{card_id}“ není jedinečné."));
                            }
                            let valid_kind = match fields.get("druh").expect("Absurd") {
                                typst::foundations::Value::Str(kind) => CARD_KINDS.contains(&kind.as_str()),
                                _ => false,
                            };
                            if !valid_kind {
                                return Err(format!(
                                    "Kartička „{card_id}“ nemá platný druh. Povolené druhy jsou: {}.",
                                    CARD_KINDS.join(", ")
                                ));
                            }
                            cards.push(Card { id: card_id });
                        }
                    }
                    let Some(name) = name else {
                        return Err("V souboru chybí popis balíčku (balicek).".to_owned());
                    };
                    if document.pages().len() != 1 + 2 * cards.len() {
                        return Err(format!(
                            "Počet stran přeloženého balíčku ({}) neodpovídá počtu kartiček ({}). Nemění balíček stránkování?",
                            document.pages().len(),
                            cards.len()
                        ));
                    }

                    // Chybějící soubor s výsledky znamená, že se z balíčku ještě nezkoušelo.
                    let results_path = format!("{RESULTS_DIR}/{id}.json");
                    let results = match std::fs::read_to_string(&results_path) {
                        Ok(text) => serde_json::from_str::<DeckResults>(&text)
                            .map_err(|error| format!("Soubor s výsledky „{results_path}“ je poškozený: {error}"))?,
                        Err(error) if error.kind() == std::io::ErrorKind::NotFound => DeckResults { cards: std::collections::BTreeMap::new() },
                        Err(error) => return Err(format!("Nepodařilo se přečíst soubor s výsledky „{results_path}“: {error}")),
                    };
                    for (card_id, state) in &results.cards {
                        if !(1.0..=10.0).contains(&state.difficulty) || !state.stability.is_finite() || state.stability <= 0.0 {
                            return Err(format!("Soubor s výsledky „{results_path}“ obsahuje u kartičky „{card_id}“ neplatný stav."));
                        }
                    }

                    Ok(LoadedDeck { name, cards, document, results })
                })();
                let duration_ms = started.elapsed().as_millis() as u64;
                match &loaded {
                    Ok(loaded) => tracing::info!(deck = %id, name = %loaded.name, cards = loaded.cards.len(), duration_ms, "Loaded deck"),
                    Err(error) => tracing::error!(deck = %id, error = %error, duration_ms, "Failed to load deck"),
                }
                decks.push(Deck { id, loaded });
            }
        }
    }

    let native_options = eframe::NativeOptions {
        viewport: eframe::egui::ViewportBuilder::default()
            .with_title("Zkoušení matematiky")
            .with_inner_size([800.0, 600.0]),
        ..Default::default()
    };
    eframe::run_native(
        "zkouseni-matematiky",
        native_options,
        Box::new(|cc| {
            let mut font_definitions = eframe::egui::FontDefinitions::empty();
            font_definitions.font_data.insert(
                "Noto Sans".to_owned(),
                std::sync::Arc::new(eframe::egui::FontData::from_static(NOTO_SANS_REGULAR)),
            );
            // Neproporcionální font zatím nemáme, proto i pro něj použijeme Noto Sans.
            for family in [eframe::egui::FontFamily::Proportional, eframe::egui::FontFamily::Monospace] {
                font_definitions.families.insert(family, vec!["Noto Sans".to_owned()]);
            }
            cc.egui_ctx.set_fonts(font_definitions);
            // Typst kreslí černý text na průhledné pozadí, proto světlé téma.
            cc.egui_ctx.set_theme(eframe::egui::Theme::Light);
            Ok(Box::new(App {
                decks_error,
                decks,
                selected: None,
                screen: Screen::Selection,
                textures: std::collections::HashMap::new(),
            }))
        }),
    ).expect("Failed to run application");

    tracing::info!("Application finished");
}
