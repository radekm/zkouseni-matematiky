#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 2: Diskrétní náhodné veličiny (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 3–4: náhodné veličiny a jejich rozdělení, střední hodnota.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly, $q = 1 - p$.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Var = math.op("Var")
#let SD = math.op("SD")
#let Bern = math.op("Bern")
#let Bin = math.op("Bin")
#let HGeom = math.op("HGeom")
#let DUnif = math.op("DUnif")
#let Geom = math.op("Geom")
#let FS = math.op("FS")
#let NBin = math.op("NBin")
#let Pois = math.op("Pois")

// ===== 3. Náhodné veličiny a jejich rozdělení =====

#karticka(id: "nahodna-velicina", druh: "definice")[
  Definice náhodné veličiny
][
  Je-li dán pokus s prostorem elementárních jevů $S$, je náhodná veličina (random
  variable, r.v.) funkce z $S$ do $RR$. Každému výsledku pokusu přiřadí reálné
  číslo.

  Náhodnost je v tom, který výsledek pokusu nastane; funkce samotná je
  deterministická.
]

#karticka(id: "diskretni-nahodna-velicina", druh: "definice")[
  Definice diskrétní náhodné veličiny a nosiče
][
  Náhodná veličina $X$ je diskrétní (discrete), jestliže existuje konečný nebo
  spočetný seznam hodnot $a_1, a_2, ...$ takový, že
  $P(X = a_j "pro nějaké" j) = 1$.

  *Nosič* (support) $X$ je množina hodnot $x$, pro které $P(X = x) > 0$.
]

#karticka(id: "rozdeleni", druh: "definice")[
  Co je rozdělení náhodné veličiny?
][
  Rozdělení (distribution) náhodné veličiny $X$ je úplný popis pravděpodobností
  všech jevů tvaru ${X in B}$, například ${X = 3}$ nebo ${1 <= X <= 5}$.
  U diskrétní veličiny ho lze zadat pravděpodobnostní funkcí, distribuční funkcí
  nebo příběhem.

  Rozdělení je „plán domu“, náhodná veličina „dům“: různé veličiny mohou mít
  stejné rozdělení.
]

#karticka(id: "pravdepodobnostni-funkce", druh: "definice")[
  Definice pravděpodobnostní funkce (PMF)
][
  Pravděpodobnostní funkce (probability mass function, PMF) diskrétní náhodné
  veličiny $X$ je funkce
  $ p_X (x) = P(X = x), quad x in RR. $
  Je kladná na nosiči $X$ a nulová jinde.
]

#karticka(id: "platna-pmf", druh: "veta")[
  Kdy je funkce pravděpodobnostní funkcí (platná PMF)?
][
  Nechť $X$ je diskrétní s nosičem $x_1, x_2, ...$. Pravděpodobnostní funkce $p_X$
  splňuje
  + $p_X (x) > 0$ pro $x = x_j$ a $p_X (x) = 0$ jinde,
  + $sum_(j = 1)^oo p_X (x_j) = 1$.

  Naopak: jsou-li dána různá čísla $x_1, x_2, ...$ a funkce $p$ splňuje obě
  podmínky, je $p$ pravděpodobnostní funkcí nějaké náhodné veličiny.
]

#karticka(id: "bernoulliho-rozdeleni", druh: "definice")[
  Definice Bernoulliho rozdělení a indikátoru
][
  $X$ má Bernoulliho rozdělení s parametrem $p in (0, 1)$, píšeme
  $X sim Bern(p)$, jestliže $P(X = 1) = p$ a $P(X = 0) = 1 - p$.

  *Indikátor* (indicator random variable) jevu $A$ je veličina $I_A$ (též
  $I(A)$), která je rovna 1, když $A$ nastane, a 0 jinak. Platí
  $I_A sim Bern(P(A))$.
]

#karticka(id: "pribeh-binomickeho-rozdeleni", druh: "definice")[
  Příběh binomického rozdělení
][
  Provedeme $n$ nezávislých Bernoulliho pokusů (Bernoulli trials), každý
  s pravděpodobností úspěchu $p$. Počet úspěchů $X$ má binomické rozdělení,
  $X sim Bin(n, p)$, kde $n$ je kladné celé číslo a $p in (0, 1)$.

  Bernoulliho pokus je pokus s výsledkem „úspěch“ nebo „neúspěch“.
  $Bern(p)$ je totéž rozdělení jako $Bin(1, p)$.
]

