#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost: Matematické minimum (Blitzstein–Hwang)])[
  Matematické minimum podle přílohy A knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019: množiny, funkce,
  matice, diferenční a diferenciální rovnice, parciální derivace, vícenásobné
  integrály a součty.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly.
]

// ===== Množiny =====

#karticka(id: "prazdna-mnozina", druh: "definice")[
  Prázdná množina a rozdíl mezi $emptyset$ a ${emptyset}$
][
  Prázdná množina (empty set) $emptyset = {}$ nemá žádný prvek. Množina
  ${emptyset}$ má jeden prvek, a to prázdnou množinu („prázdný sáček v sáčku“).
]

#karticka(id: "podmnozina-dukaz", druh: "postup")[
  Jak dokázat $A subset.eq B$ a jak dokázat $A = B$?
][
  - $A subset.eq B$: vzít libovolné $x in A$ a ukázat, že $x in B$.
  - $A = B$: ukázat $A subset.eq B$ a $B subset.eq A$.

  Vždy platí $emptyset subset.eq A$ a $A subset.eq A$.
]

#karticka(id: "mnozinove-operace", druh: "definice")[
  Definice sjednocení, průniku, doplňku a disjunktnosti
][
  - Sjednocení (union) $A union B$: prvky, které jsou v $A$ nebo v $B$ (nebo
    v obou).
  - Průnik (intersection) $A inter B$: prvky, které jsou v $A$ i v $B$.
  - $A$ a $B$ jsou disjunktní (disjoint), je-li $A inter B = emptyset$.
  - Doplněk (complement) $A^c$ vzhledem k základní množině $S$: prvky $S$,
    které nejsou v $A$.
]

#karticka(id: "mnozinove-identity", druh: "tvrzeni")[
  Užitečné množinové identity
][
  - $A inter B$ a $A inter B^c$ jsou disjunktní a
    $(A inter B) union (A inter B^c) = A$,
  - $A inter B = A$, právě když $A subset.eq B$,
  - $A subset.eq B$, právě když $B^c subset.eq A^c$,
  - De Morganovy zákony:
    $(union.big_j A_j)^c = inter.big_j A_j^c$ a $(inter.big_j A_j)^c = union.big_j A_j^c$.
]

#karticka(id: "rozklad-mnoziny", druh: "definice")[
  Definice rozkladu množiny
][
  Podmnožiny $A_1, ..., A_n$ množiny $S$ tvoří rozklad (partition) $S$, jestliže
  $A_1 union dots.c union A_n = S$ a $A_i inter A_j = emptyset$ pro všechna
  $i != j$. Tj. jsou disjunktní a jejich sjednocení je celé $S$.
]

#karticka(id: "mohutnost", druh: "definice")[
  Mohutnost množiny, spočetné a nespočetné množiny
][
  - Mohutnost (cardinality) konečné množiny $A$ je počet prvků $|A|$; platí
    $|A union B| = |A| + |B| - |A inter B|$.
  - Dvě množiny mají stejnou mohutnost, existuje-li mezi nimi vzájemně
    jednoznačné přiřazení.
  - Množina je spočetně nekonečná (countably infinite), má-li stejnou mohutnost
    jako $NN$; spočetná (countable), je-li konečná nebo spočetně nekonečná, jinak
    nespočetná (uncountable). $RR$ i každý interval kladné délky jsou nespočetné.
]

#karticka(id: "kartezsky-soucin", druh: "definice")[
  Definice kartézského součinu
][
  Kartézský součin (Cartesian product) množin $A$ a $B$ je
  $ A times B = {(a, b) : a in A, b in B}. $
  Například $[0, 1] times [0, 1]$ je čtverec a $RR times RR = RR^2$.
]

// ===== Funkce =====

#karticka(id: "funkce", druh: "definice")[
  Definice funkce, definičního oboru, cílové množiny a oboru hodnot
][
  Funkce $f: A -> B$ je deterministické pravidlo, které každému $x in A$ přiřadí
  právě jedno $f(x) in B$. $A$ je definiční obor (domain), $B$ cílová množina
  (target) a obor hodnot (range) je ${y in B : f(x) = y "pro nějaké" x in A}$.

  Je třeba rozlišovat funkci $f$ (pravidlo) a hodnotu $f(x)$ (číslo).
]

#karticka(id: "spojitost-zprava", druh: "definice")[
  Definice spojité a zprava spojité funkce
][
  Funkce $f: RR -> RR$ je spojitá (continuous), jestliže $f(x) -> f(a)$ pro
  $x -> a$ pro každé $a$. Je zprava spojitá (right-continuous), platí-li to při
  přibližování zprava, tj. pro $x -> a$, $x > a$. (Distribuční funkce jsou
  zprava spojité.)
]

