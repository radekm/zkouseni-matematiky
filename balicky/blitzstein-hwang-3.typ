#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 3: Spojité veličiny a momenty (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 5–6: spojité náhodné veličiny, momenty.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Var = math.op("Var")
#let SD = math.op("SD")
#let Skew = math.op("Skew")
#let Kurt = math.op("Kurt")
#let Unif = math.op("Unif")
#let Expo = math.op("Expo")
#let Pois = math.op("Pois")
#let Wei = math.op("Wei")

// ===== 5. Spojité náhodné veličiny =====

#karticka(id: "spojita-nahodna-velicina", druh: "definice")[
  Definice spojité náhodné veličiny
][
  Náhodná veličina má spojité rozdělení (continuous distribution), je-li její
  distribuční funkce diferencovatelná. Připouští se i konečně mnoho bodů, kde je
  distribuční funkce spojitá, ale ne diferencovatelná, pokud je jinde
  diferencovatelná.

  Pro spojitou veličinu je $P(X = x) = 0$ pro každé $x$.
]

#karticka(id: "hustota", druh: "definice")[
  Definice hustoty (PDF)
][
  Pro spojitou náhodnou veličinu $X$ s distribuční funkcí $F$ je hustota
  (probability density function, PDF) $X$ derivace $f(x) = F'(x)$. Nosič $X$ je
  množina $x$, pro která $f(x) > 0$.
]

#karticka(id: "hustota-na-distribucni-funkci", druh: "tvrzeni")[
  Jak z hustoty spočítat distribuční funkci a pravděpodobnost intervalu?
][
  Je-li $X$ spojitá s hustotou $f$, pak
  $ F(x) = integral_(-oo)^x f(t) dif t, quad
    P(a < X <= b) = integral_a^b f(x) dif x = F(b) - F(a). $
  Pro spojitou veličinu nezáleží na tom, zda jsou nerovnosti ostré.
]

#karticka(id: "platna-hustota", druh: "veta")[
  Kdy je funkce hustotou (platná PDF)?
][
  Hustota $f$ spojité náhodné veličiny splňuje
  + $f(x) >= 0$,
  + $integral_(-oo)^oo f(x) dif x = 1$.

  Naopak každá funkce s těmito vlastnostmi je hustotou nějaké spojité náhodné
  veličiny.
]

#karticka(id: "hustota-neni-pravdepodobnost", druh: "postup")[
  Častá chyba při práci s hodnotou hustoty
][
  Považovat $f(x)$ za pravděpodobnost. Hustota není pravděpodobnost a může být
  větší než 1 (například $Unif(0, 1\/2)$ má hustotu 2). Pravděpodobnost je
  _plocha_ pod hustotou, je třeba integrovat.

  Pro malé $epsilon$ je $P(x - epsilon\/2 < X < x + epsilon\/2) approx f(x) epsilon$.
  Hustota má jednotky „pravděpodobnost na jednotku délky“.
]

#karticka(id: "stredni-hodnota-spojite", druh: "definice")[
  Definice střední hodnoty spojité náhodné veličiny
][
  Střední hodnota spojité náhodné veličiny $X$ s hustotou $f$ je
  $ Ev(X) = integral_(-oo)^oo x f(x) dif x, $
  pokud integrál konverguje absolutně.
]

#karticka(id: "lotus-spojity", druh: "veta")[
  Zákon nevědomého statistika (LOTUS) pro spojité veličiny
][
  Je-li $X$ spojitá s hustotou $f$ a $g: RR -> RR$, pak
  $ Ev(g(X)) = integral_(-oo)^oo g(x) f(x) dif x. $
]

#karticka(id: "rovnomerne-rozdeleni", druh: "definice")[
  Definice rovnoměrného rozdělení
][
  Spojitá veličina $U$ má rovnoměrné rozdělení na intervalu $(a, b)$,
  $U sim Unif(a, b)$, jestliže má hustotu
  $ f(x) = cases(1 / (b - a) & "pro" a < x < b, 0 & "jinak".) $
  Distribuční funkce je $F(x) = (x - a) \/ (b - a)$ pro $a < x < b$.
]