#karticka(id: "binomicka-pmf", druh: "veta")[
  Pravděpodobnostní funkce binomického rozdělení
][
  Je-li $X sim Bin(n, p)$, pak
  $ P(X = k) = binom(n, k) p^k (1 - p)^(n - k), quad k = 0, 1, ..., n, $
  a $P(X = k) = 0$ jinak.
]

#karticka(id: "binomicke-doplnek", druh: "veta")[
  Rozdělení počtu neúspěchů $n - X$ pro $X sim Bin(n, p)$
][
  Je-li $X sim Bin(n, p)$, pak $n - X sim Bin(n, q)$, kde $q = 1 - p$.

  Důsledek: pro $p = 1/2$ a sudé $n$ je rozdělení $X$ symetrické kolem $n/2$, tj.
  $ P(X = n/2 + j) = P(X = n/2 - j) quad "pro všechna celá" j >= 0. $
]

#karticka(id: "pribeh-hypergeometrickeho-rozdeleni", druh: "definice")[
  Příběh hypergeometrického rozdělení
][
  V urně je $w$ bílých a $b$ černých koulí. Vytáhneme $n$ koulí *bez vracení*
  tak, že všech $binom(w + b, n)$ výběrů je stejně pravděpodobných. Počet bílých
  koulí $X$ ve výběru má hypergeometrické rozdělení, $X sim HGeom(w, b, n)$.

  Obecněji: prvky populace mají dvě sady štítků (bílá/černá a vytažená/nevytažená)
  a aspoň jedna sada je přidělena zcela náhodně. $X$ je počet prvků označených
  oběma štítky (bílé a zároveň vytažené).
]

#karticka(id: "hypergeometricka-pmf", druh: "veta")[
  Pravděpodobnostní funkce hypergeometrického rozdělení
][
  Je-li $X sim HGeom(w, b, n)$, pak
  $ P(X = k) = (binom(w, k) binom(b, n - k)) / binom(w + b, n) $
  pro celá čísla $0 <= k <= w$, $0 <= n - k <= b$, a $P(X = k) = 0$ jinak.
]

#karticka(id: "symetrie-hgeom", druh: "veta")[
  Symetrie hypergeometrického rozdělení
][
  Rozdělení $HGeom(w, b, n)$ a $HGeom(n, w + b - n, w)$ jsou totožná.

  Příběh: z $w + b$ koulí je $w$ bílých a $n$ vytažených. Počet koulí, které
  jsou bílé i vytažené, lze popsat oběma způsoby (role „bílá“ a „vytažená“ lze
  prohodit).
]

#karticka(id: "bin-vs-hgeom", druh: "postup")[
  Jak poznat, zda je počet úspěchů binomický, nebo hypergeometrický?
][
  - *Binomické*: pevný počet nezávislých pokusů se stejnou pravděpodobností
    úspěchu (výběr s vracením).
  - *Hypergeometrické*: výběr pevného počtu prvků z konečné populace se dvěma
    druhy prvků *bez vracení*; jednotlivé tahy jsou závislé.
]

#karticka(id: "diskretni-rovnomerne-rozdeleni", druh: "definice")[
  Příběh diskrétního rovnoměrného rozdělení
][
  Nechť $C$ je konečná neprázdná množina čísel. Vybereme jedno z nich tak, že
  všechna jsou stejně pravděpodobná. Vybrané číslo $X$ má diskrétní rovnoměrné
  rozdělení, $X sim DUnif(C)$, a
  $ P(X = x) = 1 / (|C|) quad "pro" x in C. $
  Pro $A subset.eq C$ je $P(X in A) = |A| \/ |C|$.
]

#karticka(id: "distribucni-funkce", druh: "definice")[
  Definice distribuční funkce (CDF)
][
  Distribuční funkce (cumulative distribution function, CDF) náhodné veličiny $X$
  je funkce
  $ F_X (x) = P(X <= x), quad x in RR. $
]

