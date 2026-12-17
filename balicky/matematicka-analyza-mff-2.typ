#import "karticky.typ": balicek, karticka

#balicek(nazev: [Matematická analýza 2 (MFF)])[
  Definice, věty, lemmata a důsledky podle přednášky L. Picka
  _Matematická analýza 2_, letní semestr 2024–2025, MFF UK.
  Kapitoly 6–10: číselné řady, integrál, metrické prostory I, funkce více
  proměnných I, metrické prostory II.
]

// Zkratky platné pro všechny kartičky v souboru
#let tg = math.op("tg")
#let cotg = math.op("cotg")
#let arctg = math.op("arctg")
#let sign = math.op("sign")
#let Int = math.op("Int")
#let st = math.op("st")
#let dist = math.op("dist")
#let diam = math.op("diam")
#let ceq = $attach(=, t: c)$
#let usum = $overline(S)$
#let lsum = $underline(S)$

// ===== 6. Číselné řady =====

#karticka(id: "ciselna-rada", druh: "definice")[
  Definice číselné řady, její konvergence, divergence a součtu
][
  Nechť $\{a_n\}_(n=1)^oo$ je posloupnost a $s_m = sum_(n=1)^m a_n$ ($m$-tý
  částečný součet). Řada $sum_(n=1)^oo a_n$
  - konverguje, je-li $lim_(m -> oo) s_m$ vlastní,
  - diverguje, jestliže $lim_(m -> oo) s_m$ neexistuje nebo je nevlastní
    (diverguje k $oo$, resp. $-oo$, je-li $lim s_m = oo$, resp. $-oo$).

  Součet řady je $lim_(m -> oo) s_m$, pokud existuje (v $RR^*$).
]

#karticka(id: "geometricka-rada", druh: "definice")[
  Definice geometrické řady a její konvergence
][
  Pro $q in RR$ je $sum_(n=0)^oo q^n$ geometrická řada s kvocientem $q$.
  Konverguje právě tehdy, když $abs(q) < 1$, a pak
  $ sum_(n=0)^oo q^n = 1 / (1 - q). $
]

#karticka(id: "zmena-konecne-mnoha-clenu-rady", druh: "tvrzeni")[
  Změna konečně mnoha členů řady
][
  Existuje-li $n_1 in NN$ takové, že $a_n = b_n$ pro všechna $n >= n_1$, pak
  $sum a_n$ konverguje (má součet) právě tehdy, když $sum b_n$ konverguje
  (má součet). Hodnota součtu se ale změnit může.
]

#karticka(id: "nutna-podminka-konvergence-rady", druh: "veta")[
  Nutná podmínka konvergence řady (Věta 6.1)
][
  Konverguje-li řada $sum_(n=1)^oo a_n$, pak $lim a_n = 0$.

  (Opačná implikace neplatí: $lim 1/n = 0$, ale $sum 1/n$ diverguje.)
]

#karticka(id: "harmonicka-rada", druh: "definice")[
  Definice harmonické řady
][
  Řadu $sum_(n=1)^oo 1/n$ nazýváme harmonickou řadou. Platí
  $sum_(n=1)^oo 1/n = oo$.
]

#karticka(id: "rady-aritmetika", druh: "veta")[
  Řady a aritmetické operace (Věta 6.2)
][
  Nechť řady $sum a_n$ a $sum b_n$ mají součet.
  + Je-li $alpha in RR$ a výraz $alpha sum a_n$ definován, pak $sum alpha a_n$
    má součet a $sum alpha a_n = alpha sum a_n$.
  + Je-li výraz $sum a_n + sum b_n$ definován, pak $sum (a_n + b_n)$ má součet
    a $sum (a_n + b_n) = sum a_n + sum b_n$.

  Důsledek: jsou-li $sum a_n$, $sum b_n$ konvergentní, konvergují i
  $sum alpha a_n$ a $sum (a_n + b_n)$ a platí uvedené rovnosti.
]

#karticka(id: "konvergentni-plus-divergentni", druh: "veta")[
  Součet konvergentní a divergentní řady (Věta 6.3)
][
  Je-li $sum a_n$ konvergentní a $sum b_n$ divergentní, je řada
  $sum (a_n + b_n)$ divergentní.
]

#karticka(id: "bolzano-cauchy-rady", druh: "veta")[
  Bolzanova–Cauchyova podmínka konvergence řady (Věta 6.4)
][
  Řada $sum_(n=1)^oo a_n$ konverguje právě tehdy, když
  $ forall epsilon > 0 space exists n_0 in NN space forall m, n in NN,
    m >= n >= n_0: abs(sum_(k=n)^m a_k) < epsilon. $
]

#karticka(id: "soucet-rady-nezapornych", druh: "veta")[
  Existence součtu řady s nezápornými členy (Věta 6.5)
][
  Každá řada s nezápornými členy má součet (v $[0, oo]$).
]

#karticka(id: "srovnavaci-kriterium-rady", druh: "veta")[
  Srovnávací kritérium pro řady (Věta 6.6)
][
  Nechť $sum a_n$, $sum b_n$ jsou řady s nezápornými členy a existuje
  $n_0 in NN$ takové, že $a_n <= b_n$ pro všechna $n >= n_0$.
  + Konverguje-li $sum b_n$, konverguje i $sum a_n$.
  + Diverguje-li $sum a_n$, diverguje i $sum b_n$.
]

#karticka(id: "limitni-srovnavaci-kriterium-rady", druh: "veta")[
  Limitní srovnávací kritérium pro řady (Věta 6.7)
][
  Nechť $sum a_n$ je řada s nezápornými členy, $sum b_n$ řada s kladnými členy
  a existuje $A = lim a_n / b_n$.
  + Je-li $A in (0, oo)$, pak $sum a_n$ konverguje, právě když konverguje
    $sum b_n$.
  + Je-li $A = 0$ a $sum b_n$ konverguje, konverguje i $sum a_n$.
  + Je-li $A = oo$ a $sum a_n$ konverguje, konverguje i $sum b_n$.
]

#karticka(id: "odmocninove-kriterium-nezaporne", druh: "veta")[
  Cauchyovo odmocninové kritérium pro řady s nezápornými členy (Věta 6.8)
][
  Nechť $sum a_n$ je řada s nezápornými členy.
  + Existuje-li $q in (0, 1)$ a $n_0$ s $root(n, a_n) <= q$ pro $n >= n_0$,
    pak $sum a_n$ konverguje.
  + Je-li $limsup root(n, a_n) < 1$, pak $sum a_n$ konverguje.
  + Je-li $lim root(n, a_n) < 1$, pak $sum a_n$ konverguje.
  + Je-li $limsup root(n, a_n) > 1$, pak $sum a_n$ diverguje.
  + Je-li $lim root(n, a_n) > 1$, pak $sum a_n$ diverguje.

  Pro $lim root(n, a_n) = 1$ nelze rozhodnout ($sum 1/n$, $sum 1/n^2$).
]

#karticka(id: "podilove-kriterium-kladne", druh: "veta")[
  d’Alembertovo podílové kritérium pro řady s kladnými členy (Věta 6.9)
][
  Nechť $sum a_n$ je řada s kladnými členy.
  + Existuje-li $q in (0, 1)$ a $n_0$ s $a_(n+1) / a_n <= q$ pro $n >= n_0$,
    pak $sum a_n$ konverguje.
  + Je-li $limsup a_(n+1) / a_n < 1$, pak $sum a_n$ konverguje.
  + Je-li $lim a_(n+1) / a_n < 1$, pak $sum a_n$ konverguje.
  + Je-li $lim a_(n+1) / a_n > 1$, pak $sum a_n$ diverguje.

  Pro $lim a_(n+1) / a_n = 1$ nelze rozhodnout; $limsup a_(n+1) / a_n > 1$
  divergenci nezaručuje.
]

#karticka(id: "kondenzacni-kriterium", druh: "veta")[
  Kondenzační kritérium (Věta 6.10)
][
  Nechť $\{a_n\}$ je nerostoucí posloupnost nezáporných čísel. Pak
  $sum_(n=1)^oo a_n$ konverguje právě tehdy, když konverguje
  $sum_(n=0)^oo 2^n a_(2^n)$.
]

#karticka(id: "rada-n-alfa-log-beta", druh: "tvrzeni")[
  Konvergence řady $sum 1 / (n^alpha (log n)^beta)$
][
  Pro $alpha, beta in RR$ řada $sum_(n=2)^oo 1 / (n^alpha (log n)^beta)$
  konverguje právě tehdy, když $alpha > 1$, nebo $alpha = 1$ a $beta > 1$.

  Speciálně $sum_(n=1)^oo 1 / n^alpha$ konverguje právě pro $alpha > 1$.
]

#karticka(id: "leibnizova-veta", druh: "veta")[
  Leibnizova věta (Věta 6.11)
][
  Nechť $\{a_n\}$ je monotónní posloupnost s $lim a_n = 0$. Potom řada
  $sum_(n=1)^oo (-1)^n a_n$ konverguje.
]

#karticka(id: "abelova-parcialni-sumace", druh: "lemma")[
  Abelova parciální sumace
][
  Nechť $a_1, ..., a_m, b_1, ..., b_m in RR$ a $n <= m$.
  + Pro $sigma_k = sum_(j=n)^k a_j$, $k = n, ..., m$, platí
    $ sum_(j=n)^m a_j b_j = sum_(j=n)^(m-1) sigma_j (b_j - b_(j+1)) + sigma_m b_m. $
  + Pro $s_k = sum_(j=1)^k a_j$, $k = 0, ..., m$, platí
    $ sum_(j=n)^m a_j b_j = -s_(n-1) b_n + sum_(j=n)^(m-1) s_j (b_j - b_(j+1)) + s_m b_m. $
]

#karticka(id: "abel-dirichlet-rady", druh: "veta")[
  Abelovo a Dirichletovo kritérium pro řady (Věta 6.12)
][
  Nechť $\{b_n\}$ je monotónní a platí alespoň jedna z podmínek
  - (A) $\{b_n\}$ je omezená a $sum a_n$ konverguje,
  - (D) $lim b_n = 0$ a posloupnost částečných součtů $sum a_n$ je omezená.

  Pak řada $sum_(n=1)^oo a_n b_n$ konverguje.
  (Leibnizova věta je speciální případ (D).)
]

#karticka(id: "absolutni-konvergence", druh: "definice")[
  Definice absolutní a neabsolutní konvergence řady
][
  Řada $sum a_n$ je absolutně konvergentní, je-li řada $sum abs(a_n)$
  konvergentní. Je-li $sum a_n$ konvergentní, ale ne absolutně konvergentní,
  je neabsolutně konvergentní.

  Řada, jejíž členy nemění znaménko, konverguje právě tehdy, když konverguje
  absolutně.
]

