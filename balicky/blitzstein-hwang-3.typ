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
#let Bern = math.op("Bern")
#let Bin = math.op("Bin")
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
  diferencovatelná. Spojitá náhodná veličina (continuous random variable) je
  náhodná veličina se spojitým rozdělením.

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
  Je hodnota hustoty $f(x)$ pravděpodobností? Může být větší než 1 a jak ji
  interpretovat?
][
  Ne. Hustota není pravděpodobnost a může být větší než 1 (například
  $Unif(0, 1\/2)$ má hustotu 2). Pravděpodobnost je _plocha_ pod hustotou, je
  třeba integrovat. Považovat $f(x)$ za pravděpodobnost je častá chyba.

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
  Spojitá veličina $U$ má rovnoměrné rozdělení (Uniform distribution) na intervalu
  $(a, b)$, #box($U sim Unif(a, b)$), jestliže má hustotu
  $ f(x) = cases(1 \/ (b - a) & "pro" a < x < b, 0 & "jinak".) $
  Distribuční funkce je
  $ F(x) = cases(0 & "pro" x <= a, (x - a) \/ (b - a) & "pro" a < x < b,
    1 & "pro" x >= b.) $
]

#karticka(id: "rovnomerne-umerne-delce", druh: "tvrzeni")[
  Pravděpodobnost podintervalu a podmíněné rozdělení u rovnoměrného rozdělení
][
  Nechť $U sim Unif(a, b)$ a $(c, d) subset.eq (a, b)$.
  - $P(U in (c, d)) = (d - c) \/ (b - a)$ je úměrná délce $d - c$ (probability
    is proportional to length).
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

  Pozor: transformuje se veličina, ne hustota, jinak jde o sympatetickou magii.
  Například $3U + 1 sim Unif(1, 4)$, ale $3f + 1$ není hustota. Pro diskrétní
  rodiny s pevným nosičem postup nefunguje: pro $X sim Bin(n, p)$ nejsou $X + 4$
  ani $2X$ binomické.
]

#karticka(id: "univerzalita-rovnomerneho", druh: "veta")[
  Univerzalita rovnoměrného rozdělení
][
  Nechť $F$ je distribuční funkce, která je spojitá a na nosiči rozdělení ryze
  rostoucí, takže existuje inverze $F^(-1): (0, 1) -> RR$, kvantilová funkce
  (quantile function). Pak platí (universality of the Uniform):
  + Je-li $U sim Unif(0, 1)$ a $X = F^(-1)(U)$, pak $X$ má distribuční funkci $F$.
  + Má-li $X$ distribuční funkci $F$, pak $F(X) sim Unif(0, 1)$.

  Použití: simulace libovolného rozdělení z $Unif(0, 1)$. Například
  $-log(1 - U) sim Expo(1)$.
]

#karticka(id: "univerzalita-diskretni", druh: "tvrzeni")[
  Platí univerzalita rovnoměrného rozdělení pro diskrétní veličiny?
][
  - První část ano: chceme-li z $U sim Unif(0, 1)$ vyrobit $X$
    s pravděpodobnostní funkcí #box($p_j = P(X = j)$), rozdělíme $(0, 1)$ na po sobě
    jdoucí intervaly délek $p_0, p_1, p_2, ...$ a položíme $X = j$, padne-li $U$
    do intervalu délky $p_j$. Pak $P(X = j) = p_j$, protože u $Unif(0, 1)$ je
    pravděpodobnost rovna délce.
  - Druhá část ne: $F(X)$ je funkce diskrétní veličiny, je tedy diskrétní a nemůže
    mít rozdělení $Unif(0, 1)$. Například pro $X sim Bern(p)$ nabývá $F(X)$ jen
    hodnot $F(0) = 1 - p$ a $F(1) = 1$.
]