#karticka(id: "platna-cdf", druh: "veta")[
  Vlastnosti distribuční funkce (platná CDF)
][
  Každá distribuční funkce $F$ je
  + neklesající: $x_1 <= x_2 => F(x_1) <= F(x_2)$,
  + zprava spojitá: $F(a) = lim_(x -> a^+) F(x)$ pro každé $a in RR$,
  + $lim_(x -> -oo) F(x) = 0$ a $lim_(x -> oo) F(x) = 1$.

  Naopak každá funkce s těmito vlastnostmi je distribuční funkcí nějaké náhodné
  veličiny.
]

#karticka(id: "funkce-nahodne-veliciny", druh: "definice")[
  Definice funkce náhodné veličiny
][
  Je-li $X$ náhodná veličina na prostoru elementárních jevů $S$ a $g: RR -> RR$ funkce,
  pak $g(X)$ je náhodná veličina, která výsledku $s in S$ přiřadí $g(X(s))$.

  Podobně pro dvě veličiny: $g(X, Y)$ přiřadí výsledku $s$ hodnotu
  $g(X(s), Y(s))$.
]

#karticka(id: "pmf-funkce-veliciny", druh: "veta")[
  Pravděpodobnostní funkce $g(X)$
][
  Je-li $X$ diskrétní a $g: RR -> RR$, pak nosič $g(X)$ je množina všech $y$, pro
  něž $g(x) = y$ pro nějaké $x$ z nosiče $X$, a
  $ P(g(X) = y) = sum_(x: g(x) = y) P(X = x). $
  Tj. jev ${g(X) = y}$ přeložíme na ekvivalentní jev pro $X$.
]

#karticka(id: "pmf-pres-prostou-funkci", druh: "postup")[
  Jak najít pravděpodobnostní funkci veličiny s neznámým rozdělením pomocí
  veličiny se známým rozdělením?
][
  Vyjádřit ji jako prostou funkci $Y = g(X)$ veličiny $X$ se známým rozdělením.
  Pak má $Y$ nosič ${g(x): x "z nosiče" X}$ a $P(Y = g(x)) = P(X = x)$.

  Příklad (náhodná procházka): částice udělá $n$ nezávislých kroků o 1 doprava
  nebo doleva se stejnou pravděpodobností. Je-li $X sim Bin(n, 1/2)$ počet kroků
  doprava, je poloha $Y = 2X - n$, a tedy
  $ P(Y = k) = binom(n, (n + k) \/ 2) (1 / 2)^n quad "pro" k in {-n, 2 - n, ..., n}. $
]

#karticka(id: "velicina-vs-rozdeleni", druh: "postup")[
  Co je sympatetická magie (sympathetic magic)? Uveďte dva příklady.
][
  Záměna náhodné veličiny s jejím rozdělením (druh kategoriální chyby).
  Rozdělení je „plán“, veličina „dům“ podle něj postavený.
  - Pravděpodobnostní funkci $2X$ nedostaneme vynásobením $p_X$ dvěma (součet
    by nebyl 1). Veličina $2X$ nabývá hodnot $2 x_j$ se stejnými
    pravděpodobnostmi $p_j$: graf se roztáhne vodorovně, ne svisle.
  - Mají-li $X$ a $Y$ stejné rozdělení, neplyne z toho $X = Y$ ani $X + Y = 2X$:
    pro nezávislé $X, Y sim Bern(1/2)$ nabývá $X + Y$ hodnoty 1, ale $2X$ ne;
    $X$ a $1 - X$ mají stejné rozdělení, a přitom se nikdy nerovnají.
]

#karticka(id: "nezavislost-dvou-velicin", druh: "definice")[
  Definice nezávislosti dvou náhodných veličin
][
  Náhodné veličiny $X$ a $Y$ jsou nezávislé, jestliže
  $ P(X <= x, Y <= y) = P(X <= x) P(Y <= y) quad "pro všechna" x, y in RR. $
  Pro diskrétní veličiny je to ekvivalentní s
  $P(X = x, Y = y) = P(X = x) P(Y = y)$ pro všechna $x$, $y$.
]