#karticka(id: "absolutni-konvergence-implikuje", druh: "veta")[
  Absolutní a neabsolutní konvergence (Věta 6.13)
][
  Je-li řada $sum a_n$ absolutně konvergentní, je konvergentní a platí
  $ abs(sum_(n=1)^oo a_n) <= sum_(n=1)^oo abs(a_n). $
]

#karticka(id: "odmocninove-kriterium-absolutni", druh: "veta")[
  Cauchyovo odmocninové kritérium pro absolutní konvergenci (Věta 6.14)
][
  Nechť $sum a_n$ je řada.
  + Existuje-li $q in (0, 1)$ a $n_0$ s $root(n, abs(a_n)) <= q$ pro $n >= n_0$,
    je $sum a_n$ absolutně konvergentní.
  + Je-li $limsup root(n, abs(a_n)) < 1$, je $sum a_n$ absolutně konvergentní.
  + Je-li $lim root(n, abs(a_n)) < 1$, je $sum a_n$ absolutně konvergentní.
  + Je-li $limsup root(n, abs(a_n)) > 1$, neplatí $lim a_n = 0$, a $sum a_n$
    tedy diverguje.
  + Je-li $lim root(n, abs(a_n)) > 1$, $sum a_n$ diverguje.
]

#karticka(id: "podilove-kriterium-absolutni", druh: "veta")[
  d’Alembertovo podílové kritérium pro absolutní konvergenci (Věta 6.15)
][
  Nechť $sum a_n$ je řada s nenulovými členy.
  + Existuje-li $q in (0, 1)$ a $n_0$ s $abs(a_(n+1)) / abs(a_n) <= q$ pro
    $n >= n_0$, je $sum a_n$ absolutně konvergentní.
  + Je-li $limsup abs(a_(n+1)) / abs(a_n) < 1$, je $sum a_n$ absolutně
    konvergentní.
  + Je-li $lim abs(a_(n+1)) / abs(a_n) < 1$, je $sum a_n$ absolutně
    konvergentní.
  + Je-li $lim abs(a_(n+1)) / abs(a_n) > 1$, neplatí $lim a_n = 0$, a
    $sum a_n$ tedy diverguje.
]

#karticka(id: "prerovnani-rady", druh: "definice")[
  Definice přerovnání řady
][
  Nechť $sum_(n=1)^oo a_n$ je řada a $pi: NN -> NN$ je bijekce. Řadu
  $sum_(n=1)^oo a_(pi(n))$ nazýváme přerovnáním řady $sum_(n=1)^oo a_n$.
]

#karticka(id: "lemma-zbytek-rady", druh: "lemma")[
  Lemma o zbytku konvergentní řady
][
  Konverguje-li řada $sum_(n=1)^oo a_n$, pak pro každé $epsilon > 0$ existuje
  $n_0 in NN$ takové, že $abs(sum_(n=n_0)^oo a_n) < epsilon$.
]

#karticka(id: "prerovnani-absolutne-konvergentni", druh: "veta")[
  Přerovnání absolutně konvergentní řady (Věta 6.16)
][
  Nechť $sum a_n$ absolutně konverguje a $pi: NN -> NN$ je bijekce. Pak
  přerovnaná řada $sum a_(pi(n))$ absolutně konverguje a
  $ sum_(n=1)^oo a_(pi(n)) = sum_(n=1)^oo a_n. $
]

#karticka(id: "riemannova-veta-rady", druh: "veta")[
  Riemannova věta o přerovnání (Věta 6.17)
][
  Nechť řada $sum a_n$ konverguje neabsolutně a $s in RR^*$. Pak existuje
  přerovnání této řady se součtem $s$.
]

#karticka(id: "zobecnena-riemannova-veta", druh: "veta")[
  Zobecněná Riemannova věta (Věta 6.18)
][
  Nechť řada $sum a_n$ konverguje neabsolutně a $alpha, beta in RR^*$,
  $alpha <= beta$. Pak existuje bijekce $pi: NN -> NN$ taková, že pro částečné
  součty $\{sigma_n\}$ řady $sum a_(pi(n))$ platí
  $ liminf sigma_n = alpha quad "a" quad limsup sigma_n = beta. $
]

#karticka(id: "cauchyuv-soucin", druh: "definice")[
  Definice Cauchyova součinu řad
][
  Cauchyovým součinem řad $sum_(n=1)^oo a_n$ a $sum_(m=1)^oo b_m$ rozumíme
  řadu $sum_(k=1)^oo c_k$, kde
  $ c_k = sum_(i=1)^k a_(k+1-i) b_i, quad k in NN. $
]

#karticka(id: "mertensova-veta", druh: "veta")[
  Mertensova věta (Věta 6.19)
][
  Nechť $sum a_n$ absolutně konverguje a $sum b_n$ konverguje. Pak jejich
  Cauchyův součin konverguje a jeho součet je
  $(sum_(n=1)^oo a_n) dot (sum_(n=1)^oo b_n)$.

  Důsledek: Cauchyův součin dvou absolutně konvergentních řad je absolutně
  konvergentní.

  (Pouhá konvergence obou řad nestačí, např. $a_n = b_n = (-1)^n / sqrt(n)$.)
]

#karticka(id: "abelova-veta-cauchyuv-soucin", druh: "veta")[
  Abelova věta o Cauchyově součinu (Věta 6.20)
][
  Nechť $sum a_n$ a $sum b_m$ jsou konvergentní řady, jejichž Cauchyův součin
  konverguje. Pak
  $ sum_(k=1)^oo sum_(i=1)^k a_(k+1-i) b_i
    = (sum_(n=1)^oo a_n) dot (sum_(m=1)^oo b_m). $
]

#karticka(id: "taylorova-rada", druh: "definice")[
  Definice Taylorovy a Maclaurinovy řady
][
  Má-li $f$ v bodě $a in RR$ derivace všech řádů, nazýváme řadu
  $ sum_(n=0)^oo 1/(n!) f^((n))(a) (x - a)^n, quad x in RR, $
  Taylorovou řadou funkce $f$ o středu $a$; pro $a = 0$ Maclaurinovou řadou.

  Konvergence Taylorovy řady nezaručuje, že je jejím součtem $f(x)$: pro
  $f(x) = e^(-1/x^2)$, $f(0) = 0$, jsou všechny derivace v $0$ nulové.
]

#karticka(id: "taylorovy-rady-elementarnich-funkci", druh: "veta")[
  Taylorovy řady elementárních funkcí (Věta 6.21)
][
  $ exp x &= sum_(n=0)^oo x^n / (n!), && x in RR, \
    sin x &= sum_(n=0)^oo (-1)^n x^(2n+1) / ((2n+1)!), && x in RR, \
    cos x &= sum_(n=0)^oo (-1)^n x^(2n) / ((2n)!), && x in RR, \
    log(1 + x) &= sum_(n=0)^oo (-1)^n x^(n+1) / (n+1), && x in (-1, 1], \
    arctg x &= sum_(n=0)^oo (-1)^n x^(2n+1) / (2n+1), && x in [-1, 1], \
    (1 + x)^alpha &= sum_(n=0)^oo binom(alpha, n) x^n, && alpha in RR, x in (-1, 1). $
]

#karticka(id: "komplexni-posloupnost-rada", druh: "definice")[
  Definice konvergence komplexní posloupnosti a řady
][
  Posloupnost komplexních čísel $\{a_n\}$ konverguje k $z in CC$, jestliže
  $ forall epsilon > 0 space exists n_0 in NN space forall n >= n_0:
    abs(a_n - z) < epsilon. $
  Řada $sum a_n$ komplexních čísel konverguje, je-li limita částečných součtů
  $s_m = a_1 + dots.c + a_m$ komplexní číslo (její součet); jinak diverguje.
  Absolutně konverguje, konverguje-li $sum abs(a_n)$.
]

#karticka(id: "absolutni-konvergence-komplexni", druh: "veta")[
  Absolutní a neabsolutní konvergence komplexní řady (Věta 6.22)
][
  Je-li řada komplexních čísel $sum a_n$ absolutně konvergentní, pak je
  konvergentní.
]

#karticka(id: "komplexni-exponenciala", druh: "definice")[
  Definice komplexní exponenciální funkce
][
  $ exp z = sum_(n=0)^oo z^n / (n!), quad z in CC. $
]

// ===== 7. Integrál =====

#karticka(id: "primitivni-funkce", druh: "definice")[
  Definice primitivní funkce
][
  Nechť $I$ je neprázdný otevřený interval a $f: I -> RR$. Funkce $F: I -> RR$ je
  primitivní funkce k $f$ na $I$, jestliže pro každé $x in I$ existuje $F'(x)$
  a platí $F'(x) = f(x)$.
]

#karticka(id: "vlastnosti-primitivni-funkce", druh: "tvrzeni")[
  Základní vlastnosti primitivní funkce
][
  - Primitivní funkce je spojitá (má v každém bodě vlastní derivaci).
  - Existují funkce bez primitivní funkce (např. $sign$ na $RR$).
  - Je-li $F$ primitivní k $f$ na $I$ a $c in RR$, je i $F + c$ primitivní
    k $f$ na $I$.
]

#karticka(id: "jednoznacnost-primitivni-funkce", druh: "veta")[
  Jednoznačnost primitivní funkce až na konstantu (Věta 7.1)
][
  Nechť $I$ je otevřený interval a $F$, $G$ jsou primitivní funkce k $f$ na $I$.
  Potom existuje $c in RR$ takové, že $F(x) = G(x) + c$ pro každé $x in I$.
]

#karticka(id: "znaceni-neurcity-integral", druh: "definice")[
  Význam zápisu $integral f(x) dif x ceq F(x)$
][
  $integral f(x) dif x$ je množina všech primitivních funkcí k $f$. Zápis
  $ integral f(x) dif x ceq F(x), quad x in I, $
  znamená, že pro každou primitivní funkci $G$ k $f$ na $I$ existuje $c in RR$
  s $G = F + c$ na $I$ (rovnost až na konstantu).
]

#karticka(id: "tabulka-primitivnich-funkci", druh: "tvrzeni")[
  Primitivní funkce elementárních funkcí
][
  $integral x^n dif x ceq x^(n+1) / (n+1)$ ($n in ZZ$, $n != -1$),
  $integral x^alpha dif x ceq x^(alpha+1) / (alpha+1)$ ($x > 0$),
  $integral 1/x dif x ceq log abs(x)$ ($x != 0$),
  $integral e^x dif x ceq e^x$,
  $integral sin x dif x ceq -cos x$, $integral cos x dif x ceq sin x$,
  $integral 1 / (cos^2 x) dif x ceq tg x$,
  $integral -1 / (sin^2 x) dif x ceq cotg x$,
  $integral 1 / (1 + x^2) dif x ceq arctg x$,
  $integral 1 / sqrt(1 - x^2) dif x ceq arcsin x$,
  $integral -1 / sqrt(1 - x^2) dif x ceq arccos x$ (vždy na vhodných
  intervalech).
]