#karticka(id: "dosazeni-do-vlastni-cdf", druh: "postup")[
  Jak správně spočítat $F(X)$ pro veličinu $X$ s distribuční funkcí $F$ a proč
  neplatí #box($F(X) = P(X <= X) = 1$)?
][
  $F$ je obyčejná funkce a $F(x) = P(X <= x)$ platí pro pevné číslo $x$. Nejdřív
  je třeba vyjádřit $F(x)$ jako funkci $x$ a teprve pak za $x$ dosadit náhodnou
  veličinu $X$. Například pro $F(x) = 1 - e^(-x)$, $x > 0$, je
  $F(X) = 1 - e^(-X)$.

  Dosazení $X$ přímo do zápisu $P(X <= x)$ dává nesmyslné $P(X <= X) = 1$.
]

#karticka(id: "stredni-hodnota-integral-chvostu", druh: "veta")[
  Střední hodnota nezáporné veličiny přes integrál funkce přežití
][
  Funkce přežití (survival function) veličiny $X$ s distribuční funkcí $F$ je
  $ G(x) = 1 - F(x) = P(X > x). $
  Je-li $X$ nezáporná, pak
  $ Ev(X) = integral_0^oo P(X > x) dif x. $
  Platí pro všechny nezáporné veličiny, nejen spojité.
]

#karticka(id: "standardni-normalni-rozdeleni", druh: "definice")[
  Definice standardního normálního rozdělení
][
  Spojitá veličina $Z$ má standardní normální rozdělení (standard Normal
  distribution), #box($Z sim N(0, 1)$), jestliže má hustotu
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
  má normální rozdělení (Normal distribution) se střední hodnotou $mu$
  a rozptylem $sigma^2$, #box($X sim N(mu, sigma^2)$).

  Pozor: druhý parametr je rozptyl, ne směrodatná odchylka.
]

#karticka(id: "normalni-cdf-a-pdf", druh: "veta")[
  Distribuční funkce a hustota $N(mu, sigma^2)$
][
  Je-li $X sim N(mu, sigma^2)$, pak
  $ F(x) = Phi((x - mu) / sigma), quad
    f(x) = phi((x - mu) / sigma) 1 / sigma
    = 1 / (sigma sqrt(2 pi)) e^(-(x - mu)^2 \/ (2 sigma^2)). $
  Standardizace (standardization): $(X - mu) \/ sigma sim N(0, 1)$.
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
  Spojitá veličina $X$ má exponenciální rozdělení (Exponential distribution)
  s parametrem (intenzitou, rate) $lambda > 0$, #box($X sim Expo(lambda)$),
  jestliže má hustotu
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

  $N(t)$ značí počet příchodů v $(0, t]$, $T_j$ čas $j$-tého příchodu.
]

#karticka(id: "mezery-poissonova-procesu", druh: "tvrzeni")[
  Rozdělení dob mezi příchody v Poissonově procesu
][
  V Poissonově procesu s intenzitou $lambda$ jsou doby mezi příchody
  (interarrival times) i.i.d. $Expo(lambda)$.

  Důkaz pro první příchod $T_1$: $P(T_1 > t) = P(N(t) = 0) = e^(-lambda t)$,
  kde $N(t)$ je počet příchodů v $(0, t]$.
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
  Rozdělení minima nezávislých exponenciálních veličin
][
  Jsou-li $X_1, ..., X_n$ nezávislé, $X_j sim Expo(lambda_j)$, pak
  $ min(X_1, ..., X_n) sim Expo(lambda_1 + dots.c + lambda_n). $
  Důkaz: $P(min > t) = product_j P(X_j > t) = e^(-(lambda_1 + dots.c + lambda_n) t)$.

  Intuice: čekáme na první příchod v kterémkoli z $n$ nezávislých Poissonových
  procesů s intenzitami $lambda_j$. Maximum exponenciální není.
]