#karticka(id: "nezavislost-mnoha-velicin", druh: "definice")[
  Definice nezávislosti $n$ náhodných veličin a nekonečně mnoha veličin
][
  Veličiny $X_1, ..., X_n$ jsou nezávislé, jestliže
  $ P(X_1 <= x_1, ..., X_n <= x_n) = P(X_1 <= x_1) dots.c P(X_n <= x_n)
    quad "pro všechna" x_1, ..., x_n in RR. $
  Nekonečně mnoho veličin je nezávislých, je-li nezávislá každá jejich konečná
  podmnožina.

  Na rozdíl od jevů stačí jedna rovnost, musí ale platit pro všechna
  $x_1, ..., x_n$ (tj. nekonečně mnoho podmínek). Nezávislost každé podmnožiny
  z ní plyne limitou $x_k -> oo$ pro vynechané veličiny.
]

#karticka(id: "funkce-nezavislych-velicin", druh: "veta")[
  Funkce nezávislých náhodných veličin
][
  Jsou-li $X$ a $Y$ nezávislé, pak pro libovolné funkce $g$ a $h$ jsou
  nezávislé i $g(X)$ a $h(Y)$.
]

#karticka(id: "iid", druh: "definice")[
  Co znamená i.i.d.?
][
  Veličiny jsou nezávislé a stejně rozdělené (independent and identically
  distributed, i.i.d.).

  Nezávislost a stejné rozdělení spolu nesouvisí: veličiny mohou být nezávislé
  a různě rozdělené, nebo závislé a stejně rozdělené (například $X$ a $1 - X$ pro
  $X sim Bern(1/2)$).
]

#karticka(id: "binomicke-jako-soucet", druh: "veta")[
  Binomické rozdělení jako součet Bernoulliho veličin
][
  Je-li $X sim Bin(n, p)$ počet úspěchů v $n$ nezávislých Bernoulliho pokusech,
  pak $X = X_1 + dots.c + X_n$, kde $X_j$ je indikátor úspěchu v $j$-tém pokusu.
  $X_1, ..., X_n$ jsou i.i.d. $Bern(p)$.
]

#karticka(id: "soucet-binomickych", druh: "veta")[
  Součet nezávislých binomických veličin
][
  Je-li $X sim Bin(n, p)$, $Y sim Bin(m, p)$ a $X$ je nezávislá na $Y$, pak
  $ X + Y sim Bin(n + m, p). $
  Pozor: obě veličiny musí mít stejné $p$.
]

#karticka(id: "podminena-nezavislost-velicin", druh: "definice")[
  Definice podmíněné nezávislosti náhodných veličin
][
  Náhodné veličiny $X$ a $Y$ jsou podmíněně nezávislé za podmínky veličiny $Z$,
  jestliže pro všechna $x, y in RR$ a všechna $z$ z nosiče $Z$ platí
  $ P(X <= x, Y <= y|Z = z) = P(X <= x|Z = z) P(Y <= y|Z = z). $

  Nezávislost neimplikuje podmíněnou nezávislost ani naopak. Příklady: hra
  panna/orel (matching pennies) s $Z = X Y$ pro nezávislá znaménka $X, Y$;
  dvě partie tenisu s neznámým z dvojčat různé síly.
]

#karticka(id: "binomicke-za-podminky-souctu", druh: "veta")[
  Podmíněné rozdělení $X$ za podmínky $X + Y = r$ pro nezávislé binomické $X$, $Y$
][
  Je-li $X sim Bin(n, p)$, $Y sim Bin(m, p)$ a $X$ nezávislá na $Y$, pak
  $ X|X + Y = r quad sim quad HGeom(n, m, r). $
  Příběh: z $n + m$ pokusů bylo $r$ úspěšných; všechny volby, které to byly,
  jsou stejně pravděpodobné. Výsledek nezávisí na $p$.
]

#karticka(id: "hgeom-limita-bin", druh: "veta")[
  Binomické rozdělení jako limita hypergeometrického
][
  Je-li $X sim HGeom(w, b, n)$ a $N = w + b -> oo$ tak, že $p = w \/ (w + b)$
  zůstává pevné, konverguje pravděpodobnostní funkce $X$ k pravděpodobnostní
  funkci $Bin(n, p)$. Pro $N$ velké vůči $n$ lze tedy $HGeom(w, b, n)$
  aproximovat rozdělením $Bin(n, w \/ (w + b))$.

  Intuice: v obrovské populaci se výběr bez vracení skoro neliší od výběru
  s vracením.
]