#karticka(id: "rovnomerne-umerne-delce", druh: "tvrzeni")[
  Pravděpodobnost podintervalu a podmíněné rozdělení u rovnoměrného rozdělení
][
  Nechť $U sim Unif(a, b)$ a $(c, d) subset.eq (a, b)$.
  - $P(U in (c, d))$ je úměrná délce $d - c$ (probability is proportional to
    length).
  - Podmíněné rozdělení $U$ za podmínky $U in (c, d)$ je $Unif(c, d)$.
]

#karticka(id: "transformace-polohy-a-meritka", druh: "definice")[
  Definice transformace polohy a měřítka
][
  Je-li $X$ náhodná veličina a $Y = sigma X + mu$, kde $mu$, $sigma$ jsou
  konstanty a $sigma > 0$, říkáme, že $Y$ vznikla z $X$ transformací polohy a
  měřítka (location-scale transformation). Platí
  $Ev(Y) = sigma Ev(X) + mu$ a $SD(Y) = sigma SD(X)$.
]

#karticka(id: "postup-poloha-meritko", druh: "postup")[
  Jak zjednodušit výpočet pro rodinu rozdělení uzavřenou na posunutí a změnu
  měřítka?
][
  Vyřešit úlohu pro nejjednodušší člen rodiny a pak výsledek přepočítat
  transformací polohy a měřítka:
  - $U sim Unif(0, 1) => a + (b - a) U sim Unif(a, b)$,
  - $Z sim N(0, 1) => mu + sigma Z sim N(mu, sigma^2)$,
  - $X sim Expo(1) => X \/ lambda sim Expo(lambda)$ (jen měřítko, posunutí by
    změnilo nosič).
]

#karticka(id: "univerzalita-rovnomerneho", druh: "veta")[
  Univerzalita rovnoměrného rozdělení
][
  Nechť $F$ je distribuční funkce, která je spojitá a na nosiči rozdělení ostře
  rostoucí, takže existuje inverze $F^(-1): (0, 1) -> RR$ (universality of the
  Uniform).
  + Je-li $U sim Unif(0, 1)$ a $X = F^(-1)(U)$, pak $X$ má distribuční funkci $F$.
  + Má-li $X$ distribuční funkci $F$, pak $F(X) sim Unif(0, 1)$.

  Použití: simulace libovolného rozdělení z $Unif(0, 1)$. Například
  $-log(1 - U) sim Expo(1)$.
]

#karticka(id: "stredni-hodnota-integral-chvostu", druh: "veta")[
  Střední hodnota nezáporné veličiny přes integrál funkce přežití
][
  Funkce přežití (survival function) veličiny $X$ s distribuční funkcí $F$ je
  $G(x) = 1 - F(x) = P(X > x)$. Je-li $X$ nezáporná, pak
  $ Ev(X) = integral_0^oo P(X > x) dif x. $
  Platí pro všechny nezáporné veličiny, nejen spojité.
]

#karticka(id: "standardni-normalni-rozdeleni", druh: "definice")[
  Definice standardního normálního rozdělení
][
  Spojitá veličina $Z$ má standardní normální rozdělení, $Z sim N(0, 1)$,
  jestliže má hustotu
  $ phi(z) = 1 / sqrt(2 pi) e^(-z^2 \/ 2), quad z in RR. $
  Její distribuční funkce se značí
  $Phi(z) = integral_(-oo)^z phi(t) dif t$ a nemá vyjádření v elementárních
  funkcích. $Ev(Z) = 0$, $Var(Z) = 1$.
]

#karticka(id: "symetrie-normalniho", druh: "tvrzeni")[
  Symetrie standardního normálního rozdělení
][
  - $phi(z) = phi(-z)$, tj. hustota je sudá,
  - $Phi(-z) = 1 - Phi(z)$,
  - je-li $Z sim N(0, 1)$, pak $-Z sim N(0, 1)$.
]