#karticka(id: "maximum-exponencialnich", druh: "postup")[
  Jak spočítat $Ev(max(X_1, ..., X_n))$ pro i.i.d. $X_1, ..., X_n sim Expo(lambda)$?
][
  Rozložit maximum na doby mezi po sobě jdoucími „dokončeními“:
  $ max(X_1, ..., X_n) = T_1 + T_2 + dots.c + T_n, $
  kde $T_1 = min(X_1, ..., X_n) sim Expo(n lambda)$. Díky bezpaměťovosti začínají
  zbylé veličiny po každém dokončení znovu, takže $T_k sim Expo((n - k + 1) lambda)$
  a $T_1, ..., T_n$ jsou nezávislé. Proto
  $ Ev(max(X_1, ..., X_n))
    = 1 / (n lambda) + 1 / ((n - 1) lambda) + dots.c + 1 / lambda. $
  Z nezávislosti $T_k$ dostaneme i rozptyl jako součet rozptylů.
]

#karticka(id: "paradox-cekaci-doby", druh: "postup")[
  Autobusy přijíždějí jako Poissonův proces se střední mezerou 10 minut. Jak
  dlouho v průměru čeká člověk, který přijde na zastávku v náhodný okamžik, a kde
  je chyba v úvaze „přijdu rovnoměrně náhodně do mezery dlouhé v průměru
  10 minut, čekám tedy 5 minut“?
][
  Díky bezpaměťovosti má doba čekání rozdělení $Expo(1 \/ 10)$ bez ohledu na to,
  kdy přišel, střední doba čekání je tedy 10 minut.

  Úvaha nahrazuje náhodnou délku mezery její střední hodnotou. Do dlouhé mezery
  ale člověk přijde pravděpodobněji než do krátké (do mezery dlouhé 50 minut
  desetkrát pravděpodobněji než do mezery dlouhé 5 minut). Jde o výběr úměrný
  délce (length-biased sampling), podobně vzniká paradox velikosti tříd (class
  size paradox).

  Pro srovnání: jezdí-li autobusy přesně po 10 minutách, je doba čekání
  $Unif(0, 10)$ se střední hodnotou 5 minut.
]

#karticka(id: "symetrie-iid-spojitych", druh: "tvrzeni")[
  Pravděpodobnost daného uspořádání i.i.d. spojitých veličin
][
  Jsou-li $X_1, ..., X_n$ i.i.d. se spojitým rozdělením, pak pro každou permutaci
  $a_1, ..., a_n$ čísel $1, ..., n$ je
  $ P(X_(a_1) < X_(a_2) < dots.c < X_(a_n)) = 1 / n!. $
  Ze symetrie jsou všechna uspořádání stejně pravděpodobná, a protože jde
  o spojité rozdělení, shody mají pravděpodobnost 0. Pořadí (ranks) veličin
  $X_1, ..., X_n$ jsou tedy rovnoměrně náhodná permutace čísel $1, ..., n$.
]

#karticka(id: "rekordy", druh: "tvrzeni")[
  Úloha o rekordech: pravděpodobnost rekordu, nezávislost rekordů a střední počet
  rekordů a dvojitých rekordů
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. se spojitým rozdělením a $j$-tý pokus je
  rekord, je-li $X_j$ větší než $X_1, ..., X_(j - 1)$. Označme $I_j$ jeho
  indikátor.
  - $P(I_j = 1) = 1 \/ j$, protože největší z prvních $j$ hodnot je ze symetrie se
    stejnou pravděpodobností kterákoli z nich.
  - Indikátory rekordů jsou nezávislé, například
    $P(I_(110) = 1, I_(111) = 1) = 1 \/ (110 dot 111)$.
  - Střední počet rekordů mezi prvními $n$ pokusy je
    $ sum_(j = 1)^n 1 / j -> oo. $
  - Dvojitý rekord v čase $j$ (rekordy v časech $j - 1$ i $j$) má pravděpodobnost
    $1 \/ (j (j - 1))$, střední počet dvojitých rekordů mezi prvními $n$ pokusy
    je $1 - 1 \/ n -> 1$.
]

// ===== 6. Momenty =====