// ===== 4. Střední hodnota =====

#karticka(id: "stredni-hodnota-diskretni", druh: "definice")[
  Definice střední hodnoty diskrétní náhodné veličiny
][
  Je-li $X$ diskrétní s nosičem $x_1, x_2, ...$, je střední hodnota (expected
  value, expectation, mean) $X$
  $ Ev(X) = sum_(j = 1)^oo x_j P(X = x_j), $
  pokud řada konverguje absolutně (jinak střední hodnota neexistuje).
  Pro konečný nebo spočetný prostor elementárních jevů $S$ ekvivalentně
  $Ev(X) = sum_(s in S) X(s) P({s})$, kde se sčítá přes jednotlivé výsledky $s$
  (v knize „oblázky“).
]

#karticka(id: "stredni-hodnota-zavisi-na-rozdeleni", druh: "tvrzeni")[
  Závisí střední hodnota na veličině, nebo jen na rozdělení?
][
  Jen na rozdělení: mají-li $X$ a $Y$ stejné rozdělení, pak $Ev(X) = Ev(Y)$
  (existuje-li jedna z nich). Opak neplatí.
]

#karticka(id: "linearita-stredni-hodnoty", druh: "veta")[
  Linearita střední hodnoty
][
  Pro libovolné náhodné veličiny $X$, $Y$ a konstantu $c$ platí
  $ Ev(X + Y) = Ev(X) + Ev(Y), quad Ev(c X) = c Ev(X). $
  Veličiny *nemusí být nezávislé*.
]

#karticka(id: "monotonie-stredni-hodnoty", druh: "tvrzeni")[
  Monotonie střední hodnoty
][
  Je-li $X >= Y$ s pravděpodobností 1, pak $Ev(X) >= Ev(Y)$, přičemž rovnost
  nastane, právě když $X = Y$ s pravděpodobností 1.
]

#karticka(id: "stredni-hodnota-bin-hgeom", druh: "tvrzeni")[
  Střední hodnota binomického a hypergeometrického rozdělení (odvození pomocí
  indikátorů)
][
  $ X sim Bin(n, p) => Ev(X) = n p, quad
    X sim HGeom(w, b, n) => Ev(X) = (n w) / (w + b). $
  Odvození: $X = I_1 + dots.c + I_n$, kde $I_j$ je indikátor úspěchu
  (bílé koule) v $j$-tém tahu. Ze symetrie je $Ev(I_j) = p$, resp.
  $w \/ (w + b)$, a sečte se podle linearity. U hypergeometrického jsou
  indikátory závislé, linearita ale platí i tak.
]

#karticka(id: "pribeh-geometrickeho-rozdeleni", druh: "definice")[
  Příběh geometrického rozdělení
][
  Provádíme nezávislé Bernoulliho pokusy s pravděpodobností úspěchu $p in (0, 1)$.
  Počet *neúspěchů před prvním úspěchem* $X$ má geometrické rozdělení,
  $X sim Geom(p)$, a
  $ P(X = k) = q^k p, quad k in NN_0. $

  Pozor: v knize Geom nezahrnuje úspěšný pokus a začíná od 0.
]

#karticka(id: "geometricka-cdf", druh: "veta")[
  Distribuční funkce geometrického rozdělení
][
  Je-li $X sim Geom(p)$, pak pro $x >= 0$
  $ F(x) = 1 - q^(floor(x) + 1) $
  a $F(x) = 0$ pro $x < 0$. Ekvivalentně $P(X >= k) = q^k$ pro $k in NN_0$
  (prvních $k$ pokusů jsou neúspěchy).
]