#karticka(id: "normalni-rozdeleni", druh: "definice")[
  Definice normálního rozdělení $N(mu, sigma^2)$
][
  Je-li $Z sim N(0, 1)$, $mu in RR$ a $sigma > 0$, pak
  $ X = mu + sigma Z $
  má normální rozdělení se střední hodnotou $mu$ a rozptylem $sigma^2$,
  $X sim N(mu, sigma^2)$.

  Pozor: druhý parametr je rozptyl, ne směrodatná odchylka.
]

#karticka(id: "normalni-cdf-a-pdf", druh: "veta")[
  Distribuční funkce a hustota $N(mu, sigma^2)$
][
  Je-li $X sim N(mu, sigma^2)$, pak
  $ F(x) = Phi((x - mu) / sigma), quad
    f(x) = phi((x - mu) / sigma) 1 / sigma
    = 1 / (sigma sqrt(2 pi)) e^(-(x - mu)^2 \/ (2 sigma^2)). $
  Standardizace: $(X - mu) \/ sigma sim N(0, 1)$.
]

#karticka(id: "pravidlo-68-95-99-7", druh: "veta")[
  Pravidlo 68–95–99,7
][
  Je-li $X sim N(mu, sigma^2)$, pak
  $ P(|X - mu| < sigma) approx 0.68, quad P(|X - mu| < 2 sigma) approx 0.95,
    quad P(|X - mu| < 3 sigma) approx 0.997. $
]

#karticka(id: "exponencialni-rozdeleni", druh: "definice")[
  Definice exponenciálního rozdělení
][
  Spojitá veličina $X$ má exponenciální rozdělení s parametrem (intenzitou, rate)
  $lambda > 0$, $X sim Expo(lambda)$, jestliže má hustotu
  $ f(x) = lambda e^(-lambda x), quad x > 0. $
  Distribuční funkce je $F(x) = 1 - e^(-lambda x)$ pro $x > 0$,
  $Ev(X) = 1 \/ lambda$, $Var(X) = 1 \/ lambda^2$. Je-li $X sim Expo(1)$, pak
  $X \/ lambda sim Expo(lambda)$.
]

#karticka(id: "bezpametovost", druh: "definice")[
  Definice bezpaměťovosti
][
  Spojité rozdělení má vlastnost bezpaměťovosti (memoryless property), jestliže
  veličina $X$ s tímto rozdělením splňuje
  $ P(X >= s + t|X >= s) = P(X >= t) quad "pro všechna" s, t >= 0. $
  Tj. za podmínky, že jsme už čekali $s$, je zbývající doba čekání rozdělená
  stejně, jako kdybychom nečekali vůbec.
]

#karticka(id: "exponencialni-jedine-bezpametove", druh: "veta")[
  Které kladné spojité rozdělení je bezpaměťové?
][
  Exponenciální rozdělení je bezpaměťové, a je-li $X$ kladná spojitá veličina
  s vlastností bezpaměťovosti, pak má exponenciální rozdělení.

  Mezi diskrétními rozděleními na $NN_0$ hraje stejnou roli geometrické
  rozdělení.
]

#karticka(id: "poissonuv-proces-zakladni", druh: "definice")[
  Definice Poissonova procesu
][
  Proces příchodů ve spojitém čase je Poissonův proces s intenzitou $lambda$
  (Poisson process with rate $lambda$), jestliže
  + počet příchodů v intervalu délky $t$ má rozdělení $Pois(lambda t)$,
  + počty příchodů v disjunktních intervalech jsou nezávislé.
]

#karticka(id: "mezery-poissonova-procesu", druh: "tvrzeni")[
  Rozdělení dob mezi příchody v Poissonově procesu
][
  V Poissonově procesu s intenzitou $lambda$ jsou doby mezi příchody
  (interarrival times) i.i.d. $Expo(lambda)$.

  Důkaz pro první příchod $T_1$: $P(T_1 > t) = P(N(t) = 0) = e^(-lambda t)$,
  kde $N(t)$ je počet příchodů v $[0, t]$.
]