#karticka(id: "median-a-modus", druh: "definice")[
  Definice mediánu a modu
][
  - $c$ je *medián* (median) $X$, jestliže $P(X <= c) >= 1 \/ 2$ a
    $P(X >= c) >= 1 \/ 2$.
  - Pro diskrétní $X$ je $c$ *modus* (mode), jestliže maximalizuje
    pravděpodobnostní funkci: $P(X = c) >= P(X = x)$ pro všechna $x$; pro spojitou
    $X$ s hustotou $f$, jestliže maximalizuje hustotu: $f(c) >= f(x)$ pro
    všechna $x$.

  Medián ani modus nemusí být jediný. Je-li distribuční funkce $F$ spojitá a ryze
  rostoucí, je medián jediný a rovná se $F^(-1)(1 \/ 2)$.
]

#karticka(id: "stredni-hodnota-a-median-optimalita", druh: "veta")[
  Které konstanty minimalizují střední kvadratickou a střední absolutní chybu?
][
  Nechť $X$ má střední hodnotu $mu$ a medián $m$.
  - Střední kvadratickou chybu $Ev((X - c)^2)$ minimalizuje jedině $c = mu$,
    protože
    $ Ev((X - c)^2) = Var(X) + (mu - c)^2. $
  - Střední absolutní chybu $Ev|X - c|$ minimalizuje $c = m$. Medián nemusí být
    jediný a minimalizátorů může být víc.
]

#karticka(id: "druhy-momentu", druh: "definice")[
  Definice momentu, centrálního momentu a standardizovaného momentu
][
  Nechť $X$ má střední hodnotu $mu$ a rozptyl $sigma^2$. Pro $n in NN$ je
  - $n$-tý moment (moment) $Ev(X^n)$,
  - $n$-tý centrální moment (central moment) $Ev((X - mu)^n)$,
  - $n$-tý standardizovaný moment (standardized moment)
    $Ev(((X - mu) \/ sigma)^n)$.

  Střední hodnota je první moment, rozptyl druhý centrální moment.
]

#karticka(id: "sikmost", druh: "definice")[
  Definice šikmosti
][
  Šikmost (skewness) veličiny $X$ se střední hodnotou $mu$ a rozptylem
  $sigma^2$ je třetí standardizovaný moment
  $ Skew(X) = Ev(((X - mu) / sigma)^3). $
  Kladná šikmost naznačuje delší pravý chvost, záporná delší levý. Standardizace zajistí, že šikmost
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
  symetrické rozdělení nulovou šikmost, pokud existuje. Opak neplatí: existují
  nesymetrická rozdělení se všemi lichými centrálními momenty nulovými.
]

#karticka(id: "spicatost", druh: "definice")[
  Definice špičatosti
][
  Špičatost (kurtosis) veličiny $X$ se střední hodnotou $mu$ a rozptylem
  $sigma^2$ je posunutý čtvrtý standardizovaný moment
  $ Kurt(X) = Ev(((X - mu) / sigma)^4) - 3. $
  Odečtení 3 dává normálnímu rozdělení špičatost 0. Velká špičatost naznačuje
  těžké chvosty.

  Pozor: některé zdroje definují špičatost bez odečtení 3 a naši veličinu nazývají
  „excess kurtosis“.
]

#karticka(id: "vyberove-momenty", druh: "definice")[
  Definice výběrových momentů a výběrového průměru
][
  Nechť $X_1, ..., X_n$ jsou i.i.d. Pro $k in NN$ je $k$-tý výběrový moment
  (sample moment) náhodná veličina
  $ M_k = 1/n sum_(j = 1)^n X_j^k. $
  Výběrový průměr (sample mean) je $macron(X)_n = M_1$.

  Z linearity $Ev(M_k) = Ev(X_1^k)$, tj. $M_k$ je nestranný odhad $k$-tého
  momentu.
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

  Výběrová směrodatná odchylka $S_n$ ale není nestranným odhadem $sigma$.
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

#karticka(id: "momenty-exponencialniho", druh: "tvrzeni")[
  Momenty exponenciálního rozdělení a jejich odvození z MGF
][
  Pro $X sim Expo(1)$ je $M(t) = 1 \/ (1 - t)$ pro $t < 1$. Pro $|t| < 1$ jde
  o geometrickou řadu
  $ 1 / (1 - t) = sum_(n = 0)^oo t^n = sum_(n = 0)^oo n! t^n / n!, $
  takže porovnáním koeficientů u $t^n \/ n!$ je $Ev(X^n) = n!$. Pro
  $Y = X \/ lambda sim Expo(lambda)$ je
  $ Ev(Y^n) = n! / lambda^n. $
]