#karticka(id: "rozdeleni-prvniho-uspechu", druh: "definice")[
  Definice rozdělení prvního úspěchu (First Success)
][
  Při nezávislých Bernoulliho pokusech s pravděpodobností úspěchu $p$ má počet
  pokusů *včetně* prvního úspěchu $Y$ rozdělení prvního úspěchu,
  $Y sim FS(p)$:
  $ P(Y = k) = q^(k - 1) p, quad k = 1, 2, ... $
  Platí $Y - 1 sim Geom(p)$ a naopak $X sim Geom(p) => X + 1 sim FS(p)$.
]

#karticka(id: "stredni-hodnota-geometrickeho", druh: "tvrzeni")[
  Střední hodnota geometrického a prvního úspěchu
][
  Je-li $X sim Geom(p)$, pak $Ev(X) = q / p$. Je-li $Y sim FS(p)$, pak
  $Ev(Y) = 1/p$.

  Odvození přes analýzu prvního kroku: $Ev(Y) = 1 + q Ev(Y)$; nebo derivací
  geometrické řady $sum_k k q^(k - 1) = 1 \/ (1 - q)^2$.
]

#karticka(id: "pribeh-negativne-binomickeho", druh: "definice")[
  Příběh negativně binomického rozdělení
][
  Provádíme nezávislé Bernoulliho pokusy s pravděpodobností úspěchu $p$. Počet
  *neúspěchů před $r$-tým úspěchem* $X$ má negativně binomické rozdělení,
  $X sim NBin(r, p)$, a
  $ P(X = n) = binom(n + r - 1, r - 1) p^r q^n, quad n in NN_0. $
  Zdůvodnění: poslední pokus je úspěch a mezi předchozími $n + r - 1$ pokusy je
  $r - 1$ úspěchů.
]

#karticka(id: "nbin-jako-soucet-geom", druh: "veta")[
  Negativně binomické rozdělení jako součet geometrických
][
  Je-li $X sim NBin(r, p)$, pak $X = X_1 + dots.c + X_r$, kde $X_i$ jsou i.i.d.
  $Geom(p)$ ($X_i$ je počet neúspěchů mezi $(i-1)$-ním a $i$-tým úspěchem).
  Proto $Ev(X) = r q \/ p$.
]

#karticka(id: "sberatel-kuponu", druh: "tvrzeni")[
  Úloha sběratele kupónů (coupon collector): střední počet kupónů do úplné sady
][
  Existuje $n$ druhů kupónů, každý získaný kupón je nezávisle a se stejnou
  pravděpodobností libovolného druhu. Pro počet $N$ kupónů potřebných
  k úplné sadě platí
  $ Ev(N) = n sum_(j = 1)^n 1 / j approx n (ln n + 0.577). $
  Odvození: $N = N_1 + dots.c + N_n$, kde $N_j$ je počet dalších kupónů do
  $j$-tého nového druhu; $N_j sim FS((n - j + 1) \/ n)$, tedy
  $Ev(N_j) = n \/ (n - j + 1)$, a sečte se podle linearity.
]

#karticka(id: "vlastnosti-indikatoru", druh: "veta")[
  Vlastnosti indikátorů
][
  Pro jevy $A$, $B$ platí
  + $(I_A)^k = I_A$ pro každé $k in NN$,
  + $I_(A^c) = 1 - I_A$,
  + $I_(A inter B) = I_A I_B$,
  + $I_(A union B) = I_A + I_B - I_A I_B$.
]

#karticka(id: "zakladni-most", druh: "veta")[
  Základní most mezi pravděpodobností a střední hodnotou
][
  Pro každý jev $A$ platí (fundamental bridge)
  $ P(A) = Ev(I_A). $
]