#karticka(id: "dualita-pocet-cas", druh: "postup")[
  Jak převádět mezi počty příchodů a časy příchodů v Poissonově procesu?
][
  Dualitou počtu a času (count-time duality): je-li $T_n$ čas $n$-tého příchodu a
  $N(t)$ počet příchodů do času $t$, pak
  $ T_n > t quad <=> quad N(t) < n. $
  Pravděpodobnost jevu o časech tak lze spočítat z Poissonova rozdělení počtů a
  naopak.
]

#karticka(id: "minimum-exponencialnich", druh: "tvrzeni")[
  Minimum a maximum nezávislých exponenciálních veličin
][
  - Jsou-li $X_1, ..., X_n$ nezávislé, $X_j sim Expo(lambda_j)$, pak
    $min(X_1, ..., X_n) sim Expo(lambda_1 + dots.c + lambda_n)$.
    Důkaz: $P(min > t) = product_j P(X_j > t)$.
  - Maximum exponenciální není. Pro i.i.d. $Expo(lambda)$ je díky
    bezpaměťovosti
    $ Ev(max(X_1, ..., X_n))
      = 1 / (n lambda) + 1 / ((n - 1) lambda) + dots.c + 1 / lambda. $
]

#karticka(id: "symetrie-iid-spojitych", druh: "tvrzeni")[
  Pravděpodobnost daného uspořádání i.i.d. spojitých veličin
][
  Jsou-li $X_1, ..., X_n$ i.i.d. se spojitým rozdělením, pak pro každou permutaci
  $a_1, ..., a_n$ čísel $1, ..., n$ je
  $ P(X_(a_1) < X_(a_2) < dots.c < X_(a_n)) = 1 / n!. $
  Ze symetrie jsou všechna uspořádání stejně pravděpodobná, a protože jde
  o spojité rozdělení, shody mají pravděpodobnost 0.
]

// ===== 6. Momenty =====

#karticka(id: "median-a-modus", druh: "definice")[
  Definice mediánu a modu
][
  - $c$ je *medián* (median) $X$, jestliže $P(X <= c) >= 1/2$ a
    $P(X >= c) >= 1/2$.
  - Pro diskrétní $X$ je $c$ *modus* (mode), jestliže maximalizuje
    pravděpodobnostní funkci: $P(X = c) >= P(X = x)$ pro všechna $x$; pro spojitou
    $X$ s hustotou $f$, jestliže maximalizuje hustotu: $f(c) >= f(x)$ pro
    všechna $x$.
]

#karticka(id: "stredni-hodnota-a-median-optimalita", druh: "veta")[
  Které konstanty minimalizují střední kvadratickou a střední absolutní chybu?
][
  Nechť $X$ má střední hodnotu $mu$ a medián $m$.
  - Střední kvadratickou chybu $Ev(X - c)^2$ minimalizuje $c = mu$.
  - Střední absolutní chybu $Ev|X - c|$ minimalizuje $c = m$.
]

#karticka(id: "druhy-momentu", druh: "definice")[
  Definice momentu, centrálního momentu a standardizovaného momentu
][
  Nechť $X$ má střední hodnotu $mu$ a rozptyl $sigma^2$. Pro $n in NN$ je
  - $n$-tý moment (moment) $Ev(X^n)$,
  - $n$-tý centrální moment (central moment) $Ev((X - mu)^n)$,
  - $n$-tý standardizovaný moment (standardized moment) $Ev(((X - mu) / sigma)^n)$.

  Střední hodnota je první moment, rozptyl druhý centrální moment.
]