#karticka(id: "spojitost-existence-primitivni", druh: "veta")[
  Spojitost a existence primitivní funkce (Věta 7.2)
][
  Nechť $I$ je otevřený interval a $f: I -> RR$ je spojitá. Potom $f$ má na $I$
  primitivní funkci.

  (Opak neplatí: $f(x) = 2x sin(1/x) - cos(1/x)$, $f(0) = 0$, má primitivní
  funkci $x^2 sin(1/x)$, ale není spojitá v $0$.)
]

#karticka(id: "linearita-primitivni-funkce", druh: "veta")[
  Linearita primitivní funkce (Věta 7.3)
][
  Má-li $f$ na otevřeném intervalu $I$ primitivní funkci $F$, $g$ primitivní
  funkci $G$ a $alpha, beta in RR$, pak $alpha F + beta G$ je primitivní funkcí
  k $alpha f + beta g$ na $I$.
]

#karticka(id: "per-partes", druh: "veta")[
  Integrace per partes (Věta 7.4)
][
  Nechť $I$ je otevřený interval, $f: I -> RR$ je spojitá, $F$ je primitivní
  funkce k $f$ na $I$ a $G$ je primitivní funkce ke $g$ na $I$. Pak
  $ integral g(x) F(x) dif x = G(x) F(x) - integral G(x) f(x) dif x,
    quad x in I. $
]

#karticka(id: "darbouxova-veta", druh: "veta")[
  Darbouxova věta (Věta 7.5)
][
  Má-li $f$ na otevřeném intervalu $I$ primitivní funkci, pak má $f$ na $I$
  Darbouxovu vlastnost, tj. $f(J)$ je interval, kdykoli $J subset I$ je interval.

  Tedy na otevřeném intervalu: $f$ spojitá $=>$ $f$ má primitivní funkci
  $=>$ $f$ má Darbouxovu vlastnost. (Např. $sign$ nemá na $(-1, 1)$
  primitivní funkci.)
]

#karticka(id: "prvni-veta-o-substituci", druh: "veta")[
  První věta o substituci (Věta 7.6)
][
  Nechť $a, b, alpha, beta in RR^*$, $a < b$, $alpha < beta$, $F$ je primitivní
  funkce k $f$ na $(a, b)$, $phi: (alpha, beta) -> (a, b)$ a pro každé
  $t in (alpha, beta)$ existuje vlastní $phi'(t)$. Potom
  $ integral f(phi(t)) phi'(t) dif t ceq F(phi(t)), quad t in (alpha, beta). $
]

#karticka(id: "druha-veta-o-substituci", druh: "veta")[
  Druhá věta o substituci (Věta 7.7)
][
  Nechť $a, b, alpha, beta in RR^*$, $a < b$, $alpha < beta$,
  $phi: (alpha, beta) -> (a, b)$ má v každém bodě vlastní nenulovou derivaci
  a $phi((alpha, beta)) = (a, b)$. Nechť $f$ je definovaná na $(a, b)$ a
  $ integral f(phi(t)) phi'(t) dif t ceq G(t), quad t in (alpha, beta). $
  Pak $integral f(x) dif x ceq G(phi^(-1)(x))$, $x in (a, b)$.
]

#karticka(id: "druha-veta-o-substituci-alternativni", druh: "veta")[
  Druhá věta o substituci, alternativní verze (Věta 7.8)
][
  Nechť $f: (a, b) -> RR$ je spojitá a $phi: (a, b) -> RR$ má v každém bodě
  vlastní nenulovou derivaci. Pak $phi((a, b))$ je interval $(alpha, beta)$.
  Je-li $G$ primitivní funkce ke $g(t) = f(phi^(-1)(t)) (phi^(-1))'(t)$ na
  $(alpha, beta)$, je $G compose phi$ primitivní funkce k $f$ na $(a, b)$.
]

#karticka(id: "racionalni-funkce", druh: "definice")[
  Definice racionální funkce
][
  Racionální funkce je podíl dvou polynomů $R(x) = P(x) / Q(x)$, kde $Q$ není
  identicky nulový. Je definovaná na každé podmnožině $RR$, která neobsahuje
  žádný kořen $Q$.
]

#karticka(id: "deleni-polynomu", druh: "lemma")[
  Lemma o dělení polynomů
][
  Nechť $P$ a $Q$ jsou polynomy (obecně komplexní), $Q$ nenulový. Pak existují
  jednoznačně určené polynomy $R$ a $Z$ takové, že $st Z < st Q$ a
  $P(x) = R(x) Q(x) + Z(x)$ pro všechna $x in CC$. Mají-li $P$, $Q$ reálné
  koeficienty, mají je i $R$, $Z$.

  Důsledek: je-li $lambda in CC$ kořen $P$, existuje polynom $R$ s
  $P(x) = (x - lambda) R(x)$.
]

#karticka(id: "rozklad-na-korenove-cinitele", druh: "veta")[
  Rozklad na kořenové činitele (Věta 7.9)
][
  Nechť $P(x) = a_n x^n + dots.c + a_1 x + a_0$ je polynom stupně $n in NN$. Pak
  existují $x_1, ..., x_n in CC$ taková, že
  $ P(x) = a_n (x - x_1) dots.c (x - x_n), quad x in CC. $
  Rozklad je jednoznačný až na pořadí; polynom stupně $n$ má nejvýše $n$
  různých kořenů.
]

#karticka(id: "nasobnost-korene", druh: "definice")[
  Definice násobnosti kořene
][
  Nechť $P$ je nenulový polynom, $lambda in CC$ a $k in NN$. Číslo $lambda$ je
  kořen násobnosti $k$ polynomu $P$, jestliže existuje polynom $R$ s
  $R(lambda) != 0$ a $P(x) = (x - lambda)^k R(x)$ pro všechna $x in CC$.
  Násobnost je určena jednoznačně.
]

#karticka(id: "rozklad-realneho-polynomu", druh: "veta")[
  Rozklad polynomu s reálnými koeficienty (Věta 7.10)
][
  Je-li $P$ polynom stupně $n$ s reálnými koeficienty, existují reálná čísla
  $x_1, ..., x_k$, $alpha_1, ..., alpha_l$, $beta_1, ..., beta_l$ a přirozená
  čísla $p_1, ..., p_k$, $q_1, ..., q_l$ taková, že
  $ P(x) = a_n (x - x_1)^(p_1) dots.c (x - x_k)^(p_k)
    (x^2 + alpha_1 x + beta_1)^(q_1) dots.c (x^2 + alpha_l x + beta_l)^(q_l), $
  žádné dva z činitelů nemají společný kořen a kvadratické činitele nemají
  reálný kořen.
]

#karticka(id: "parcialni-zlomky", druh: "veta")[
  Rozklad na parciální zlomky (Věta 7.11)
][
  Nechť $P$, $Q$ jsou reálné polynomy, $st P < st Q$, a $Q$ má rozklad
  z Věty 7.10. Pak existují jednoznačně určená reálná čísla $A_(i j)$,
  $B_(j)^(i)$, $C_(j)^(i)$ taková, že na $RR without {x_1, ..., x_k}$
  $ P(x) / Q(x) = sum_(i=1)^k sum_(j=1)^(p_i) A_(i j) / (x - x_i)^j
    + sum_(i=1)^l sum_(j=1)^(q_i)
      (B_j^i x + C_j^i) / (x^2 + alpha_i x + beta_i)^j. $
]

#karticka(id: "racionalni-funkce-dvou-promennych", druh: "definice")[
  Definice racionální funkce dvou proměnných a její sudosti a lichosti
][
  Polynom dvou proměnných je funkce $[x, y] |-> sum_(i,j=0)^n a_(i j) x^i y^j$,
  kde $n in NN union {0}$ a $a_(i j) in RR$. Racionální funkce dvou proměnných
  je podíl polynomů dvou proměnných, kde jmenovatel není identicky nulový.

  Racionální funkce $R$ je sudá v první souřadnici, jestliže pro každé
  $(x, y) in D(R)$ je $(-x, y) in D(R)$ a $R(-x, y) = R(x, y)$; analogicky
  lichost v první a sudost a lichost ve druhé souřadnici. $R$ je sudá, jestliže
  pro každé $(x, y) in D(R)$ je $(-x, -y) in D(R)$ a $R(-x, -y) = R(x, y)$;
  analogicky lichost.
]

#karticka(id: "substituce-sin-cos", druh: "tvrzeni")[
  Substituce pro integrály $integral R(sin t, cos t) dif t$
][
  Nechť $R$ je racionální funkce dvou proměnných.
  - Je-li $R$ lichá ve druhé souřadnici, lze užít $x = sin t$.
  - Je-li $R$ lichá v první souřadnici, lze užít $x = cos t$.
  - Je-li $R$ sudá ($R(-x, -y) = R(x, y)$), lze užít $x = tg t$.
  - Vždy lze užít $x = tg(t/2)$.
]

#karticka(id: "veta-o-lepeni", druh: "veta")[
  Věta o lepení (Věta 7.12)
][
  Nechť $f$, $F$ jsou spojité funkce na otevřeném intervalu $I$, $c in I$ a
  $F'(x) = f(x)$ pro $x in I without {c}$. Pak $F' = f$ na $I$.
]

#karticka(id: "integraly-odmocnina-linearni-lomene", druh: "veta")[
  Integrály tvaru $integral R(t, root(q, (a t + b) / (c t + d))) dif t$ (Věta 7.13)
][
  Nechť $q in NN$, $a, b, c, d in RR$, $a d != b c$, $R$ je racionální funkce dvou
  proměnných a $I$ je otevřený interval obsažený v definičním oboru integrandu.
  Pro $phi(t) = ((a t + b) / (c t + d))^(1/q)$ je $phi$ monotónní, $J = phi(I)$ je
  otevřený interval a $x |-> R(phi^(-1)(x), x) (phi^(-1))'(x)$ je racionální
  spojitá funkce na $J$. Je-li $F$ její primitivní funkce na $J$, je
  $F compose phi$ primitivní funkce k $R(t, phi(t))$ na $I$.
]

#karticka(id: "deleni-intervalu", druh: "definice")[
  Definice dělení intervalu, jeho normy a zjemnění
][
  Dělení intervalu $[a, b]$ je konečná posloupnost $D = \{x_i\}_(i=0)^n$ s
  $a = x_0 < x_1 < dots.c < x_n = b$. Norma dělení je
  $nu(D) = max{x_i - x_(i-1); i in {1, ..., n}}$. Dělení $D'$ je jemnější než
  $D$, obsahuje-li všechny dělicí body $D$.
]