#karticka(id: "booleova-nerovnost", druh: "veta")[
  Booleova (Bonferroniho) nerovnost a její důkaz pomocí indikátorů
][
  Pro libovolné jevy $A_1, ..., A_n$ platí (Boole's inequality)
  $ P(A_1 union dots.c union A_n) <= P(A_1) + dots.c + P(A_n). $
  Důkaz: $I(A_1 union dots.c union A_n) <= I(A_1) + dots.c + I(A_n)$; vezmeme
  střední hodnotu obou stran a použijeme linearitu a základní most.

  Stejně lze dokázat princip inkluze a exkluze: roznásobit
  $ 1 - I(A_1 union dots.c union A_n) = (1 - I(A_1)) dots.c (1 - I(A_n)) $
  a vzít střední hodnotu.
]

#karticka(id: "indikatory-a-linearita", druh: "postup")[
  Jak spočítat $Ev(X)$, když $X$ je počet výskytů něčeho?
][
  + Vyjádřit $X$ jako součet indikátorů $X = I_1 + dots.c + I_n$; jeden indikátor
    pro každé místo, kde se jev může vyskytnout.
  + Spočítat $Ev(I_j) = P(A_j)$ základním mostem, často pomůže symetrie.
  + Sečíst podle linearity: $Ev(X) = sum_j P(A_j)$.

  Indikátory nemusí být nezávislé. Příklady: počet shod v de Montmortově úloze
  ($Ev = 1$), počet lokálních maxim, počet párů se stejnými narozeninami.
]

#karticka(id: "stredni-hodnota-pres-chvost", druh: "veta")[
  Střední hodnota nezáporné celočíselné veličiny přes funkci přežití
][
  Nechť $X$ je nezáporná celočíselná veličina a $G(x) = 1 - F(x) = P(X > x)$ její
  funkce přežití (survival function). Pak
  $ Ev(X) = sum_(n = 0)^oo G(n) = sum_(n = 0)^oo P(X > n). $
  Důkaz: $X = sum_(n = 0)^oo I(X > n)$ a linearita.
]

#karticka(id: "lotus-diskretni", druh: "veta")[
  Zákon nevědomého statistika (LOTUS) pro diskrétní veličiny
][
  Je-li $X$ diskrétní a $g: RR -> RR$, pak (law of the unconscious statistician)
  $ Ev(g(X)) = sum_x g(x) P(X = x), $
  kde se sčítá přes nosič $X$. Rozdělení $g(X)$ není třeba znát.
]

#karticka(id: "e-g-x-neni-g-e-x", druh: "postup")[
  Častá chyba při výpočtu $Ev(g(X))$
][
  Prohodit $Ev$ a $g$, tj. psát $Ev(g(X)) = g(Ev(X))$. Pro nelineární $g$ to
  obecně neplatí (například $Ev(X^2) != (Ev X)^2$, $Ev(1\/X) != 1 \/ Ev(X)$).
  Správně se použije LOTUS. Rovnost platí pro lineární $g(x) = a x + b$.

  Svatopetrohradský paradox (St. Petersburg paradox): pro počet hodů do prvního
  orla $N sim FS(1/2)$ je výhra $2^N$ a $Ev(2^N) = oo$, ale $2^(Ev N) = 4$.
]

#karticka(id: "rozptyl", druh: "definice")[
  Definice rozptylu a směrodatné odchylky
][
  Rozptyl (variance) náhodné veličiny $X$ je
  $ Var(X) = Ev((X - Ev X)^2). $
  Směrodatná odchylka (standard deviation) je $SD(X) = sqrt(Var(X))$.
]

#karticka(id: "vypocet-rozptylu", druh: "veta")[
  Vzorec pro výpočet rozptylu
][
  Pro každou náhodnou veličinu $X$ platí
  $ Var(X) = Ev(X^2) - (Ev X)^2. $
  Důkaz: roznásobit $(X - mu)^2$, kde $mu = Ev X$, a použít linearitu.
]

#karticka(id: "vlastnosti-rozptylu", druh: "tvrzeni")[
  Vlastnosti rozptylu
][
  - $Var(X + c) = Var(X)$ pro každou konstantu $c$,
  - $Var(c X) = c^2 Var(X)$,
  - jsou-li $X$ a $Y$ nezávislé, pak $Var(X + Y) = Var(X) + Var(Y)$
    (pro závislé obecně ne, například $Var(X + X) = 4 Var(X)$),
  - $Var(X) >= 0$, přičemž rovnost platí, právě když $P(X = a) = 1$ pro nějakou
    konstantu $a$.
]

#karticka(id: "poissonovo-rozdeleni", druh: "definice")[
  Definice Poissonova rozdělení
][
  $X$ má Poissonovo rozdělení s parametrem $lambda > 0$, $X sim Pois(lambda)$,
  jestliže
  $ P(X = k) = (e^(-lambda) lambda^k) / k!, quad k in NN_0. $
  Platí $Ev(X) = Var(X) = lambda$. Součet pravděpodobností je 1 díky Taylorově
  řadě $e^lambda = sum_k lambda^k \/ k!$.
]