#karticka(id: "prosta-funkce", druh: "definice")[
  Definice prosté funkce a inverzní funkce
][
  Funkce $f: A -> B$ je prostá (one-to-one), jestliže $x != y$ implikuje
  $f(x) != f(y)$. Je-li $f$ prostá a $C$ její obor hodnot, existuje inverzní
  funkce $f^(-1): C -> A$, kde $f^(-1)(y)$ je jediné $x in A$ s $f(x) = y$.

  Například $f(x) = x^2$ na $RR$ prostá není, na $[0, oo)$ ano a
  $f^(-1)(y) = sqrt(y)$.
]

#karticka(id: "dirichletuv-princip", druh: "tvrzeni")[
  Dirichletův princip (princip holubníku)
][
  Jsou-li $A$ a $B$ konečné množiny s $|A| > |B|$, neexistuje prostá funkce
  z $A$ do $B$ (pigeonhole principle). Tj. rozmístíme-li $k$ objektů do $n$
  přihrádek a $k > n$, je v některé přihrádce více než jeden objekt.

  Například mezi 366 lidmi mají jistě dva narozeniny ve stejný den.
]

#karticka(id: "rostouci-funkce", druh: "definice")[
  Rostoucí a ryze rostoucí funkce v terminologii knihy
][
  - $f$ je rostoucí (increasing), jestliže $x <= y$ implikuje $f(x) <= f(y)$;
    může být i místy konstantní (v češtině obvykle „neklesající“).
  - $f$ je ryze rostoucí (strictly increasing), jestliže $x < y$ implikuje
    $f(x) < f(y)$.
  - Analogicky klesající a ryze klesající; monotónní = rostoucí nebo klesající.

  Každá ryze monotónní funkce je prostá. Každá distribuční funkce je rostoucí.
]

#karticka(id: "suda-a-licha-funkce", druh: "definice")[
  Sudá a lichá funkce a jejich integrály přes symetrický interval
][
  $f$ je sudá (even), jestliže $f(x) = f(-x)$ pro všechna $x$, a lichá (odd),
  jestliže $f(-x) = -f(x)$ pro všechna $x$. Existuje-li integrál, pak
  $ integral_(-a)^a f(x) dif x = 2 integral_0^a f(x) dif x quad "pro sudou" f,
    quad integral_(-a)^a f(x) dif x = 0 quad "pro lichou" f. $
]

#karticka(id: "konvexni-funkce", druh: "definice")[
  Definice konvexní a konkávní funkce
][
  Funkce $g$ na intervalu $I$ je konvexní (convex), jestliže
  $ g(p x_1 + (1 - p) x_2) <= p g(x_1) + (1 - p) g(x_2) $
  pro všechna $x_1, x_2 in I$ a $p in (0, 1)$ (úsečka mezi body grafu leží nad
  grafem). Existuje-li $g''$, je to ekvivalentní s $g''(x) >= 0$ na $I$.
  $g$ je konkávní (concave), je-li $-g$ konvexní.

  Příklady: $x^2$ je konvexní, $log x$ na $(0, oo)$ konkávní.
]

#karticka(id: "exponenciala-limita", druh: "tvrzeni")[
  Limita definující $e^x$ a vlastnosti exponenciály a logaritmu
][
  Pro každé reálné $x$ platí
  $ (1 + x / n)^n -> e^x quad "pro" n -> oo. $
  $a^x a^y = a^(x + y)$, $a^x b^x = (a b)^x$, $(a^x)^y = a^(x y)$;
  $log_a x + log_a y = log_a (x y)$, $log_a x^n = n log_a x$,
  $log_a x = log x \/ log a$. V knize $log$ bez základu znamená přirozený
  logaritmus.
]

#karticka(id: "dolni-a-horni-cela-cast", druh: "definice")[
  Dolní a horní celá část
][
  - Dolní celá část (floor) $floor(x)$ je největší celé číslo $<= x$, například
    $floor(3.14) = 3$, $floor(-1.3) = -2$.
  - Horní celá část (ceiling) $ceil(x)$ je nejmenší celé číslo $>= x$, například
    $ceil(3.14) = 4$, $ceil(-1.3) = -1$.
]

#karticka(id: "faktorial-a-stirling", druh: "tvrzeni")[
  Faktoriál a Stirlingova formule
][
  $n! = n(n - 1) dots.c 1$ a $0! = 1$ (prázdnou frontu lze sestavit jedním
  způsobem). Stirlingova formule:
  $ n! approx sqrt(2 pi n) (n / e)^n, $
  podíl obou stran konverguje k 1 pro $n -> oo$.
]