#karticka(id: "momenty-normalniho", druh: "tvrzeni")[
  Momenty standardního normálního rozdělení a jejich odvození z MGF
][
  MGF veličiny $Z sim N(0, 1)$ je $M(t) = e^(t^2 \/ 2)$ (doplněním na čtverec
  v exponentu) a
  $ e^(t^2 \/ 2) = sum_(n = 0)^oo (t^2 \/ 2)^n / n!
    = sum_(n = 0)^oo (2n)! / (2^n n!) dot t^(2n) / (2n)!. $
  Proto jsou liché momenty nulové a
  $ Ev(Z^(2n)) = (2n)! / (2^n n!) = 1 dot 3 dot 5 dots.c (2n - 1). $
  Speciálně $Ev(Z^4) = 3$, takže špičatost každého normálního rozdělení je 0.
]

#karticka(id: "soucet-normalnich", druh: "veta")[
  Součet nezávislých normálních veličin
][
  Jsou-li #box($X_1 sim N(mu_1, sigma_1^2)$) a #box($X_2 sim N(mu_2, sigma_2^2)$)
  nezávislé, pak
  $ X_1 + X_2 sim N(mu_1 + mu_2, sigma_1^2 + sigma_2^2). $
  Důkaz: MGF $N(mu, sigma^2)$ je $e^(mu t) M_Z (sigma t) = e^(mu t + sigma^2 t^2 \/ 2)$,
  součin MGF je
  $ exp(mu_1 t + (sigma_1^2 t^2) / 2) exp(mu_2 t + (sigma_2^2 t^2) / 2)
    = exp((mu_1 + mu_2) t + ((sigma_1^2 + sigma_2^2) t^2) / 2), $
  tedy MGF $N(mu_1 + mu_2, sigma_1^2 + sigma_2^2)$, a MGF určuje rozdělení.
  Nezávislost je nutná.
]

#karticka(id: "vytvorujici-funkce-pravdepodobnosti", druh: "definice")[
  Definice vytvořující funkce pravděpodobností (PGF)
][
  Vytvořující funkce pravděpodobností (probability generating function, PGF)
  nezáporné celočíselné veličiny $X$ s $p_k = P(X = k)$ je
  $ g(t) = Ev(t^X) = sum_(k = 0)^oo p_k t^k. $
  Konverguje pro $|t| <= 1$. Platí $P(X = k) = g^((k))(0) \/ k!$, takže PGF určuje
  rozdělení. Existuje-li MGF $M$, je $g(t) = M(log t)$ pro $t > 0$.
]

#karticka(id: "momenty-z-pgf", druh: "tvrzeni")[
  Jak z vytvořující funkce pravděpodobností získat střední hodnotu a faktoriální
  momenty?
][
  Je-li $g(t) = Ev(t^X)$ PGF nezáporné celočíselné veličiny $X$, pak (existují-li
  příslušné momenty)
  $ g'(1) = Ev(X), quad g''(1) = Ev(X (X - 1)), quad
    g^((k))(1) = Ev(X (X - 1) dots.c (X - k + 1)). $
  Výrazy vpravo jsou faktoriální momenty (factorial moments). Odtud
  $ Var(X) = g''(1) + g'(1) - g'(1)^2. $
  Například pro $X sim Bin(n, p)$ je $g(t) = (p t + q)^n$, $g'(1) = n p$
  a $g''(1) = n (n - 1) p^2$, takže #box($Var(X) = n p q$).
]

