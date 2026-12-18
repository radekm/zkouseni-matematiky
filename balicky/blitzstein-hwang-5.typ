#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 5: Podmíněná střední hodnota a limitní věty (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 9–10: podmíněná střední hodnota, nerovnosti a limitní věty.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Var = math.op("Var")
#let SD = math.op("SD")
#let Cov = math.op("Cov")
#let Corr = math.op("Corr")
#let Bin = math.op("Bin")
#let Pois = math.op("Pois")
#let Gam = math.op("Gamma")

// ===== 9. Podmíněná střední hodnota =====

#karticka(id: "podminena-stredni-hodnota-jev", druh: "definice")[
  Definice podmíněné střední hodnoty za podmínky jevu
][
  Nechť $A$ je jev s $P(A) > 0$. Pro diskrétní $Y$ je
  $ Ev(Y|A) = sum_y y P(Y = y|A), $
  pro spojitou $Y$ s podmíněnou hustotou $f(y|A)$ je
  $Ev(Y|A) = integral_(-oo)^oo y f(y|A) dif y$. Je to *číslo*.
]

#karticka(id: "zakon-uplne-stredni-hodnoty", druh: "veta")[
  Zákon úplné střední hodnoty
][
  Nechť $A_1, ..., A_n$ je rozklad prostoru elementárních jevů, $P(A_i) > 0$ pro všechna
  $i$, a $Y$ je náhodná veličina. Pak (law of total expectation)
  $ Ev(Y) = sum_(i = 1)^n Ev(Y|A_i) P(A_i). $
]

#karticka(id: "analyza-prvniho-kroku-stredni-hodnota", druh: "postup")[
  Jak spočítat střední dobu čekání na vzor (například HT nebo HH v hodech
  mincí)?
][
  Analýzou prvního kroku se zákonem úplné střední hodnoty: podmínit výsledkem
  prvního (nebo několika prvních) hodů a sestavit rovnice pro střední doby
  z jednotlivých stavů.

  Pro férovou minci vyjde střední počet hodů do HT 4 a do HH 6: po neúspěšném
  pokusu o HT (H, pak H) už máme H, kdežto u HH (H, pak T) musíme začít znovu.
]

#karticka(id: "podminena-stredni-hodnota-velicina", druh: "definice")[
  Definice podmíněné střední hodnoty za podmínky náhodné veličiny
][
  Nechť $g(x) = Ev(Y|X = x)$. Pak podmíněná střední hodnota $Y$ za podmínky $X$
  (conditional expectation given an r.v.) je náhodná veličina
  $ Ev(Y|X) = g(X). $
  Pozor: $Ev(Y|X = x)$ je číslo, kdežto $Ev(Y|X)$ je náhodná veličina (funkce
  $X$).
]

#karticka(id: "vlastnosti-podminene-stredni-hodnoty", druh: "veta")[
  Základní vlastnosti podmíněné střední hodnoty $Ev(Y|X)$
][
  - *Vypuštění nezávislého* (dropping what's independent): jsou-li $X$ a $Y$
    nezávislé, pak $Ev(Y|X) = Ev(Y)$.
  - *Vytknutí známého* (taking out what's known): pro každou funkci $h$ je
    $Ev(h(X) Y|X) = h(X) Ev(Y|X)$.
  - *Linearita*: $Ev(Y_1 + Y_2|X) = Ev(Y_1|X) + Ev(Y_2|X)$.
]

#karticka(id: "adamuv-zakon", druh: "veta")[
  Adamův zákon (zákon iterované střední hodnoty)
][
  Pro libovolné náhodné veličiny $X$ a $Y$ platí (Adam's law, law of total
  expectation)
  $ Ev(Ev(Y|X)) = Ev(Y). $
  S dodatečnou podmínkou: $Ev(Ev(Y|X, Z)|Z) = Ev(Y|Z)$.
]

#karticka(id: "projekcni-interpretace", druh: "veta")[
  Projekční interpretace podmíněné střední hodnoty
][
  Pro každou funkci $h$ je náhodná veličina $Y - Ev(Y|X)$ nekorelovaná s $h(X)$,
  tj.
  $ Ev((Y - Ev(Y|X)) h(X)) = 0. $
  Důsledek: $Ev(Y|X)$ je nejlepší předpověď $Y$ na základě $X$, tj. funkce $X$
  s nejmenší střední kvadratickou chybou $Ev(Y - g(X))^2$.
]