#karticka(id: "gama-funkce-minimum", druh: "definice")[
  Gama funkce a její vlastnosti
][
  $ Gamma(a) = integral_0^oo x^a e^(-x) (dif x) / x, quad a > 0. $
  Platí $Gamma(a + 1) = a Gamma(a)$, $Gamma(n) = (n - 1)!$ pro $n in NN$ a
  $Gamma(1\/2) = sqrt(pi)$.
]

// ===== Matice =====

#karticka(id: "nasobeni-matic", druh: "definice")[
  Násobení matic, transpozice a determinant matice $2 times 2$
][
  - Součin matice $A$ typu $m times n$ a $B$ typu $n times r$ je matice $A B$ typu
    $m times r$ s prvky $(A B)_(i j) = sum_(k = 1)^n a_(i k) b_(k j)$. Obecně
    $A B != B A$.
  - Transpozice $A'$ má prvek $(i, j)$ roven $a_(j i)$; $(A B)' = B' A'$.
    Matice je symetrická, je-li $A' = A$.
  - $det mat(a, b; c, d) = a d - b c$.
]

#karticka(id: "vlastni-cisla", druh: "definice")[
  Vlastní čísla a vlastní vektory (levé a pravé)
][
  Vlastní číslo (eigenvalue) matice $A$ typu $n times n$ je číslo $lambda$,
  pro které $A bold(v) = lambda bold(v)$ pro nějaký nenulový sloupcový vektor
  $bold(v)$ (pravý vlastní vektor). Levý vlastní vektor je řádkový vektor
  $bold(w)$ s $bold(w) A = lambda bold(w)$.

  Stacionární rozdělení Markovova řetězce je levý vlastní vektor matice
  přechodu pro vlastní číslo 1.
]

#karticka(id: "perronova-frobeniova-veta", druh: "veta")[
  Perronova–Frobeniova věta (verze z knihy)
][
  Nechť $A$ je čtvercová matice s nezápornými prvky, součet každého řádku je 1
  a pro všechna $i$, $j$ existuje $k$, pro které je prvek $(i, j)$ matice $A^k$
  kladný. Pak 1 je vlastní číslo $A$, je to největší vlastní číslo a
  odpovídající vlastní vektor lze zvolit s kladnými prvky.
]

// ===== Rovnice =====

#karticka(id: "diferencni-rovnice", druh: "postup")[
  Jak vyřešit lineární diferenční rovnici $p_i = p dot p_(i + 1) + q dot p_(i - 1)$?
][
  + Hledat řešení tvaru $p_i = x^i$; dosazením vznikne charakteristická
    rovnice $p x^2 - x + q = 0$.
  + Má-li dva různé kořeny $r_1$, $r_2$, je obecné řešení
    $p_i = a r_1^i + b r_2^i$; má-li dvojnásobný kořen $r$, je
    $p_i = a r^i + b i r^i$.
  + Konstanty $a$, $b$ určit z okrajových podmínek.

  Pro $q = 1 - p$ jsou kořeny 1 a $q \/ p$, takže
  $p_i = a + b (q\/p)^i$ pro $p != q$ a $p_i = a + b i$ pro $p = q$.
]

#karticka(id: "diferencialni-rovnice", druh: "postup")[
  Jak vyřešit separovatelnou diferenciální rovnici, například
  $(dif y) / (dif x) = 3 y$?
][
  Separovat proměnné: $(dif y) / y = 3 dif x$, integrovat obě strany:
  $log y = 3 x + c$, tedy obecné řešení $y = C e^(3 x)$. Konkrétní řešení určí
  jeden zadaný bod grafu.
]

#karticka(id: "parcialni-derivace", druh: "definice")[
  Parciální derivace a Jacobiho matice
][
  Parciální derivace podle $x$ se počítá jako obyčejná derivace, ostatní
  proměnné se drží konstantní. Za mírných předpokladů nezáleží na pořadí:
  $(partial^2 f) / (partial x partial y) = (partial^2 f) / (partial y partial x)$.

  Jacobiho matice (Jacobian) zobrazení $(x_1, ..., x_n) |-> (y_1, ..., y_n)$ je
  matice parciálních derivací $(partial y_i \/ partial x_j)_(i, j = 1)^n$.
]

// ===== Vícenásobné integrály =====