#karticka(id: "sikmost", druh: "definice")[
  Definice šikmosti
][
  Šikmost (skewness) veličiny $X$ se střední hodnotou $mu$ a rozptylem
  $sigma^2$ je třetí standardizovaný moment
  $ Skew(X) = Ev(((X - mu) / sigma)^3). $
  Kladná šikmost znamená delší pravý chvost. Standardizace zajistí, že šikmost
  nezávisí na poloze, měřítku ani jednotkách.
]

#karticka(id: "symetricke-rozdeleni", druh: "definice")[
  Definice symetrického rozdělení
][
  Veličina $X$ má rozdělení symetrické kolem $mu$ (symmetric distribution),
  jestliže $X - mu$ má stejné rozdělení jako $mu - X$.

  Existuje-li střední hodnota, je $mu = Ev(X)$; $mu$ je vždy i mediánem.
  Spojitá veličina s hustotou $f$ je symetrická kolem $mu$, právě když
  $f(x) = f(2 mu - x)$ pro všechna $x$.
]

#karticka(id: "liche-centralni-momenty", druh: "tvrzeni")[
  Liché centrální momenty symetrického rozdělení
][
  Je-li $X$ symetrická kolem své střední hodnoty $mu$, pak pro každé liché $m$
  je $m$-tý centrální moment $Ev((X - mu)^m) = 0$, pokud existuje. Proto má
  symetrické rozdělení nulovou šikmost (opak neplatí).
]

#karticka(id: "spicatost", druh: "definice")[
  Definice špičatosti
][
  Špičatost (kurtosis) veličiny $X$ se střední hodnotou $mu$ a rozptylem
  $sigma^2$ je posunutý čtvrtý standardizovaný moment
  $ Kurt(X) = Ev(((X - mu) / sigma)^4) - 3. $
  Odečtení 3 dává normálnímu rozdělení špičatost 0. Velká špičatost znamená
  těžké chvosty.
]

#karticka(id: "vyberove-momenty", druh: "definice")[
  Definice výběrových momentů a výběrového průměru
][
  Nechť $X_1, ..., X_n$ jsou i.i.d. Pro $k in NN$ je $k$-tý výběrový moment
  (sample moment) náhodná veličina
  $ M_k = 1/n sum_(j = 1)^n X_j^k. $
  Výběrový průměr (sample mean) je $macron(X)_n = M_1$.
]

#karticka(id: "stredni-hodnota-a-rozptyl-prumeru", druh: "veta")[
  Střední hodnota a rozptyl výběrového průměru
][
  Jsou-li $X_1, ..., X_n$ i.i.d. se střední hodnotou $mu$ a rozptylem $sigma^2$,
  pak
  $ Ev(macron(X)_n) = mu, quad Var(macron(X)_n) = sigma^2 / n. $
  Výběrový průměr je tedy nestranným (unbiased) odhadem $mu$.
]

#karticka(id: "vyberovy-rozptyl", druh: "definice")[
  Definice výběrového rozptylu
][
  Jsou-li $X_1, ..., X_n$ i.i.d., je výběrový rozptyl (sample variance)
  $ S_n^2 = 1 / (n - 1) sum_(j = 1)^n (X_j - macron(X)_n)^2 $
  a výběrová směrodatná odchylka (sample standard deviation) je $S_n$.
]

#karticka(id: "nestrannost-vyberoveho-rozptylu", druh: "veta")[
  Nestrannost výběrového rozptylu
][
  Jsou-li $X_1, ..., X_n$ i.i.d. se střední hodnotou $mu$ a rozptylem $sigma^2$,
  pak $Ev(S_n^2) = sigma^2$. Proto se ve jmenovateli dělí $n - 1$, a ne $n$.
]

#karticka(id: "momentova-vytvorujici-funkce", druh: "definice")[
  Definice momentové vytvořující funkce (MGF)
][
  Momentová vytvořující funkce (moment generating function, MGF) náhodné
  veličiny $X$ je
  $ M(t) = Ev(e^(t X)) $
  jako funkce $t$, je-li konečná na nějakém otevřeném intervalu $(-a, a)$
  obsahujícím 0. Jinak MGF neexistuje.

  Kontrola: vždy $M(0) = 1$.
]