#karticka(id: "linearni-regrese", druh: "tvrzeni")[
  Koeficienty lineární regrese z podmíněné střední hodnoty
][
  Je-li $Ev(Y|X) = a + b X$, pak
  $ b = Cov(X, Y) / Var(X), quad a = Ev(Y) - b Ev(X). $
  Odvození: z Adamova zákona $Ev(Y) = a + b Ev(X)$ a z projekční interpretace
  ($Y - Ev(Y|X)$ je nekorelovaná s $X$) $Cov(X, Y) = b Var(X)$.
]

#karticka(id: "paradox-dvou-obalek", druh: "postup")[
  Kde je chyba v paradoxu dvou obálek?
][
  V jedné obálce je dvakrát víc peněz než ve druhé, otevřeme obálku s částkou
  $X$, ve druhé je $Y$. Chybná úvaha: „$Y$ je $2X$ nebo $X\/2$ s pravděpodobností
  $1/2$, tedy $Ev(Y) = 5/4 Ev(X)$, proto je výhodné vyměnit.“

  Chyba: v $Ev(Y|Y = 2X)$ nelze dosadit za $X$ nepodmíněné $Ev(X)$, protože
  podmínění $Y = 2X$ mění rozdělení $X$ (podmíněně je $X$ ta menší částka).
  Ze symetrie mají $X$ a $Y$ stejné rozdělení, takže $Ev(X) = Ev(Y)$.
]

#karticka(id: "e-x1-za-podminky-souctu", druh: "postup")[
  Jak spočítat $Ev(X_1|S_n)$ pro i.i.d. $X_1, ..., X_n$ a $S_n = X_1 + dots.c + X_n$?
][
  Symetrií a linearitou: všechna $Ev(X_j|S_n)$ jsou stejná a jejich součet je
  $Ev(S_n|S_n) = S_n$, proto
  $ Ev(X_1|S_n) = S_n / n. $
]

#karticka(id: "podmineny-rozptyl", druh: "definice")[
  Definice podmíněného rozptylu
][
  Podmíněný rozptyl (conditional variance) $Y$ za podmínky $X$ je
  $ Var(Y|X) = Ev((Y - Ev(Y|X))^2|X) = Ev(Y^2|X) - (Ev(Y|X))^2. $
  Stejně jako $Ev(Y|X)$ je to náhodná veličina, funkce $X$.
]

#karticka(id: "evin-zakon", druh: "veta")[
  Evin zákon (zákon úplného rozptylu)
][
  Pro libovolné náhodné veličiny $X$ a $Y$ platí (Eve's law, law of total
  variance)
  $ Var(Y) = Ev(Var(Y|X)) + Var(Ev(Y|X)). $
  Celkový rozptyl = rozptyl uvnitř skupin + rozptyl mezi skupinami. Pořadí
  písmen EVVE dalo zákonu jméno.
]

#karticka(id: "nahodny-soucet", druh: "tvrzeni")[
  Střední hodnota a rozptyl náhodného součtu
][
  Nechť $N$ je nezáporná celočíselná veličina, $X_1, X_2, ...$ jsou i.i.d. se
  střední hodnotou $mu$ a rozptylem $sigma^2$, nezávislé na $N$, a
  $S = sum_(j = 1)^N X_j$ (random sum). Pak podle Adamova a Evina zákona
  (podmíněním $N$)
  $ Ev(S) = mu Ev(N), quad Var(S) = sigma^2 Ev(N) + mu^2 Var(N). $
]

#karticka(id: "adam-a-eva-postup", druh: "postup")[
  Jak spočítat střední hodnotu a rozptyl veličiny ve dvoustupňovém
  (hierarchickém) modelu?
][
  Podmínit veličinou z prvního stupně $X$ („podmiň tím, co bys chtěl vědět“):
  spočítat $Ev(Y|X)$ a $Var(Y|X)$ jako funkce $X$ a pak použít Adamův zákon
  $Ev(Y) = Ev(Ev(Y|X))$ a Evin zákon
  $Var(Y) = Ev(Var(Y|X)) + Var(Ev(Y|X))$.

  Příklady: náhodný součet, náhodný vzorek z náhodně vybraného města, Poisson
  s náhodnou intenzitou.
]

// ===== 10. Nerovnosti a limitní věty =====