#karticka(id: "soucet-kostek-pgf", druh: "postup")[
  Jak pomocí vytvořující funkce pravděpodobností spočítat pravděpodobnost, že
  součet šesti kostek je 18?
][
  + PGF jedné kostky je $(t + t^2 + dots.c + t^6) \/ 6$. PGF součtu nezávislých
    veličin je součin PGF, takže součet $X$ má PGF
    $ Ev(t^X) = t^6 / 6^6 (1 + t + dots.c + t^5)^6
      = t^6 / 6^6 dot (1 - t^6)^6 / (1 - t)^6. $
  + $P(X = 18)$ je koeficient u $t^18$, tj. $6^(-6)$ krát koeficient u $t^12$
    v $(1 - t^6)^6 (1 - t)^(-6)$.
  + Rozvinout oba činitele (binomická věta a Bose–Einsteinův výsledek):
    $ (1 - t^6)^6 = sum_(j = 0)^6 binom(6, j) (-1)^j t^(6 j), quad
      1 / (1 - t)^6 = sum_(k = 0)^oo binom(k + 5, 5) t^k. $
  + Ke koeficientu u $t^12$ přispějí jen $(j, k) in {(0, 12), (1, 6), (2, 0)}$:
    $ binom(17, 5) - 6 binom(11, 5) + binom(6, 2) = 3431, quad
      P(X = 18) = 3431 / 6^6 approx 0.0735. $
]

#karticka(id: "lognormalni-rozdeleni", druh: "definice")[
  Definice lognormálního rozdělení
][
  $Y$ má lognormální rozdělení s parametry $mu$ a $sigma^2$ (Log-Normal), jestliže
  $Y = e^X$, kde #box($X sim N(mu, sigma^2)$), tj. #box($log Y sim N(mu, sigma^2)$).
  Momenty jsou MGF normálního rozdělení v bodě $n$:
  $ Ev(Y^n) = Ev(e^(n X)) = M_X (n) = e^(n mu + n^2 sigma^2 \/ 2), $
  ale MGF lognormálního rozdělení neexistuje.

  Pozor: „lognormální“ znamená „logaritmus je normální“, ne „logaritmus
  normální veličiny“.
]

#karticka(id: "weibullovo-rozdeleni", druh: "definice")[
  Definice Weibullova rozdělení
][
  Je-li #box($X sim Expo(lambda)$) a $lambda, gamma > 0$, má veličina
  $T = X^(1 \/ gamma)$ Weibullovo rozdělení:
  $ T = X^(1 \/ gamma) sim Wei(lambda, gamma), quad T^gamma sim Expo(lambda). $
  Pro $gamma = 1$ jde o $Expo(lambda)$, pro $gamma != 1$ není bezpaměťové, proto se
  hodí pro modely doby přežití.

  Postup: úlohy o $T$ převést na $T^gamma sim Expo(lambda)$, například
  $Ev(T^n) = Ev(X^(n \/ gamma))$.

  Pozor: v literatuře se používají různé parametrizace (například umocnit
  $Expo(1)$ a pak přeškálovat), vždy je třeba ověřit, která je použita.
]

#karticka(id: "momenty-a-existence-mgf", druh: "tvrzeni")[
  Plyne z existence všech momentů existence momentové vytvořující funkce?
][
  Ne. Existuje-li MGF, existují všechny momenty, ale ne naopak: momenty mohou
  růst tak rychle, že $Ev(e^(t X)) = oo$ pro všechna $t > 0$. Příklady:
  - lognormální $Y = e^Z$, $Z sim N(0, 1)$: $Ev(Y^n) = e^(n^2 \/ 2)$, ale
    $Ev(e^(t Y)) = oo$ pro $t > 0$,
  - Weibullovo $T = X^3$, $X sim Expo(1)$: $Ev(T^n) = (3n)!$, ale MGF neexistuje.

  Charakteristická funkce $Ev(e^(i t X))$ existuje vždy.
]