#karticka(id: "riemannovy-soucty", druh: "definice")[
  Definice horního a dolního Riemannova součtu a integrálu
][
  Nechť $f$ je omezená na $[a, b]$ a $D = \{x_i\}_(i=0)^n$ je dělení $[a, b]$.
  $ usum(f, D) = sum_(i=1)^n sup_([x_(i-1), x_i]) f dot (x_i - x_(i-1)), quad
    lsum(f, D) = sum_(i=1)^n inf_([x_(i-1), x_i]) f dot (x_i - x_(i-1)). $
  Horní integrál $integral_a^(overline(b)) f = inf{usum(f, D); D}$,
  dolní integrál $integral_(underline(a))^b f = sup{lsum(f, D); D}$.
]

#karticka(id: "riemannuv-integral", druh: "definice")[
  Definice Riemannova integrálu
][
  Nechť $f$ je omezená na $[a, b]$. Funkce $f$ má na $[a, b]$ Riemannův
  integrál, jestliže $integral_(underline(a))^b f(x) dif x
  = integral_a^(overline(b)) f(x) dif x$; tato společná hodnota je
  $integral_a^b f(x) dif x$. Množinu takových funkcí značíme $cal(R)(a, b)$.

  Pro $a > b$ je $integral_a^b f = -integral_b^a f$, pro $a = b$ je
  $integral_a^b f = 0$.
]

#karticka(id: "vlastnosti-deleni", druh: "veta")[
  Vlastnosti dělení (Věta 7.14)
][
  Nechť $f$ je omezená na $[a, b]$.
  + Zjemňuje-li $D'$ dělení $D$, pak
    $lsum(f, D) <= lsum(f, D') <= usum(f, D') <= usum(f, D)$.
  + Pro libovolná dělení $D_1$, $D_2$ platí $lsum(f, D_1) <= usum(f, D_2)$.
  + $integral_(underline(a))^b f(x) dif x <= integral_a^(overline(b)) f(x) dif x$.

  Důsledek: pro $m = inf_([a, b]) f$, $M = sup_([a, b]) f$ je
  $m(b - a) <= lsum(f, D_1) <= integral_(underline(a))^b f
  <= integral_a^(overline(b)) f <= usum(f, D_2) <= M(b - a)$.
]

#karticka(id: "aproximace-deleni-male-normy", druh: "veta")[
  Aproximace Riemannova integrálu součty přes dělení s malou normou (Věta 7.15)
][
  Nechť $f$ je omezená na $[a, b]$. Pro každé $epsilon > 0$ existuje $delta > 0$
  takové, že pro každé dělení $D$ s $nu(D) < delta$ platí
  $ integral_a^(overline(b)) f <= usum(f, D) < integral_a^(overline(b)) f + epsilon
    quad "a" quad
    integral_(underline(a))^b f >= lsum(f, D) > integral_(underline(a))^b f - epsilon. $
  Důsledek: je-li $lim nu(D_n) = 0$, pak
  $integral_a^(overline(b)) f = lim usum(f, D_n)$ a
  $integral_(underline(a))^b f = lim lsum(f, D_n)$.
]

#karticka(id: "aproximace-riemannova-integralu", druh: "veta")[
  Aproximace Riemannova integrálu (Věta 7.16)
][
  Nechť $f$ je omezená na $[a, b]$ a posloupnost dělení $\{D_n\}$ splňuje
  $lim usum(f, D_n) = lim lsum(f, D_n)$. Potom $f in cal(R)(a, b)$ a
  $ integral_a^b f(x) dif x = lim usum(f, D_n) = lim lsum(f, D_n). $
]

#karticka(id: "kriterium-riemannova-integralu", druh: "veta")[
  Kritérium existence Riemannova integrálu (Věta 7.17)
][
  Nechť $f$ je omezená na $[a, b]$. Pak $f in cal(R)(a, b)$ právě tehdy, když
  pro každé $epsilon > 0$ existuje dělení $D$ intervalu $[a, b]$ takové, že
  $usum(f, D) - lsum(f, D) < epsilon$.
]

#karticka(id: "stejnomerna-spojitost-funkce", druh: "definice")[
  Definice stejnoměrné spojitosti funkce na intervalu
][
  Funkce $f$ je stejnoměrně spojitá na intervalu $I$, jestliže
  $ forall epsilon > 0 space exists delta > 0 space forall x, y in I:
    abs(x - y) < delta => abs(f(x) - f(y)) < epsilon. $
  Stejnoměrně spojitá funkce na $I$ je na $I$ spojitá.
]

#karticka(id: "spojitost-stejnomerna-spojitost-interval", druh: "veta")[
  Spojitost a stejnoměrná spojitost na $[a, b]$ (Věta 7.18)
][
  Je-li $f$ spojitá na $[a, b]$, je na $[a, b]$ stejnoměrně spojitá.
]

#karticka(id: "spojitost-riemannovska-integrovatelnost", druh: "veta")[
  Spojitost a riemannovská integrovatelnost (Věta 7.19)
][
  Je-li $f$ spojitá na $[a, b]$, pak $f in cal(R)(a, b)$.
]

#karticka(id: "monotonie-riemannovska-integrovatelnost", druh: "veta")[
  Monotonie a riemannovská integrovatelnost (Věta 7.20)
][
  Je-li $f$ monotónní na $[a, b]$, pak $f in cal(R)(a, b)$.
]

#karticka(id: "linearita-riemannova-integralu", druh: "veta")[
  Linearita Riemannova integrálu (Věta 7.21)
][
  Nechť $f, g in cal(R)(a, b)$ a $alpha in RR$. Pak $f + g, alpha f in cal(R)(a, b)$ a
  $ integral_a^b (f + g) = integral_a^b f + integral_a^b g, quad
    integral_a^b alpha f = alpha integral_a^b f. $
]

#karticka(id: "riemannuv-integral-usporadani", druh: "veta")[
  Riemannův integrál a uspořádání (Věta 7.22)
][
  Nechť $f, g in cal(R)(a, b)$ a $f(x) <= g(x)$ pro každé $x in [a, b]$. Pak
  $integral_a^b f(x) dif x <= integral_a^b g(x) dif x$.
]

#karticka(id: "aditivita-riemannova-integralu", druh: "veta")[
  Aditivita Riemannova integrálu (Věta 7.23)
][
  Nechť $a < c < b$ a $f$ je definovaná na $[a, b]$. Pak $f in cal(R)(a, b)$,
  právě když $f in cal(R)(a, c)$ a $f in cal(R)(c, b)$, a v tom případě
  $ integral_a^b f = integral_a^c f + integral_c^b f. $
  Pro libovolná $a, b, c in RR$ je
  $integral_a^b f + integral_b^c f + integral_c^a f = 0$, existují-li alespoň
  dva z integrálů.
]

#karticka(id: "riemannuv-integral-absolutni-hodnota", druh: "veta")[
  Riemannův integrál a absolutní hodnota (Věta 7.24)
][
  Je-li $f in cal(R)(a, b)$, pak $abs(f) in cal(R)(a, b)$ a
  $ abs(integral_a^b f(x) dif x) <= integral_a^b abs(f(x)) dif x. $
  Opačná implikace neplatí: $f = 2D - 1$ ($D$ Dirichletova funkce) splňuje
  $abs(f) in cal(R)(a, b)$, $f in.not cal(R)(a, b)$.
]

#karticka(id: "derivace-funkce-horni-meze", druh: "veta")[
  Derivace funkce horní meze (Věta 7.25)
][
  Nechť $J$ je neprázdný interval, $f: J -> RR$ a $f in cal(R)(a, b)$ pro každá
  $a, b in J$. Pro $c in J$ položme $F(x) = integral_c^x f(t) dif t$, $x in J$.
  + $F$ je spojitá na $J$.
  + Je-li $x_0 in Int J$ a $f$ spojitá v $x_0$, pak $F'(x_0) = f(x_0)$.
]

#karticka(id: "riemannuv-integral-spojite-funkce", druh: "veta")[
  Riemannův integrál spojité funkce (Věta 7.26)
][
  Nechť $f: [a, b] -> RR$ je spojitá a $F$ je primitivní funkce k $f$ na
  $(a, b)$. Potom existují vlastní $F(a+)$ a $F(b-)$ a
  $ integral_a^b f(x) dif x = F(b-) - F(a+). $
]

#karticka(id: "riemannuv-integral-zmena-v-konecne-mnoha-bodech", druh: "veta")[
  Riemannův integrál funkcí lišících se v konečně mnoha bodech (Věta 7.27)
][
  Nechť $f in cal(R)(a, b)$ a $g$ se na $[a, b]$ liší od $f$ jen v konečně
  mnoha bodech. Potom $g in cal(R)(a, b)$ a $integral_a^b g = integral_a^b f$.
]

#karticka(id: "charakterizace-riemannovy-integrovatelnosti", druh: "veta")[
  Charakterizace riemannovské integrovatelnosti (Věta 7.28)
][
  Funkce $f$ definovaná na $[a, b]$ je riemannovsky integrovatelná právě tehdy,
  když existuje $I in RR$ takové, že pro každé $epsilon > 0$ existuje
  $delta > 0$: je-li $D = \{x_i\}_(i=0)^n$ dělení s $nu(D) < delta$ a
  $t_i in [x_(i-1), x_i]$, pak
  $ abs(sum_(i=1)^n f(t_i) (x_i - x_(i-1)) - I) < epsilon. $
  Pak $I = integral_a^b f$. (Původní Riemannova definice.)
]

#karticka(id: "newtonuv-integral", druh: "definice")[
  Definice Newtonova integrálu
][
  Nechť $a, b in RR^*$, $a < b$ a $f$ je definovaná na $(a, b)$. Funkce $f$ má na
  $(a, b)$ Newtonův integrál, jestliže
  - $f$ má na $(a, b)$ primitivní funkci $F$,
  - existují limity $F(a+)$ a $F(b-)$ (i nevlastní),
  - rozdíl $F(b-) - F(a+)$ je definován v $RR^*$.

  Pak $(N) integral_a^b f(x) dif x = F(b-) - F(a+) = [F]_a^b$. Je-li hodnota
  reálná, integrál konverguje, jinak diverguje. $cal(N)(a, b)$ je množina funkcí
  s konvergentním Newtonovým integrálem.
]

#karticka(id: "newtonuv-riemannuv-priklady", druh: "tvrzeni")[
  Newtonův a Riemannův integrál: příklady a spojité funkce
][
  - Hodnota Newtonova integrálu nezávisí na volbě primitivní funkce.
  - Je-li $f$ spojitá na $[a, b]$, pak $f in cal(N)(a, b)$.
  - $1 / sqrt(x)$ má konvergentní Newtonův integrál na $(0, 1)$, ale není
    riemannovsky integrovatelná (není omezená).
  - $sign in cal(R)(-1, 1)$, ale $sign$ nemá na $(-1, 1)$ Newtonův integrál
    (nemá primitivní funkci).
]