#karticka(id: "cauchyho-schwarzova-nerovnost", druh: "veta")[
  Cauchyho–Schwarzova nerovnost
][
  Pro libovolné náhodné veličiny $X$ a $Y$ s konečnými rozptyly platí
  $ |Ev(X Y)| <= sqrt(Ev(X^2) Ev(Y^2)). $
  Pro centrované veličiny z ní plyne $|Corr(X, Y)| <= 1$.
]

#karticka(id: "metoda-druheho-momentu", druh: "tvrzeni")[
  Metoda druhého momentu
][
  Pro nezápornou veličinu $X$ s $Ev(X^2) > 0$ plyne z Cauchyho–Schwarzovy
  nerovnosti aplikované na $X = X I(X > 0)$
  $ P(X > 0) >= (Ev X)^2 / Ev(X^2), quad "ekvivalentně" quad
    P(X = 0) <= Var(X) / Ev(X^2). $
  Používá se k důkazu, že počet výskytů je s velkou pravděpodobností kladný.
]

#karticka(id: "jensenova-nerovnost", druh: "veta")[
  Jensenova nerovnost
][
  Nechť $X$ je náhodná veličina. Je-li $g$ konvexní, pak
  $ Ev(g(X)) >= g(Ev(X)). $
  Je-li $g$ konkávní, pak $Ev(g(X)) <= g(Ev(X))$. Rovnost pro ryze konvexní
  (konkávní) $g$ nastane, jen když je $X$ konstantní s pravděpodobností 1.

  Příklady: $Ev(X^2) >= (Ev X)^2$, $Ev(1\/X) >= 1 \/ Ev(X)$ pro kladné $X$,
  $Ev(log X) <= log Ev(X)$.
]

#karticka(id: "markovova-nerovnost", druh: "veta")[
  Markovova nerovnost
][
  Pro libovolnou náhodnou veličinu $X$ a konstantu $a > 0$ platí
  $ P(|X| >= a) <= Ev|X| / a. $
  Důkaz: $a I(|X| >= a) <= |X|$ a vzít střední hodnotu.
]

#karticka(id: "cebysevova-nerovnost", druh: "veta")[
  Čebyševova nerovnost
][
  Má-li $X$ střední hodnotu $mu$ a rozptyl $sigma^2$, pak pro každé $a > 0$
  $ P(|X - mu| >= a) <= sigma^2 / a^2. $
  Ekvivalentně $P(|X - mu| >= c sigma) <= 1 \/ c^2$. Důkaz: Markovova nerovnost
  pro $(X - mu)^2$.
]

#karticka(id: "chernoffova-nerovnost", druh: "veta")[
  Chernoffova nerovnost
][
  Pro libovolnou náhodnou veličinu $X$ a konstanty $a > 0$ a $t > 0$ platí
  $ P(X >= a) <= Ev(e^(t X)) / e^(t a). $
  Důkaz: Markovova nerovnost pro $e^(t X)$. Volbou $t$ lze mez optimalizovat;
  často dává mnohem lepší mez než Čebyšev.
]

#karticka(id: "volba-nerovnosti", druh: "postup")[
  Kterou nerovnost použít pro odhad střední hodnoty a kterou pro odhad
  pravděpodobnosti chvostu?
][
  - Meze pro *střední hodnoty*: Cauchyho–Schwarzova (součin veličin) a
    Jensenova (nelineární funkce veličiny).
  - Meze pro *pravděpodobnosti chvostů*: Markovova (stačí $Ev|X|$),
    Čebyševova (potřebuje rozptyl), Chernoffova (potřebuje MGF, obvykle
    nejtěsnější).
]

#karticka(id: "silny-zakon-velkych-cisel", druh: "veta")[
  Silný zákon velkých čísel
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. s konečnou střední hodnotou $mu$ a
  $macron(X)_n = (X_1 + dots.c + X_n) \/ n$. Pak výběrový průměr konverguje
  k $mu$ s pravděpodobností 1 (strong law of large numbers):
  $ P(macron(X)_n -> mu) = 1. $
]

#karticka(id: "slaby-zakon-velkych-cisel", druh: "veta")[
  Slabý zákon velkých čísel
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. se střední hodnotou $mu$ a rozptylem
  $sigma^2$. Pak pro každé $epsilon > 0$ (weak law of large numbers)
  $ P(|macron(X)_n - mu| > epsilon) -> 0 quad "pro" n -> oo. $
  Důkaz: Čebyševova nerovnost, $Var(macron(X)_n) = sigma^2 \/ n$.
]

