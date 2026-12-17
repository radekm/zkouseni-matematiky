// Fonty jsou zabudované přímo do programu, aby nezáleželo na fontech v systému.
const NOTO_SANS_REGULAR: &[u8] = include_bytes!("../assets/fonts/NotoSans-Regular.ttf");
const NOTO_SANS_ITALIC: &[u8] = include_bytes!("../assets/fonts/NotoSans-Italic.ttf");
const NOTO_SANS_BOLD: &[u8] = include_bytes!("../assets/fonts/NotoSans-Bold.ttf");
const NOTO_SANS_BOLD_ITALIC: &[u8] = include_bytes!("../assets/fonts/NotoSans-BoldItalic.ttf");
const NOTO_SANS_MATH: &[u8] = include_bytes!("../assets/fonts/NotoSansMath-Regular.ttf");

const TYPST_SOURCE: &str = r#"
#set page(width: 600pt, height: auto, margin: 0pt, fill: none)
#set text(font: "Noto Sans", size: 14pt, lang: "cs")
#show math.equation: set text(font: "Noto Sans Math")

*Věta o součtu limit.* Nechť $a in RR^*$ a nechť existují vlastní limity
$lim_(x -> a) f(x) = A$ a $lim_(x -> a) g(x) = B$. Potom
$ lim_(x -> a) (f(x) + g(x)) = A + B. $
"#;

// Prostředí pro překlad jediného Typst dokumentu bez přístupu k souborům.
struct TypstWorld {
    library: typst::utils::LazyHash<typst::Library>,
    book: typst::utils::LazyHash<typst::text::FontBook>,
    fonts: Vec<typst::text::Font>,
    source: typst::syntax::Source,
}

impl typst::World for TypstWorld {
    fn library(&self) -> &typst::utils::LazyHash<typst::Library> {
        &self.library
    }

    fn book(&self) -> &typst::utils::LazyHash<typst::text::FontBook> {
        &self.book
    }

    fn main(&self) -> typst::syntax::FileId {
        self.source.id()
    }

    fn source(&self, id: typst::syntax::FileId) -> typst::diag::FileResult<typst::syntax::Source> {
        if id == self.source.id() {
            Ok(self.source.clone())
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

struct App {
    world: TypstWorld,
    // Vykreslený dokument a měřítko (pixely na bod), pro které byl vykreslen.
    // Při změně měřítka se dokument vykreslí znovu, aby byl ostrý.
    rendered: Option<(f32, eframe::egui::TextureHandle)>,
}

impl eframe::App for App {
    fn ui(&mut self, ui: &mut eframe::egui::Ui, _frame: &mut eframe::Frame) {
        let pixels_per_point = ui.ctx().pixels_per_point();
        if self.rendered.as_ref().is_none_or(|(ppp, _)| *ppp != pixels_per_point) {
            let compiled = typst::compile(&self.world);
            for warning in &compiled.warnings {
                tracing::warn!(diagnostic = %warning.message, "Typst warning");
            }
            let document = match compiled.output {
                Ok(document) => document,
                Err(errors) => {
                    for error in &errors {
                        tracing::error!(diagnostic = %error.message, "Typst error");
                    }
                    panic!("Failed to compile Typst document");
                }
            };
            let pixmap = typst_render::render_merged(
                &document,
                &typst_render::RenderOptions {
                    pixel_per_pt: typst::utils::Scalar::new(pixels_per_point as f64),
                    render_bleed: false,
                },
                typst::layout::Abs::zero(),
                None,
            );
            // tiny-skia ukládá pixely jako RGBA s předem vynásobenou alfou.
            let image = eframe::egui::ColorImage::from_rgba_premultiplied(
                [pixmap.width() as usize, pixmap.height() as usize],
                pixmap.data(),
            );
            let texture = ui.ctx().load_texture("typst", image, eframe::egui::TextureOptions::LINEAR);
            tracing::info!(
                width = pixmap.width(),
                height = pixmap.height(),
                pixels_per_point,
                "Rendered Typst document"
            );
            self.rendered = Some((pixels_per_point, texture));
        }

        eframe::egui::CentralPanel::default().show(ui, |ui| {
            ui.heading("Zkoušení matematiky");
            ui.label("Ukázka výstupu z Typstu:");
            ui.add_space(8.0);
            let (ppp, texture) = self.rendered.as_ref().expect("Absurd");
            ui.image(eframe::egui::load::SizedTexture::new(texture.id(), texture.resolution_vec2() / *ppp));
        });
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
    let world = TypstWorld {
        library: typst::utils::LazyHash::new(<typst::Library as typst::LibraryExt>::default()),
        book: typst::utils::LazyHash::new(book),
        fonts,
        source: typst::syntax::Source::detached(TYPST_SOURCE),
    };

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
            Ok(Box::new(App { world, rendered: None }))
        }),
    ).expect("Failed to run application");

    tracing::info!("Application finished");
}