#karticka(id: "linearita-newtonova-integralu", druh: "veta")[
  Linearita Newtonova integrálu (Věta 7.29)
][
  Nechť $a, b in RR^*$, $a < b$, $f, g in cal(N)(a, b)$ a $alpha in RR$. Pak
  $f + g, alpha f in cal(N)(a, b)$ a
  $ integral_a^b (f + g) = integral_a^b f + integral_a^b g, quad
    integral_a^b alpha f = alpha integral_a^b f. $
]

#karticka(id: "newtonuv-integral-usporadani", druh: "veta")[
  Newtonův integrál a uspořádání (Věta 7.30)
][
  Nechť $a, b in RR^*$, $a < b$, $f, g in cal(N)(a, b)$ a $f(x) <= g(x)$ pro
  každé $x in (a, b)$. Pak $integral_a^b f <= integral_a^b g$.
]

#karticka(id: "aditivita-newtonova-integralu", druh: "veta")[
  Aditivita Newtonova integrálu (Věta 7.31)
][
  Nechť $a, b, c in RR^*$, $a < c < b$.
  + Je-li $f in cal(N)(a, b)$, pak $f in cal(N)(a, c) inter cal(N)(c, b)$ a
    $integral_a^b f = integral_a^c f + integral_c^b f$.
  + Je-li $f in cal(N)(a, c) inter cal(N)(c, b)$ a $f$ je spojitá v $c$, pak
    $f in cal(N)(a, b)$ a platí tatáž rovnost.
]

#karticka(id: "newtonuv-integral-absolutni-hodnota", druh: "veta")[
  Newtonův integrál a absolutní hodnota (Věta 7.32)
][
  Nechť $a, b in RR^*$, $a < b$, $f in cal(N)(a, b)$ a $f$ je spojitá na
  $(a, b)$. Pak $integral_a^b abs(f(x)) dif x$ existuje a
  $ abs(integral_a^b f(x) dif x) <= integral_a^b abs(f(x)) dif x. $
]

#karticka(id: "per-partes-newton", druh: "veta")[
  Per partes pro Newtonův integrál (Věta 7.33)
][
  Nechť $a, b in RR^*$, $a < b$, $F$ je primitivní funkce k $f$ a $G$ primitivní
  funkce ke $g$ na $(a, b)$. Potom
  $ integral_a^b F(x) g(x) dif x = [F G]_a^b - integral_a^b f(x) G(x) dif x, $
  jestliže má pravá strana smysl.
]

#karticka(id: "substituce-newton", druh: "veta")[
  Substituce pro Newtonův integrál (Věta 7.34)
][
  Nechť $a, b, alpha, beta in RR^*$, $a < b$, $alpha < beta$, $f$ je definovaná
  na $(a, b)$ a $phi$ na $(alpha, beta)$ má vlastní nenulovou derivaci a
  $phi((alpha, beta)) = (a, b)$. Potom
  $ integral_a^b f(x) dif x = integral_alpha^beta f(phi(t)) phi'(t) dif t, $
  má-li alespoň jedna strana smysl.
]

#karticka(id: "bolzano-cauchy-funkce", druh: "veta")[
  Bolzanova–Cauchyova podmínka pro funkce (Věta 7.35)
][
  Nechť $a in RR^*$, $delta_0 > 0$ a $F$ je definována alespoň na
  $P(a, delta_0)$. Vlastní $lim_(x -> a) F(x)$ existuje právě tehdy, když
  $ forall epsilon > 0 space exists delta > 0 space forall x, y in P(a, delta):
    abs(F(x) - F(y)) < epsilon. $
  (Obdobně pro jednostranné limity.)
]

#karticka(id: "newton-omezena-spojita", druh: "veta")[
  Konvergence Newtonova integrálu omezené spojité funkce na omezeném intervalu (Věta 7.36)
][
  Nechť $a, b in RR$, $a < b$, a $f$ je omezená spojitá funkce na $(a, b)$.
  Potom $f in cal(N)(a, b)$.

  (Pro neomezený interval neplatí, např. $f = 1$ na $(0, oo)$.)
]

#karticka(id: "vztah-riemann-newton", druh: "veta")[
  Vztah Riemannova a Newtonova integrálu (Věta 7.37)
][
  Nechť $f$ je omezená na $[a, b]$. Je-li $f in cal(R)(a, b) inter cal(N)(a, b)$,
  pak $(R) integral_a^b f = (N) integral_a^b f$.

  Důsledek: je-li $f$ spojitá na $[a, b]$, pak
  $f in cal(R)(a, b) inter cal(N)(a, b)$ a oba integrály se rovnají.
]

#karticka(id: "srovnavaci-kriterium-newton", druh: "veta")[
  Srovnávací kritérium pro Newtonův integrál (Věta 7.38)
][
  Nechť $a in RR$, $b in RR^*$, $a < b$, $f, g: [a, b) -> RR$ splňují
  $0 <= f(x) <= g(x)$ pro $x in [a, b)$, $f$ je spojitá na $[a, b)$ a
  $g in cal(N)(a, b)$. Potom $f in cal(N)(a, b)$.
  (Obdobně pro intervaly $(a, b]$.)
]

#karticka(id: "limitni-srovnavaci-kriterium-newton", druh: "veta")[
  Limitní srovnávací kritérium pro Newtonův integrál (Věta 7.39)
][
  Nechť $a in RR$, $b in RR^*$, $a < b$ a $f$, $g$ jsou spojité nezáporné
  funkce na $[a, b)$. Je-li $lim_(x -> b-) f(x) / g(x) in (0, oo)$, pak
  $f in cal(N)(a, b)$ právě tehdy, když $g in cal(N)(a, b)$.
]

#karticka(id: "lemma-odhady-integralu-soucinu", druh: "lemma")[
  Lemma o odhadech integrálu součinu dvou funkcí
][
  Nechť $f$ je spojitá na $[a, b]$ a $g: [a, b] -> RR$ je nerostoucí, nezáporná
  a spojitá. Potom
  $ g(a) inf_(x in [a, b]) integral_a^x f <= integral_a^b f g
    <= g(a) sup_(x in [a, b]) integral_a^x f. $
  Důsledek: existuje $c in [a, b]$ s $integral_a^b f g = g(a) integral_a^c f$;
  je-li $g$ neklesající (nezáporná, spojitá), existuje $c$ s
  $integral_a^b f g = g(b) integral_c^b f$.
]

#karticka(id: "prvni-veta-o-stredni-hodnote", druh: "veta")[
  První věta o střední hodnotě integrálního počtu (Věta 7.40)
][
  Nechť $f$ je spojitá na $[a, b]$, $g$ je nezáporná na $[a, b]$,
  $g in cal(N)(a, b)$ a $f g in cal(N)(a, b)$. Potom existuje $c in [a, b]$ takové,
  že
  $ integral_a^b f(x) g(x) dif x = f(c) integral_a^b g(x) dif x. $
]

#karticka(id: "druha-veta-o-stredni-hodnote", druh: "veta")[
  Druhá věta o střední hodnotě integrálního počtu (Věta 7.41)
][
  Nechť $f$ je spojitá na $[a, b]$ a $g$ je monotónní a spojitá na $[a, b]$.
  Potom existuje $c in [a, b]$ takové, že
  $ integral_a^b f(x) g(x) dif x = g(a) integral_a^c f(x) dif x
    + g(b) integral_c^b f(x) dif x. $
]

#karticka(id: "abel-dirichlet-newton", druh: "veta")[
  Abelovo–Dirichletovo kritérium konvergence Newtonova integrálu (Věta 7.42)
][
  Nechť $a in RR$, $b in RR^*$, $a < b$, $f: [a, b) -> RR$ je spojitá, $F$ je její
  primitivní funkce na $(a, b)$ a $g: [a, b) -> RR$ je monotónní a spojitá.
  + (Abel) Je-li $f in cal(N)(a, b)$ a $g$ omezená, je $f g in cal(N)(a, b)$.
  + (Dirichlet) Je-li $F$ omezená na $(a, b)$ a $lim_(x -> b-) g(x) = 0$, je
    $f g in cal(N)(a, b)$.
]

#karticka(id: "cauchy-schwarz", druh: "veta")[
  Cauchyova–Schwarzova–Buňakovského nerovnost (Věta 7.43)
][
  Pro $n in NN$ a $a_1, ..., a_n, b_1, ..., b_n in RR$ platí
  $ (sum_(i=1)^n a_i b_i)^2 <= sum_(i=1)^n a_i^2 dot sum_(i=1)^n b_i^2. $
]

#karticka(id: "norma-vektoru", druh: "definice")[
  Definice (eukleidovské) normy vektoru v $RR^n$
][
  $ norm(x) = sqrt(x_1^2 + dots.c + x_n^2), quad x = (x_1, ..., x_n) in RR^n. $
  Platí $norm(x) >= 0$, $norm(x) = 0 <=> x = o$, $norm(lambda x) = abs(lambda) norm(x)$
  a $norm(x + y) <= norm(x) + norm(y)$.
]

#karticka(id: "integral-vektorove-funkce", druh: "definice")[
  Definice integrálu vektorové funkce
][
  Pro $f = (f_1, ..., f_n): (a, b) -> RR^n$ s $f_i in cal(N)(a, b)$ je
  $ (N) integral_a^b f(x) dif x
    = ((N) integral_a^b f_1 (x) dif x, ..., (N) integral_a^b f_n (x) dif x). $
  Obdobně pro Riemannův integrál.
]

#karticka(id: "norma-a-integral", druh: "veta")[
  Norma a integrál (Věta 7.44)
][
  Je-li $f: [a, b] -> RR^n$ spojité, pak
  $ norm(integral_a^b f(x) dif x) <= integral_a^b norm(f(x)) dif x. $
]

#karticka(id: "integralni-kriterium", druh: "veta")[
  Integrální kritérium konvergence řad (Věta 7.45)
][
  Nechť $f$ je nezáporná nerostoucí spojitá funkce na $[n_0, oo)$, $n_0 in NN$,
  a $a_n = f(n)$ pro $n >= n_0$. Pak $sum_(n=1)^oo a_n$ konverguje právě
  tehdy, když konverguje $integral_(n_0)^oo f(x) dif x$.
]

#karticka(id: "integralni-tvar-zbytku", druh: "veta")[
  Zbytek Taylorova polynomu v integrálním tvaru (Věta 7.46)
][
  Nechť $a < x$ a $f$ má v každém bodě $[a, x]$ vlastní derivaci řádu $n + 1$.
  Pak
  $ f(x) - T_n^(f,a)(x) = integral_a^x 1/(n!) f^((n+1))(t) (x - t)^n dif t. $
]