#karticka(id: "zakon-velkych-cisel-omyl", druh: "postup")[
  Častá chyba při výkladu zákona velkých čísel (omyl hráče)
][
  Myslet si, že po sérii neúspěchů je úspěch „na řadě“, aby se průměr vyrovnal.
  Zákon velkých čísel nefunguje tak, že by budoucí pokusy kompenzovaly minulé;
  minulé odchylky se jen „rozředí“ v rostoucím počtu pokusů.
]

#karticka(id: "centralni-limitni-veta", druh: "veta")[
  Centrální limitní věta
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. se střední hodnotou $mu$ a rozptylem
  $sigma^2$. Pak pro $n -> oo$ (central limit theorem, CLT)
  $ sqrt(n) ((macron(X)_n - mu) / sigma) -> N(0, 1) quad "v distribuci", $
  tj. distribuční funkce levé strany konverguje k $Phi$.
]

#karticka(id: "clv-aproximace", druh: "dusledek")[
  Aproximační tvar centrální limitní věty
][
  Pro velké $n$ má přibližně
  $ macron(X)_n limits(sim)^dot N(mu, sigma^2 / n), quad
    X_1 + dots.c + X_n limits(sim)^dot N(n mu, n sigma^2). $
  Proto lze normálním rozdělením aproximovat například $Bin(n, p)$ (součet $n$
  Bernoulliho veličin), $Pois(n)$ a $Gam(n, lambda)$ pro velká $n$.
]

#karticka(id: "oprava-na-spojitost", druh: "postup")[
  Jak aproximovat $P(Y = k)$ normálním rozdělením pro celočíselnou $Y$
  (například binomickou)?
][
  Opravou na spojitost (continuity correction): nahradit $P(Y = k)$
  pravděpodobností $P(k - 1/2 < Y < k + 1/2)$ a tu aproximovat. Pro
  $Y sim Bin(n, p)$:
  $ P(Y = k) approx Phi((k + 1/2 - n p) / sqrt(n p (1 - p)))
    - Phi((k - 1/2 - n p) / sqrt(n p (1 - p))). $
  Normální aproximace binomického rozdělení je dobrá pro velké $n$ a $p$
  blízko $1/2$; pro malé $p$ je lepší Poissonova.
]

#karticka(id: "chi-kvadrat", druh: "definice")[
  Definice rozdělení chí-kvadrát
][
  Nechť $Z_1, ..., Z_n$ jsou i.i.d. $N(0, 1)$. Veličina
  $V = Z_1^2 + dots.c + Z_n^2$ má rozdělení chí-kvadrát s $n$ stupni volnosti
  (Chi-Square with $n$ degrees of freedom), $V sim chi_n^2$.

  Platí $chi_n^2 = Gam(n\/2, 1\/2)$, takže $Ev(V) = n$, $Var(V) = 2 n$.
]

#karticka(id: "rozdeleni-vyberoveho-rozptylu", druh: "tvrzeni")[
  Rozdělení výběrového rozptylu normálního výběru
][
  Pro i.i.d. $X_1, ..., X_n sim N(mu, sigma^2)$ a výběrový rozptyl
  $S_n^2 = 1 / (n - 1) sum_(j = 1)^n (X_j - macron(X)_n)^2$ platí
  $ ((n - 1) S_n^2) / sigma^2 sim chi_(n - 1)^2. $
  Navíc jsou $macron(X)_n$ a $S_n^2$ nezávislé.
]

#karticka(id: "studentovo-rozdeleni", druh: "definice")[
  Definice Studentova $t$-rozdělení
][
  Nechť $Z sim N(0, 1)$ a $V sim chi_n^2$ jsou nezávislé. Veličina
  $ T = Z / sqrt(V \/ n) $
  má Studentovo $t$-rozdělení s $n$ stupni volnosti (Student-$t$), $T sim t_n$.

  Pro normální výběr je
  $(macron(X)_n - mu) \/ (S_n \/ sqrt(n)) sim t_(n - 1)$.
]

#karticka(id: "vlastnosti-studentova-rozdeleni", druh: "veta")[
  Vlastnosti Studentova $t$-rozdělení
][
  + Symetrie: je-li $T sim t_n$, pak $-T sim t_n$.
  + $t_1$ je Cauchyho rozdělení (podíl dvou nezávislých $N(0, 1)$), nemá
    střední hodnotu.
  + Pro $n -> oo$ se $t_n$ blíží standardnímu normálnímu rozdělení.

  Oproti $N(0, 1)$ má těžší chvosty.
]