#karticka(id: "poissonovo-paradigma", druh: "tvrzeni")[
  Poissonovo paradigma (zákon vzácných jevů)
][
  Nechť $A_1, ..., A_n$ jsou jevy s $p_j = P(A_j)$, kde $n$ je velké, $p_j$ jsou
  malá a jevy jsou nezávislé nebo slabě závislé. Pak počet nastalých jevů
  $X = sum_(j = 1)^n I(A_j)$ má přibližně rozdělení $Pois(lambda)$,
  $lambda = sum_(j = 1)^n p_j$ (Poisson paradigm, law of rare events).

  Pravděpodobnosti $p_j$ nemusí být stejné. Použití: například pro $k$ lidí
  $ P("žádná shoda narozenin") approx exp(-binom(k, 2) \/ 365). $
]

#karticka(id: "soucet-poissonovych", druh: "veta")[
  Součet nezávislých Poissonových veličin
][
  Je-li $X sim Pois(lambda_1)$, $Y sim Pois(lambda_2)$ a $X$ nezávislá na $Y$, pak
  $ X + Y sim Pois(lambda_1 + lambda_2). $
]

#karticka(id: "poisson-za-podminky-souctu", druh: "veta")[
  Podmíněné rozdělení $X$ za podmínky $X + Y = n$ pro nezávislé Poissonovy
  $X$, $Y$
][
  Je-li $X sim Pois(lambda_1)$, $Y sim Pois(lambda_2)$ a $X$ nezávislá na $Y$, pak
  $ X|X + Y = n quad sim quad Bin(n, lambda_1 / (lambda_1 + lambda_2)). $
]

#karticka(id: "poissonova-aproximace-binomickeho", druh: "veta")[
  Poissonova aproximace binomického rozdělení
][
  Je-li $X sim Bin(n, p)$ a $n -> oo$, $p -> 0$ tak, že $n p -> lambda$, pak
  pravděpodobnostní funkce $X$ konverguje k pravděpodobnostní funkci
  $Pois(lambda)$.
]

#karticka(id: "vztahy-hgeom-bin-pois", druh: "tvrzeni")[
  Vztahy mezi hypergeometrickým, binomickým a Poissonovým rozdělením
][
  - HGeom $->$ Bin limitou (velká populace), Bin $->$ HGeom podmíněním
    (nezávislé $Bin(n, p)$, $Bin(m, p)$ za podmínky součtu).
  - Bin $->$ Pois limitou ($n -> oo$, $p -> 0$, $n p -> lambda$),
    Pois $->$ Bin podmíněním (nezávislé Poissonovy veličiny za podmínky součtu).
]

#karticka(id: "pravdepodobnostni-metoda", druh: "tvrzeni")[
  Princip možnosti a princip dobrého skóre (důkaz existence pomocí
  pravděpodobnosti)
][
  Vybereme objekt z konečné množiny náhodně.
  - *Princip možnosti* (possibility principle): má-li jev „vybraný objekt má
    vlastnost $V$“ kladnou pravděpodobnost, existuje objekt s vlastností $V$.
  - *Princip dobrého skóre* (good score principle): je-li $X$ skóre náhodně
    vybraného objektu a $Ev(X) >= c$, existuje objekt se skóre alespoň $c$.
]

#karticka(id: "symetrie-pri-indikatorech", druh: "postup")[
  Jak využít symetrii při výpočtu pravděpodobností a středních hodnot?
][
  Hledat veličiny nebo jevy, které jsou ze symetrie stejně rozdělené, například
  „$j$-tá karta je eso“ má pro každé $j$ stejnou pravděpodobnost $4/52$, nebo
  $Ev(X_1 \/ (X_1 + dots.c + X_n)) = 1/n$ pro i.i.d. kladné $X_j$ (součet přes
  $j$ je 1). Pak stačí spočítat jeden případ a vynásobit počtem případů,
  případně využít, že součet všech případů je známý.
]