#karticka(id: "krivka", druh: "definice")[
  Definice křivky a její délky
][
  Křivka je zobrazení $phi = (phi_1, ..., phi_n): [a, b] -> RR^n$ třídy $C^1$
  (všechna $phi'_i$ spojitá na $[a, b]$, v krajních bodech jednostranně).
  Geometrický obraz je $chevron.l phi chevron.r = phi([a, b])$. Délka křivky je
  $ L(phi) = sup{L(phi, D); D "dělení" [a, b]}, quad
    L(phi, D) = sum_(i=1)^n norm(phi(x_(i-1)) - phi(x_i)). $
]

#karticka(id: "delka-krivky", druh: "veta")[
  Délka křivky (Věta 7.47)
][
  Pro křivku $phi = (phi_1, ..., phi_n): [a, b] -> RR^n$ platí
  $ L(phi) = integral_a^b sqrt((phi'_1 (t))^2 + dots.c + (phi'_n (t))^2) dif t. $
]

// ===== 8. Metrické prostory I =====

#karticka(id: "metricky-prostor", druh: "definice")[
  Definice metriky a metrického prostoru
][
  Nechť $P$ je množina a $rho: P times P -> [0, oo)$ splňuje
  + $forall x, y in P: rho(x, y) = 0 <=> x = y$,
  + $forall x, y in P: rho(x, y) = rho(y, x)$,
  + $forall x, y, z in P: rho(x, z) <= rho(x, y) + rho(y, z)$
    (trojúhelníková nerovnost).

  Pak $rho$ je metrika na $P$ a $(P, rho)$ je metrický prostor.
]

#karticka(id: "metriky-na-rn", druh: "definice")[
  Metriky $rho_1$, $rho_2$, $rho_oo$ na $RR^n$
][
  Pro $x, y in RR^n$:
  $ rho_1 (x, y) = sum_(i=1)^n abs(x_i - y_i), quad
    rho_2 (x, y) = sqrt(sum_(i=1)^n (x_i - y_i)^2), quad
    rho_oo (x, y) = max_(i = 1, ..., n) abs(x_i - y_i). $
  $rho_2$ je eukleidovská metrika (na $RR^n$ standardní).
]

#karticka(id: "metriky-na-c-ab", druh: "definice")[
  Supremová, integrální a diskrétní metrika
][
  Na $C([a, b])$ (spojité funkce na $[a, b]$):
  $ rho_sup (f, g) = sup_(x in [a, b]) abs(f(x) - g(x)), quad
    rho_"int" (f, g) = (R) integral_a^b abs(f(x) - g(x)) dif x. $
  Na libovolné množině $P$ je diskrétní metrika $rho_"diskr" (x, y) = 1$ pro
  $x != y$ a $rho_"diskr" (x, x) = 0$.
]

#karticka(id: "lemma-kladny-integral", druh: "lemma")[
  Lemma o kladnosti integrálu spojité funkce
][
  Nechť $h in C([a, b])$ a existuje $x_0 in [a, b]$ s $h(x_0) > 0$. Potom
  $integral_a^b abs(h(x)) dif x > 0$.
]

#karticka(id: "normovany-linearni-prostor", druh: "definice")[
  Definice normy a normovaného lineárního prostoru
][
  Nechť $X$ je vektorový prostor nad $FF in {RR, CC}$. Zobrazení
  $norm(dot): X -> [0, oo)$ je norma, jestliže
  + $forall x in X: norm(x) = 0 <=> x = 0$,
  + $forall x in X space forall lambda in FF: norm(lambda x) = abs(lambda) norm(x)$,
  + $forall x, y in X: norm(x + y) <= norm(x) + norm(y)$.

  $(X, norm(dot))$ je normovaný lineární prostor.
]

#karticka(id: "metrika-a-norma", druh: "veta")[
  Metrika a norma (Věta 8.1)
][
  Je-li $(X, norm(dot))$ normovaný lineární prostor, pak
  $rho(x, y) = norm(x - y)$ je metrika na $X$.
]

#karticka(id: "metricky-podprostor", druh: "definice")[
  Definice metrického podprostoru
][
  Nechť $(P, rho)$ je metrický prostor a $M subset P$. Dvojici
  $(M, rho|_(M times M))$ nazýváme metrickým podprostorem; $rho|_(M times M)$ je
  indukovaná (zděděná) metrika.
]

#karticka(id: "otevrena-koule", druh: "definice")[
  Definice otevřené koule
][
  Nechť $(P, rho)$ je metrický prostor, $x in P$ a $r > 0$. Otevřená koule se
  středem $x$ a poloměrem $r$ je $B(x, r) = {y in P; rho(x, y) < r}$.
]

#karticka(id: "vzdalenost-od-mnoziny", druh: "definice")[
  Definice vzdálenosti bodu od množiny
][
  Nechť $(P, rho)$ je metrický prostor, $A subset P$ a $x in P$. Pak
  $dist(x, A) = inf{rho(x, y); y in A}$. Speciálně $dist(x, emptyset) = oo$.
]

#karticka(id: "diametr-omezenost", druh: "definice")[
  Definice diametru a omezené množiny v metrickém prostoru
][
  $diam P = sup{rho(x, y); x, y in P}$ pro $P != emptyset$, $diam emptyset = 0$.
  Diametr $A subset P$ je diametr prostoru $(A, rho)$.
  Prostor (množina) je omezený, je-li jeho diametr konečný.
]

#karticka(id: "omezenost-a-koule", druh: "tvrzeni")[
  Omezenost a koule
][
  Nechť $(P, rho)$ je metrický prostor, $P != emptyset$. Množina $A subset P$ je
  omezená právě tehdy, když existují $x in P$ a $r > 0$ s $A subset B(x, r)$.
  Pro $A subset B$ je $diam A <= diam B$.
]

#karticka(id: "konvergence-metricky-prostor", druh: "definice")[
  Definice konvergence v metrickém prostoru
][
  Posloupnost $\{x_n\}$ prvků $P$ konverguje k $x in P$ v $(P, rho)$, jestliže
  $lim_(n -> oo) rho(x_n, x) = 0$. Prvek $x$ je limita posloupnosti.
  Podposloupnost $\{x_(n_k)\}$ je dána rostoucí posloupností $\{n_k\}$
  přirozených čísel.
]

#karticka(id: "vlastnosti-konvergence-metricky", druh: "veta")[
  Vlastnosti konvergence v metrickém prostoru (Věta 8.2)
][
  Nechť $\{x_n\}$ je posloupnost v $(P, rho)$.
  + Má nejvýše jednu limitu.
  + Je-li $x_n = x$ pro všechna $n >= n_0$, je $x$ její limitou.
  + Je-li $x$ limitou $\{x_n\}$, je $x$ limitou každé podposloupnosti.
]

#karticka(id: "uzavrena-mnozina", druh: "definice")[
  Definice uzavřené množiny
][
  Množina $M subset P$ je uzavřená v $(P, rho)$, jestliže limita každé
  konvergentní posloupnosti prvků $M$ je prvkem $M$.
]

#karticka(id: "vlastnosti-uzavrenych-mnozin", druh: "veta")[
  Vlastnosti uzavřených množin (Věta 8.3)
][
  + $emptyset$ a $P$ jsou uzavřené.
  + Průnik libovolného neprázdného systému uzavřených množin je uzavřený.
  + Sjednocení konečně mnoha uzavřených množin je uzavřené.

  (Pro nekonečné sjednocení neplatí: $union.big_n [1/n, 1] = (0, 1]$.)
]

#karticka(id: "otevrena-mnozina", druh: "definice")[
  Definice vnitřního bodu, vnitřku a otevřené množiny
][
  Bod $x in P$ je vnitřním bodem $M subset P$, existuje-li $r > 0$ s
  $B(x, r) subset M$. Množina vnitřních bodů je vnitřek $Int M$. Množina $M$ je
  otevřená, je-li každý její bod vnitřní.
]

#karticka(id: "vlastnosti-otevrenych-mnozin", druh: "veta")[
  Vlastnosti otevřených množin (Věta 8.4)
][
  + $emptyset$ a $P$ jsou otevřené.
  + Sjednocení libovolného systému otevřených množin je otevřené.
  + Průnik konečně mnoha otevřených množin je otevřený.

  (Pro nekonečný průnik neplatí: $inter.big_n (0, 1 + 1/n) = (0, 1]$.)
]

#karticka(id: "otevrena-uzavrena-doplnek", druh: "veta")[
  Vztah otevřených a uzavřených množin (Věta 8.5)
][
  Množina $M subset P$ je otevřená právě tehdy, když $P without M$ je uzavřená.
]

#karticka(id: "charakterizace-vnitrku", druh: "veta")[
  Charakterizace vnitřku (Věty 8.6 a 8.7)
][
  $Int M$ je největší (vzhledem k inkluzi) otevřená množina obsažená v $M$ a
  $ Int M = union.big {B(x, r); x in P, r > 0, B(x, r) subset M}. $
]

#karticka(id: "otevrene-podmnoziny-r", druh: "veta")[
  Otevřené podmnožiny $RR$ (Věta 8.8)
][
  Množina $G subset RR$ je otevřená právě tehdy, když je spočetným disjunktním
  sjednocením otevřených intervalů.
]

#karticka(id: "hranice-mnoziny", druh: "definice")[
  Definice hraničního bodu a hranice množiny
][
  Bod $x in P$ je hraničním bodem $M subset P$, jestliže pro každé $r > 0$ je
  $B(x, r) inter M != emptyset$ a $B(x, r) inter (P without M) != emptyset$.
  Hranice $H(M)$ je množina hraničních bodů; $H(M) = H(P without M)$.
]

#karticka(id: "uzaver-mnoziny", druh: "definice")[
  Definice uzávěru množiny
][
  Uzávěr množiny $M subset P$ je $overline(M) = M union H(M)$. Platí
  $M subset overline(M)$.
]

#karticka(id: "charakterizace-uzavrene-mnoziny", druh: "veta")[
  Charakterizace uzavřené množiny (Věta 8.9)
][
  Množina $M$ je uzavřená právě tehdy, když $H(M) subset M$, neboli
  $M = overline(M)$.
]

#karticka(id: "vlastnosti-uzaveru", druh: "veta")[
  Vlastnosti uzávěru (Věta 8.10)
][
  Pro $A, B subset P$:
  + $overline(emptyset) = emptyset$, $overline(P) = P$,
  + $A subset B => overline(A) subset overline(B)$,
  + $overline(A) = {x in P; dist(x, A) = 0}$,
  + $overline(A)$ je uzavřená,
  + $overline(A union B) = overline(A) union overline(B)$,
  + $diam A = diam overline(A)$,
  + $overline(A)$ je nejmenší uzavřená množina obsahující $A$.
]