#karticka(id: "k-cemu-mgf", druh: "postup")[
  K čemu se hodí momentová vytvořující funkce?
][
  + K výpočtu momentů (jako alternativa k LOTUS): derivace v nule nebo
    koeficienty Taylorovy řady.
  + K určení rozdělení součtu nezávislých veličin (MGF se násobí).
  + Určuje rozdělení jednoznačně, je to tedy další „plán“ rozdělení: když
    poznáme MGF známého rozdělení, známe rozdělení.
]

#karticka(id: "momenty-z-mgf", druh: "veta")[
  Jak z momentové vytvořující funkce získat momenty?
][
  Existuje-li MGF $M$ veličiny $X$, pak
  $ Ev(X^n) = M^((n))(0) quad "pro" n in NN. $
  Ekvivalentně je $Ev(X^n)$ koeficient u $t^n \/ n!$ v Taylorově řadě
  $ M(t) = sum_(n = 0)^oo Ev(X^n) t^n / n!. $
]

#karticka(id: "mgf-urcuje-rozdeleni", druh: "veta")[
  Určuje momentová vytvořující funkce rozdělení?
][
  Ano. Mají-li $X$ a $Y$ stejnou MGF na nějakém otevřeném intervalu obsahujícím
  0, mají stejné rozdělení.
]

#karticka(id: "mgf-souctu", druh: "veta")[
  Momentová vytvořující funkce součtu nezávislých veličin
][
  Jsou-li $X$ a $Y$ nezávislé, pak
  $ M_(X + Y)(t) = M_X (t) M_Y (t). $
  Důkaz: $Ev(e^(t X) e^(t Y)) = Ev(e^(t X)) Ev(e^(t Y))$ díky nezávislosti.
]

#karticka(id: "mgf-transformace-polohy", druh: "tvrzeni")[
  Momentová vytvořující funkce veličiny $a + b X$
][
  Má-li $X$ MGF $M(t)$, pak $a + b X$ má MGF
  $ Ev(e^(t(a + b X))) = e^(a t) M(b t). $
]

#karticka(id: "vytvorujici-funkce-pravdepodobnosti", druh: "definice")[
  Definice vytvořující funkce pravděpodobností (PGF)
][
  Vytvořující funkce pravděpodobností (probability generating function, PGF)
  nezáporné celočíselné veličiny $X$ s $p_k = P(X = k)$ je
  $ g(t) = Ev(t^X) = sum_(k = 0)^oo p_k t^k. $
  Konverguje pro $|t| <= 1$. Platí $P(X = k) = g^((k))(0) \/ k!$, takže PGF určuje
  rozdělení.
]

#karticka(id: "lognormalni-rozdeleni", druh: "definice")[
  Definice lognormálního rozdělení
][
  $Y$ má lognormální rozdělení s parametry $mu$ a $sigma^2$ (Log-Normal), jestliže
  $Y = e^X$, kde $X sim N(mu, sigma^2)$, tj. $log Y sim N(mu, sigma^2)$.
  Momenty jsou $Ev(Y^n) = e^(n mu + n^2 sigma^2 \/ 2)$, ale MGF neexistuje.

  Pozor: „lognormální“ znamená „logaritmus je normální“, ne „logaritmus
  normální veličiny“.
]

#karticka(id: "weibullovo-rozdeleni", druh: "definice")[
  Definice Weibullova rozdělení
][
  Je-li $X sim Expo(lambda)$ a $lambda, gamma > 0$, má $T = X^(1 \/ gamma)$
  Weibullovo rozdělení, $T sim Wei(lambda, gamma)$. Naopak $T^gamma sim Expo(lambda)$.
  Pro $gamma = 1$ jde o exponenciální rozdělení. Na rozdíl od něj není
  bezpaměťové, proto se hodí pro modely doby přežití.
]