#karticka(id: "zamena-poradi-integrace", druh: "postup")[
  Na co dát pozor při záměně pořadí integrace ve dvojném integrálu?
][
  Na meze: vnitřní meze mohou záviset na vnější proměnné, vnější meze jsou
  konstanty. Nejlépe nakreslit oblast a popsat ji znovu. Například oblast
  $0 <= x <= y <= 1$:
  $ integral_0^1 integral_0^y h(x, y) dif x dif y
    = integral_0^1 integral_x^1 h(x, y) dif y dif x. $
]

#karticka(id: "substituce-ve-dvojnem-integralu", druh: "veta")[
  Substituce ve dvojném integrálu
][
  Nechť $x = g(u, v)$, $y = h(u, v)$ je invertibilní transformace, $A$ oblast
  v rovině $(x, y)$ a $B$ odpovídající oblast v rovině $(u, v)$. Pak
  $ integral.double_A f(x, y) dif x dif y
    = integral.double_B f(g(u, v), h(u, v)) abs((partial(x, y)) / (partial(u, v))) dif u dif v, $
  kde $abs((partial(x, y)) / (partial(u, v)))$ je absolutní hodnota determinantu
  Jacobiho matice (parciální derivace spojité, determinant nenulový).
]

#karticka(id: "polarni-souradnice", druh: "tvrzeni")[
  Polární souřadnice ve dvojném integrálu
][
  Pro $x = r cos theta$, $y = r sin theta$ je absolutní hodnota determinantu
  Jacobiho matice $r$, tedy $dif x dif y = r dif r dif theta$.

  Příklad: obsah jednotkového kruhu je
  $integral_0^(2 pi) integral_0^1 r dif r dif theta = pi$. Objem jednotkové
  koule v $RR^n$ je $pi^(n \/ 2) \/ Gamma(n\/2 + 1)$.
]

// ===== Součty =====

#karticka(id: "binomicka-veta-minimum", druh: "veta")[
  Binomická věta a konvence $0^0$
][
  Pro každé $n in NN_0$
  $ (x + y)^n = sum_(k = 0)^n binom(n, k) x^k y^(n - k). $
  Kniha definuje $0^0 = 1$, aby věta platila i pro $x = 0$, $y = 1$.
]

#karticka(id: "geometricka-rada", druh: "tvrzeni")[
  Součet nekonečné a konečné geometrické řady
][
  Pro $|x| < 1$ je
  $ sum_(n = 0)^oo x^n = 1 / (1 - x), $
  pro $|x| >= 1$ řada diverguje. Pro $x != 1$ je
  $ sum_(k = 0)^n x^k = (1 - x^(n + 1)) / (1 - x) $
  ($n + 1$ v exponentu je počet členů).
]

#karticka(id: "taylorova-rada-exp", druh: "tvrzeni")[
  Taylorova řada $e^x$
][
  Pro všechna reálná $x$ platí
  $ sum_(n = 0)^oo x^n / n! = e^x. $
]

#karticka(id: "harmonicka-rada", druh: "tvrzeni")[
  Konvergence řad $sum 1 \/ n^c$ a částečné součty harmonické řady
][
  $sum_(n = 1)^oo 1 \/ n^c$ konverguje pro $c > 1$ a diverguje pro $c <= 1$
  ($c = 1$ je harmonická řada). Pro velká $n$ je
  $ sum_(k = 1)^n 1 / k approx log n + gamma, $
  kde $gamma approx 0.577$ je Eulerova–Mascheroniho konstanta.
]

#karticka(id: "soucty-mocnin", druh: "tvrzeni")[
  Součty prvních $n$ přirozených čísel, jejich čtverců a třetích mocnin
][
  $ sum_(k = 1)^n k = (n(n + 1)) / 2 = binom(n + 1, 2), quad
    sum_(k = 1)^n k^2 = (n(n + 1)(2n + 1)) / 6, quad
    sum_(k = 1)^n k^3 = ((n(n + 1)) / 2)^2. $
  Součet prvních $n$ lichých čísel je $n^2$.
]

#karticka(id: "rozpoznavani-vzoru", druh: "postup")[
  Jak sečíst řadu nebo najít Taylorovu řadu bez dlouhého počítání?
][
  Rozpoznáváním vzorů (pattern recognition): převést výraz na tvar známé řady.
  Například
  $ sum_(k = 0)^oo e^(t k) e^(-lambda) lambda^k / k!
    = e^(-lambda) sum_(k = 0)^oo (lambda e^t)^k / k! = e^(lambda(e^t - 1)) $
  nebo $1 \/ (1 - x^3) = sum_(n = 0)^oo x^(3 n)$ pro $|x| < 1$ (geometrická řada).
  Podobně integrál „nenormalizované hustoty“ známého rozdělení je převrácená
  hodnota normalizační konstanty.
]