#karticka(id: "hromadny-bod", druh: "definice")[
  Definice hromadného a izolovaného bodu množiny
][
  Bod $a in P$ je hromadným bodem $M subset P$, jestliže pro každé
  $epsilon > 0$ platí $M inter (B(a, epsilon) without {a}) != emptyset$.
  Množina hromadných bodů je derivace $M'$. Bod $a in M without M'$ je
  izolovaný bod $M$.
]

#karticka(id: "spojitost-zobrazeni-metricke", druh: "definice")[
  Definice spojitosti zobrazení mezi metrickými prostory
][
  Nechť $f$ je zobrazení z $(P, rho)$ do $(Q, sigma)$, $a in P$, $M subset P$.
  $f$ je spojité v $a$ vzhledem k $M$, jestliže $a in M$ a
  $ forall epsilon > 0 space exists delta > 0 space forall x in M:
    rho(x, a) < delta => sigma(f(x), f(a)) < epsilon. $
  Spojité v $a$ = vzhledem k $P$; spojité na $M$ = v každém bodě $M$ vzhledem
  k $M$; spojité = spojité na $P$.
]

#karticka(id: "charakterizace-spojitosti-metricke", druh: "veta")[
  Charakterizace spojitosti pomocí otevřených a uzavřených množin (Věta 8.11)
][
  Pro $f: P -> Q$ jsou ekvivalentní:
  + $f$ je spojité na $P$,
  + vzor $f^(-1)(G)$ každé otevřené $G subset Q$ je otevřený v $P$,
  + vzor $f^(-1)(F)$ každé uzavřené $F subset Q$ je uzavřený v $P$.
]

#karticka(id: "limita-zobrazeni-metricke", druh: "definice")[
  Definice limity zobrazení mezi metrickými prostory
][
  Nechť $f$ je zobrazení z $(P, rho)$ do $(Q, sigma)$, $A subset P$, $a in A'$ a
  $b in Q$. $f$ má v $a$ limitu $b$ vzhledem k $A$, jestliže
  $ forall epsilon > 0 space exists delta > 0 space forall x in A:
    0 < rho(x, a) < delta => sigma(f(x), b) < epsilon. $
  Značíme $lim_(x -> a, x in A) f(x) = b$.
]

#karticka(id: "limita-slozeneho-zobrazeni-metricke", druh: "veta")[
  Limita složeného zobrazení v metrických prostorech (Věta 8.12)
][
  Nechť $f$ je zobrazení z $X$ do $Y$, $g$ z $Y$ do $Z$, $A subset X$, $a in A'$,
  $B subset Y$, $b in B'$, $c in Z$ a
  - existuje $lambda > 0$ s $f(A inter (B(a, lambda) without {a})) subset B$,
  - $lim_(x -> a, x in A) f(x) = b$ a $lim_(y -> b, y in B) g(y) = c$.

  Platí-li (P) existuje $eta > 0$ s $f(x) != b$ pro $x in B(a, eta) inter A$,
  $x != a$, nebo
  (S) $g$ je spojité v $b$ vzhledem k $B$, pak
  $lim_(x -> a, x in A) (g compose f)(x) = c$.
]

#karticka(id: "lipschitzovske-zobrazeni", druh: "definice")[
  Definice lipschitzovského a stejnoměrně spojitého zobrazení
][
  Zobrazení $f: (P, rho) -> (Q, sigma)$ je
  - lipschitzovské, existuje-li $K > 0$ s
    $sigma(f(x), f(y)) <= K rho(x, y)$ pro všechna $x, y in P$,
  - stejnoměrně spojité, jestliže
    $forall epsilon > 0 space exists delta > 0 space forall x, y in P,
    rho(x, y) <= delta: sigma(f(x), f(y)) < epsilon$.
]

#karticka(id: "lipschitz-stejnomerne-spojite", druh: "veta")[
  Lipschitzovské a stejnoměrně spojité zobrazení (Věta 8.13)
][
  Každé lipschitzovské zobrazení je stejnoměrně spojité.

  (Opak neplatí: $sqrt(x)$ na $[0, 1]$ je stejnoměrně spojitá, ale není
  lipschitzovská.)
]

// ===== 9. Funkce více proměnných I =====

#karticka(id: "skalarni-soucin", druh: "definice")[
  Definice skalárního součinu a ortogonality v $RR^n$
][
  $chevron.l x, y chevron.r = sum_(i=1)^n x_i y_i$. Platí
  $chevron.l x, x chevron.r = norm(x)^2$, linearita v první složce a symetrie.
  Vektory $x$, $y$ jsou ortogonální, je-li $chevron.l x, y chevron.r = 0$.
]

#karticka(id: "lipschitzovskost-linearniho-zobrazeni", druh: "veta")[
  Lipschitzovskost lineárního zobrazení (Věta 9.1)
][
  Každé lineární zobrazení $L: RR^n -> RR^m$ je lipschitzovské.
]

#karticka(id: "parcialni-derivace", druh: "definice")[
  Definice parciální derivace
][
  Nechť $f$ je reálná funkce $n$ proměnných, $a in RR^n$ a $i in {1, ..., n}$.
  Parciální derivace $f$ v bodě $a$ podle $i$-té proměnné je
  $ (partial f) / (partial x_i) (a) = lim_(t -> 0) (f(a + t e_i) - f(a)) / t. $
]

#karticka(id: "totalni-diferencial", druh: "definice")[
  Definice totálního diferenciálu
][
  Nechť $f$ je reálná funkce $n$ proměnných, $a in RR^n$ a $L: RR^n -> RR$ je
  lineární. $L$ je totální diferenciál $f$ v bodě $a$, jestliže
  $ lim_(h -> o) (f(a + h) - f(a) - L(h)) / norm(h) = 0. $
  Značíme ho $f'(a)$.
]

#karticka(id: "totalni-diferencial-parcialni-derivace", druh: "veta")[
  Totální diferenciál a parciální derivace (Věta 9.2)
][
  Má-li $f$ v bodě $a$ totální diferenciál $L$, existují parciální derivace
  $(partial f) / (partial x_i)(a)$ a pro každé $h in RR^n$
  $ L(h) = (partial f) / (partial x_1)(a) h_1 + dots.c
    + (partial f) / (partial x_n)(a) h_n. $
  Totální diferenciál je tedy určen jednoznačně.
]

#karticka(id: "totalni-diferencial-spojitost", druh: "veta")[
  Totální diferenciál a spojitost (Věta 9.3)
][
  Má-li $f$ v bodě $a in RR^n$ totální diferenciál, je v $a$ spojitá.

  (Z existence parciálních derivací spojitost neplyne: $f = 1$ na osách,
  jinak $0$.)
]

#karticka(id: "cesticka-v-kosticce", druh: "veta")[
  Věta o cestičce v kostičce (Věta 9.4)
][
  Nechť $I = (alpha_1, beta_1) times dots.c times (alpha_n, beta_n)$, $a, b in I$
  a $f$ má v každém bodě $I$ všechny parciální derivace. Pak existují body
  $c^1, ..., c^n in I$ takové, že
  $ f(b) - f(a) = sum_(i=1)^n (partial f) / (partial x_i)(c^i) (b_i - a_i). $
]

#karticka(id: "spojite-parcialni-derivace", druh: "veta")[
  Spojité parciální derivace a totální diferenciál (Věta 9.5)
][
  Jsou-li $(partial f) / (partial x_1), ..., (partial f) / (partial x_n)$ spojité
  v bodě $a in RR^n$, má $f$ v bodě $a$ totální diferenciál.
]

#karticka(id: "derivace-podle-vektoru", druh: "definice")[
  Definice derivace podle vektoru a gradientu
][
  Derivace $f$ v bodě $a$ podle vektoru $v$:
  $D_v f(a) = lim_(t -> 0) (f(a + t v) - f(a)) / t$, existuje-li vlastní.

  Existuje-li $f'(a)$, je gradient
  $nabla f(a) = ((partial f) / (partial x_1)(a), ..., (partial f) / (partial x_n)(a))$
  a $f'(a)(h) = chevron.l nabla f(a), h chevron.r$.
]

#karticka(id: "derivace-podle-vektoru-gradient", druh: "veta")[
  Derivace podle vektoru, totální diferenciál a gradient (Věta 9.6)
][
  Existuje-li $f'(a)$, pak pro každé $v in RR^n$
  + $f'(a)(v) = D_v f(a)$,
  + $max{D_v f(a); norm(v) = 1} = norm(nabla f(a))$.

  Je-li $nabla f(a) != o$, nabývá se maxima právě pro
  $v = nabla f(a) / norm(nabla f(a))$.
]

#karticka(id: "derivace-zobrazeni", druh: "definice")[
  Definice derivace zobrazení z $RR^n$ do $RR^m$
][
  Nechť $F$ je zobrazení z $RR^n$ do $RR^m$, $a in RR^n$ a $L: RR^n -> RR^m$ je
  lineární. $L$ je derivace $F$ v bodě $a$ (značíme $F'(a)$), jestliže
  $ lim_(h -> o) (F(a + h) - F(a) - L(h)) / norm(h) = o. $
  $F$ má v $a$ derivaci, právě když ji má každá složka $F_j$.
]

#karticka(id: "reprezentace-derivace", druh: "veta")[
  Reprezentace derivace, Jacobiho matice (Věta 9.7)
][
  Má-li $F$ v bodě $a$ derivaci, je $F'(a)$ reprezentována maticí
  $ mat((partial F_1)/(partial x_1)(a), dots.c, (partial F_1)/(partial x_n)(a);
    dots.v, , dots.v;
    (partial F_m)/(partial x_1)(a), dots.c, (partial F_m)/(partial x_n)(a)), $
  tzv. Jacobiho maticí. Pro $m = n$ je její determinant jakobián $J_F (a)$.
]

#karticka(id: "derivace-zobrazeni-spojitost", druh: "veta")[
  Derivace zobrazení a spojitost (Věta 9.8)
][
  Má-li zobrazení $F$ z $RR^n$ do $RR^m$ v bodě $a$ derivaci, je v $a$ spojité.
]

#karticka(id: "postacujici-podminka-derivace", druh: "veta")[
  Postačující podmínka pro existenci derivace (Věta 9.9)
][
  Jsou-li všechny parciální derivace $(partial F_j) / (partial x_i)$ zobrazení
  $F$ z $RR^n$ do $RR^m$ spojité v bodě $a$, existuje $F'(a)$.
]

#karticka(id: "norma-linearniho-zobrazeni", druh: "definice")[
  Definice normy lineárního zobrazení
][
  Pro $L in cal(L)(RR^n, RR^m)$ je
  $ norm(L) = sup{norm(L(x)) / norm(x); x in RR^n, x != o}. $
  S touto normou je $cal(L)(RR^n, RR^m)$ normovaný lineární prostor a platí
  $norm(L(x)) <= norm(L) norm(x)$.
]

#karticka(id: "derivace-slozeneho-zobrazeni", druh: "veta")[
  Derivace složeného zobrazení (Věta 9.10)
][
  Nechť $F$ je zobrazení z $RR^n$ do $RR^m$, $G$ z $RR^m$ do $RR^k$, $b = F(a)$
  a existují $F'(a)$ a $G'(b)$. Pak existuje $(G compose F)'(a)$ a
  $ (G compose F)'(a) = G'(b) compose F'(a) $
  (reprezentováno součinem Jacobiho matic).
]

#karticka(id: "retizkove-pravidlo", druh: "veta")[
  Řetízkové pravidlo (Věta 9.11)
][
  Nechť $F$ je zobrazení z $RR^n$ do $RR^k$, $b = F(a)$, $G$ je funkce z $RR^k$
  do $RR$ a existují $F'(a)$ a $G'(b)$. Pak $G compose F$ má v $a$ derivaci a
  $ (partial (G compose F)) / (partial x_i)(a)
    = sum_(j=1)^k (partial G) / (partial y_j)(b) (partial F_j) / (partial x_i)(a). $
]

#karticka(id: "veta-o-prirustku", druh: "veta")[
  Věta o přírůstku funkce (Věta 9.12)
][
  Nechť $F$ je reálná funkce $n$ proměnných, $a, b in RR^n$,
  $J = {(1 - t) a + t b; t in [0, 1]}$ a $F'(x)$ existuje pro každé $x in J$.
  Pak existuje $xi in J$ takové, že $F(b) - F(a) = F'(xi)(b - a)$.
]

#karticka(id: "konvexni-mnozina", druh: "definice")[
  Definice konvexní množiny
][
  Množina $G subset RR^n$ je konvexní, jestliže pro každé dva její body je
  úsečka, která je spojuje, obsažena v $G$.
]

#karticka(id: "omezena-derivace-lipschitz", druh: "veta")[
  Omezená derivace a lipschitzovskost (Věta 9.13)
][
  Nechť $G subset RR^n$ je otevřená konvexní, $f: G -> RR^m$ má derivaci v každém
  bodě $G$ a $K = sup{norm(f'(x)); x in G} < oo$. Pak
  $ forall a, b in G: norm(f(b) - f(a)) <= K norm(b - a). $
]

// ===== 10. Metrické prostory II =====

#karticka(id: "kompaktni-prostor", druh: "definice")[
  Definice kompaktního prostoru a kompaktní množiny
][
  Metrický prostor $(P, rho)$ je kompaktní, jestliže z každé posloupnosti
  prvků $P$ lze vybrat konvergentní podposloupnost. Množina $K subset P$ je
  kompaktní, je-li prostor $(K, rho)$ kompaktní (limita vybrané posloupnosti
  leží v $K$).
]

#karticka(id: "nutna-podminka-kompaktnosti", druh: "veta")[
  Nutná podmínka kompaktnosti (Věta 10.1)
][
  Existuje-li posloupnost $\{x_n\}$ v $P$ a $delta > 0$ s
  $rho(x_n, x_m) >= delta$ pro všechna $n != m$, pak $P$ není kompaktní.
]

#karticka(id: "kompaktnost-uzavrenost-omezenost", druh: "veta")[
  Kompaktnost, uzavřenost a omezenost (Věty 10.2–10.4)
][
  - Kompaktní množina $K subset P$ je uzavřená (10.2).
  - Uzavřená podmnožina kompaktního prostoru je kompaktní (10.3).
  - Kompaktní prostor je omezený (10.4).
]

#karticka(id: "kompaktnost-v-rn", druh: "veta")[
  Kompaktnost v $RR^n$ (Věta 10.5)
][
  Množina $K subset RR^n$ je kompaktní právě tehdy, když je omezená a uzavřená.

  (V obecném metrickém prostoru neplatí, např. nekonečná množina
  v diskrétním prostoru.)
]

#karticka(id: "heineova-veta-metricke", druh: "veta")[
  Heineovy věty v metrických prostorech (Věty 10.6–10.8)
][
  - $lim_(x -> a, x in A) f(x) = b$, právě když pro každou posloupnost
    $\{x_n\}$ v $A without {a}$ s $x_n -> a$ platí $f(x_n) -> b$.
  - $f$ je spojité v $a$, právě když pro každou posloupnost $x_n -> a$ platí
    $f(x_n) -> f(a)$.
  - $f$ je spojité, právě když $x_n -> x$ implikuje $f(x_n) -> f(x)$.
]

#karticka(id: "limita-a-spojitost-metricke", druh: "veta")[
  Limita a spojitost v metrických prostorech (Věta 10.9)
][
  Nechť $A subset P$ a $a in A inter A' inter D(f)$. Pak $f$ je spojité v $a$
  vzhledem k $A$ právě tehdy, když $lim_(x -> a, x in A) f(x) = f(a)$.
]

#karticka(id: "spojity-obraz-kompaktu", druh: "veta")[
  Spojitý obraz kompaktu (Věta 10.10)
][
  Je-li $(P, rho)$ kompaktní a $f: P -> Q$ spojité, je $f(P)$ kompaktní v $Q$.
]

#karticka(id: "maximum-minimum-funkce", druh: "definice")[
  Definice maxima a minima funkce na množině
][
  Nechť $P$ je množina a $f: P -> RR$. Funkce $f$ nabývá svého maxima na $P$,
  jestliže existuje $x in P$ s $f(x) >= f(y)$ pro každé $y in P$; nabývá
  svého minima na $P$, jestliže existuje $x in P$ s $f(x) <= f(y)$ pro každé
  $y in P$. Bod $x$ je bod maxima, resp. bod minima.
]

#karticka(id: "extremy-na-kompaktu", druh: "veta")[
  Extrémy spojité funkce na kompaktu (Věta 10.11)
][
  Je-li $(P, rho)$ neprázdný kompaktní metrický prostor a $f: P -> RR$ spojitá,
  pak $f$ nabývá na $P$ svého maxima i minima.
]

#karticka(id: "stejnomerna-spojitost-na-kompaktu", druh: "veta")[
  Spojitost a stejnoměrná spojitost na kompaktu (Věta 10.12)
][
  Je-li $(P, rho)$ kompaktní a $f: P -> Q$ spojité, je $f$ stejnoměrně spojité.
]

#karticka(id: "homeomorfismus", druh: "definice")[
  Definice homeomorfismu
][
  Zobrazení $f: P -> Q$ je homeomorfismus, je-li spojité, bijektivní a
  $f^(-1): Q -> P$ je také spojité. Prostory jsou homeomorfní, existuje-li mezi
  nimi homeomorfismus.
]

#karticka(id: "spojita-bijekce-kompakt", druh: "veta")[
  Spojitá bijekce na kompaktu a homeomorfismus (Věta 10.13)
][
  Je-li $(P, rho)$ kompaktní a $f: P -> Q$ spojitá bijekce, je $f$
  homeomorfismus.
]

#karticka(id: "totalne-omezeny-prostor", druh: "definice")[
  Definice $epsilon$-sítě a totálně omezeného prostoru
][
  $H subset P$ je $epsilon$-síť prostoru $P$, jestliže
  $P = union.big_(x in H) B(x, epsilon)$. Prostor $P$ je totálně omezený, má-li
  pro každé $epsilon > 0$ konečnou $epsilon$-síť.
]

#karticka(id: "totalni-omezenost-veta", druh: "veta")[
  Totální omezenost, omezenost a kompaktnost (Věty 10.14 a 10.15)
][
  - Totálně omezený prostor je omezený (10.14); opak neplatí
    (nekonečný diskrétní prostor).
  - Kompaktní prostor je totálně omezený (10.15).
]

#karticka(id: "pokryti", druh: "definice")[
  Definice (otevřeného, konečného) pokrytí
][
  Systém $cal(G)$ podmnožin $P$ je pokrytím $P$, jestliže
  $P = union.big cal(G)$. Pokrytí je otevřené, sestává-li z otevřených množin,
  a konečné, obsahuje-li konečně mnoho množin.
]

#karticka(id: "kompaktnost-otevrena-pokryti", druh: "veta")[
  Kompaktnost a otevřená pokrytí (Věta 10.16)
][
  Metrický prostor je kompaktní právě tehdy, když z každého jeho otevřeného
  pokrytí lze vybrat konečné pokrytí.
]

#karticka(id: "borelova-veta", druh: "veta")[
  Borelova věta (Věta 10.17)
][
  Nechť $a < b$ a $cal(J)$ je systém neprázdných otevřených intervalů s
  $[a, b] subset union.big cal(J)$. Pak existuje konečný $cal(J)^* subset cal(J)$
  s $[a, b] subset union.big cal(J)^*$.
]

#karticka(id: "charakterizace-kompaktnosti-uzavrene", druh: "veta")[
  Charakterizace kompaktnosti pomocí uzavřených množin (Věta 10.18)
][
  Metrický prostor $P$ je kompaktní právě tehdy, když pro každou posloupnost
  $\{F_n\}$ neprázdných uzavřených množin s $F_(n+1) subset F_n$ platí
  $inter.big_(n=1)^oo F_n != emptyset$.
]

#karticka(id: "husta-mnozina", druh: "definice")[
  Definice husté množiny
][
  Množina $A subset P$ je hustá v $P$, jestliže $overline(A) = P$; ekvivalentně,
  každé $x in P$ je limitou posloupnosti prvků $A$. (Např. $QQ$ a
  $RR without QQ$ jsou husté v $RR$.)
]

#karticka(id: "charakterizace-hustych-mnozin", druh: "veta")[
  Charakterizace hustých množin (Věta 10.19)
][
  Množina $A subset P$ je hustá v $P$ právě tehdy, když $G inter A != emptyset$
  pro každou neprázdnou otevřenou množinu $G subset P$.
]

#karticka(id: "ridka-mnozina", druh: "definice")[
  Definice řídké množiny
][
  Množina $A subset P$ je řídká v $P$, jestliže $P without overline(A)$ je hustá
  v $P$.
]

#karticka(id: "charakterizace-ridkych-mnozin", druh: "veta")[
  Charakterizace řídkých množin (Věta 10.20)
][
  Množina $A subset P$ je řídká právě tehdy, když pro každou neprázdnou
  otevřenou $G subset P$ existuje neprázdná otevřená $H subset G$ s
  $H inter A = emptyset$.
]

#karticka(id: "vlastnosti-ridkych-mnozin", druh: "veta")[
  Vlastnosti řídkých množin (Věta 10.21)
][
  + Je-li $A$ řídká a $B subset A$, je $B$ řídká.
  + Jsou-li $A$ a $B$ řídké, je $A union B$ řídká.
  + $A$ je řídká právě tehdy, když $overline(A)$ je řídká.
]
