#import "karticky.typ": balicek, karticka

#balicek(nazev: [Matematická analýza 1 (MFF)])[
  Definice, věty, lemmata a důsledky podle přednášky L. Picka
  _Matematická analýza 1_, zimní semestr 2024–2025, MFF UK.
  Kapitoly 1–5: logika a množiny, limita posloupnosti, limita a spojitost
  funkce, derivace, Taylorův polynom.
]

// Zkratky platné pro všechny kartičky v souboru
#let tg = math.op("tg")
#let cotg = math.op("cotg")
#let arctg = math.op("arctg")
#let arccotg = math.op("arccotg")
#let tgh = math.op("tgh")
#let cotgh = math.op("cotgh")
#let sign = math.op("sign")
#let graf = math.op("graf")
#let Int = math.op("Int")
#let st = math.op("st")

// ===== 1. Logika, množiny a základní číselné obory =====

#karticka(id: "vyrok", druh: "definice")[
  Definice výroku
][
  Výrokem nazveme jakékoli tvrzení, o němž má smysl říci, že platí
  (je pravdivé), nebo že neplatí (je nepravdivé).
]

#karticka(id: "logicke-spojky", druh: "definice")[
  Definice negace, konjunkce a disjunkce výroků
][
  - *Negace* výroku $A$ ($not A$) je výrok „Není pravda, že platí $A$.“
  - *Konjunkce* výroků $A$ a $B$ ($A and B$) je výrok „Platí $A$ a zároveň platí $B$.“
  - *Disjunkce* výroků $A$ a $B$ ($A or B$) je výrok „Platí $A$ nebo platí $B$.“
    Spojka „nebo“ není vylučující.
]

#karticka(id: "implikace", druh: "definice")[
  Definice implikace
][
  Implikací nazýváme výrok „Jestliže platí $A$, potom platí $B$.“, značíme
  $A => B$. Výrok $A$ je předpoklad, $B$ závěr. $A$ je postačující podmínkou
  pro $B$ a $B$ je nutnou podmínkou pro $A$.

  Implikace je nepravdivá jen tehdy, když $A$ platí a $B$ neplatí. Z nepravdivého
  výroku plyne jakýkoli výrok.
]

#karticka(id: "ekvivalence", druh: "definice")[
  Definice ekvivalence
][
  Ekvivalencí výroků $A$ a $B$ nazýváme výrok „Výrok $A$ platí právě tehdy, když
  platí výrok $B$.“, značíme $A <=> B$. Je pravdivá, právě když mají $A$ a $B$
  stejnou pravdivostní hodnotu. $A$ je nutnou a postačující podmínkou pro $B$.
]

#karticka(id: "mnozina", druh: "definice")[
  Definice množiny, podmnožiny a prázdné množiny
][
  Množinou rozumíme každé shrnutí určitých a navzájem různých objektů (prvků)
  do jediného celku. Píšeme $a in A$, resp. $a in.not A$.

  Jestliže každý prvek množiny $A$ je i prvkem množiny $B$, říkáme, že $A$ je
  podmnožinou $B$, a píšeme $A subset B$.

  Prázdná množina je množina, která neobsahuje žádný prvek.
]

#karticka(id: "vyrokova-forma", druh: "definice")[
  Definice výrokové formy
][
  Výrokovou formou nazýváme výraz $V(x_1, x_2, ..., x_m)$, z něhož vznikne
  výrok dosazením prvků $x_1 in M_1, ..., x_m in M_m$ z daných množin
  $M_1, ..., M_m$.
]

#karticka(id: "kvantifikatory", druh: "definice")[
  Definice obecného a existenčního kvantifikátoru
][
  Nechť $V(x)$, $x in M$, je výroková forma.
  - Výrok „Pro všechna $x in M$ platí $V(x)$.“ zapisujeme $forall x in M: V(x)$;
    $forall$ je obecný kvantifikátor.
  - Výrok „Existuje $x in M$, pro které platí $V(x)$.“ zapisujeme
    $exists x in M: V(x)$; $exists$ je existenční kvantifikátor.
]

#karticka(id: "prohazovani-kvantifikatoru", druh: "tvrzeni")[
  Prohazování kvantifikátorů
][
  Kvantifikátory stejného typu lze libovolně přehazovat:
  $ forall x space forall y: V(x, y) <=> forall y space forall x: V(x, y). $
  Kvantifikátory různého typu obecně ne. Platí
  $ (exists x space forall y: V(x, y)) => (forall y space exists x: V(x, y)), $
  ale opačná implikace obecně neplatí (např. $forall y in NN space exists x in NN: x > y$
  platí, $exists x in NN space forall y in NN: x > y$ neplatí).
]

#karticka(id: "bernoulliova-nerovnost", druh: "tvrzeni")[
  Bernoulliova nerovnost
][
  Pro každé $n in NN$ a každé $x in RR$, $x >= -1$, platí
  $ (1 + x)^n >= 1 + n x. $
  (Platí dokonce pro $x >= -2$.)
]

#karticka(id: "iracionalni-cislo", druh: "definice")[
  Definice racionálního a iracionálního čísla
][
  $QQ$ je množina všech čísel tvaru $p/q$, kde $p in ZZ$ a $q in NN$.
  Iracionálním číslem rozumíme každé reálné číslo, které není racionální.
]

#karticka(id: "sjednoceni", druh: "definice")[
  Definice sjednocení množin
][
  Sjednocení množin $A$ a $B$ ($A union B$) je množina všech prvků, které patří
  alespoň do jedné z množin $A$, $B$.

  Je-li $cal(A)$ systém množin, pak $union.big cal(A)$ je množina všech prvků $a$,
  pro které existuje $A in cal(A)$ takové, že $a in A$.
]

#karticka(id: "prunik", druh: "definice")[
  Definice průniku množin a disjunktních množin
][
  Průnik množin $A$ a $B$ ($A inter B$) je množina všech prvků, které náležejí
  současně do $A$ i do $B$. Mají-li dvě množiny prázdný průnik, jsou disjunktní.

  Je-li $cal(A)$ neprázdný systém množin, pak $inter.big cal(A)$ je množina všech
  prvků $a$, které pro každé $A in cal(A)$ splňují $a in A$.
]

#karticka(id: "rozdil-mnozin", druh: "definice")[
  Definice rozdílu množin
][
  Rozdíl množin $A$ a $B$ ($A without B$) je množina prvků, které patří do $A$
  a nepatří do $B$.
]

#karticka(id: "kartezsky-soucin", druh: "definice")[
  Definice kartézského součinu
][
  Kartézský součin množin $A_1, ..., A_n$ je množina všech uspořádaných $n$-tic
  $ A_1 times dots.c times A_n = {[a_1, ..., a_n]; a_1 in A_1, ..., a_n in A_n}. $
]

#karticka(id: "de-morganova-pravidla", druh: "veta")[
  De Morganova pravidla (Věta 1.1)
][
  Nechť $X$ je množina a $cal(A)$ je neprázdný systém množin. Pak
  $ X without union.big cal(A) = inter.big {X without A; A in cal(A)}
    quad "a" quad
    X without inter.big cal(A) = union.big {X without A; A in cal(A)}. $
]

#karticka(id: "binarni-relace", druh: "definice")[
  Definice binární relace
][
  Nechť $A$ a $B$ jsou množiny. Binární relací mezi prvky množin $A$ a $B$
  rozumíme libovolnou podmnožinu $R subset A times B$. Místo $[a, b] in R$ píšeme
  též $a R b$. Pokud $A = B$, je $R$ relace na $A$.
]

#karticka(id: "inverzni-relace", druh: "definice")[
  Definice inverzní relace
][
  Nechť $R subset A times B$ je binární relace. Relaci $R^(-1) subset B times A$
  definovanou předpisem
  $ [x, y] in R^(-1) <=> [y, x] in R $
  nazýváme inverzní relací k relaci $R$.
]

#karticka(id: "zobrazeni", druh: "definice")[
  Definice zobrazení
][
  Binární relaci $F subset A times B$ nazýváme zobrazením (funkcí) z množiny $A$
  do množiny $B$, jestliže
  $ forall x in A space forall y_1, y_2 in B:
    ([x, y_1] in F and [x, y_2] in F) => y_1 = y_2. $
  Pokud k $x$ existuje $y$ s $[x, y] in F$, značíme jej $F(x)$.
]

#karticka(id: "definicni-obor", druh: "definice")[
  Definice definičního oboru, oboru hodnot a grafu zobrazení
][
  Nechť $F$ je zobrazení z $A$ do $B$.
  - $D(F) = {x in A; exists y in B: F(x) = y}$ je definiční obor,
  - $H(F) = {y in B; exists x in A: F(x) = y}$ je obor hodnot,
  - $graf(F) = {[x, F(x)] in A times B; x in D(F)}$ je graf.
]

#karticka(id: "zobrazeni-do", druh: "definice")[
  Význam zápisu $F: A -> B$
][
  Zápis $F: A -> B$ znamená, že
  - $F$ je zobrazení z $A$ do $B$,
  - $A = D(F)$,
  - $H(F) subset B$.
]

#karticka(id: "obraz-vzor", druh: "definice")[
  Definice obrazu a vzoru množiny
][
  Nechť $f: A -> B$, $M subset A$, $P subset B$.
  - Obraz množiny $M$: $f(M) = {y in B; exists x in M: f(x) = y}$.
  - Vzor množiny $P$: $f^(-1)(P) = {x in A; f(x) in P}$.
]

#karticka(id: "proste-na-bijekce", druh: "definice")[
  Definice prostého zobrazení, zobrazení „na“ a bijekce
][
  Nechť $f: A -> B$. Řekneme, že $f$ je
  - prosté (injektivní), jestliže $forall x, y in A: (f(x) = f(y) => x = y)$,
  - „na“ (surjektivní), jestliže $forall y in B space exists x in A: f(x) = y$,
  - bijekce, jestliže je prosté a „na“.
]

#karticka(id: "restrikce", druh: "definice")[
  Definice restrikce zobrazení
][
  Nechť $f: A -> B$ a $C subset A$. Zobrazení $g: C -> B$ dané předpisem
  $g: x |-> f(x)$ pro $x in C$ nazýváme restrikcí (zúžením) $f$ na $C$ a značíme
  $f|_C$.
]

#karticka(id: "slozene-zobrazeni", druh: "definice")[
  Definice složeného zobrazení
][
  Nechť $f$ a $g$ jsou zobrazení. Zobrazení $g compose f$ je definováno předpisem
  $(g compose f)(x) = g(f(x))$ pro všechna $x in D(f)$ taková, že $f(x) in D(g)$.
  $g$ je vnější a $f$ vnitřní zobrazení.
]

#karticka(id: "inverzni-zobrazeni", druh: "definice")[
  Definice inverzního zobrazení
][
  Nechť $f: A -> B$ je prosté. Inverzní zobrazení $f^(-1)$ je inverzní relace
  k $f$. Platí $f^(-1): f(A) -> A$. K neprostému zobrazení inverzní zobrazení
  definovat nelze.
]

#karticka(id: "potencni-mnozina", druh: "definice")[
  Definice potenční množiny
][
  Potenční množina $cal(P)(X)$ množiny $X$ je množina všech podmnožin $X$.
]

#karticka(id: "mohutnost", druh: "definice")[
  Definice stejné a menší mohutnosti množin
][
  - $A approx B$ (stejná mohutnost), jestliže existuje bijekce $A$ na $B$.
  - $A prec.eq B$ (mohutnost menší nebo rovna), jestliže existuje prosté
    zobrazení $A$ do $B$.
  - $A prec B$, jestliže $A prec.eq B$, ale neplatí $A approx B$.
]

#karticka(id: "konecna-spocetna", druh: "definice")[
  Definice konečné, nekonečné, spočetné a nespočetné množiny
][
  Množina $X$ je
  - konečná, je-li prázdná, nebo existuje $n in NN$ s $X approx {1, ..., n}$,
  - nekonečná, není-li konečná,
  - spočetná, je-li konečná, nebo $X approx NN$,
  - nespočetná, je-li nekonečná a není spočetná.
]

#karticka(id: "cantor-bernstein", druh: "veta")[
  Cantorova–Bernsteinova věta (Věta 1.2)
][
  Nechť $X$, $Y$ jsou množiny splňující $X prec.eq Y$ a $Y prec.eq X$.
  Potom $X approx Y$.
]

#karticka(id: "cantorova-veta", druh: "veta")[
  Cantorova věta (Věta 1.3)
][
  Nechť $X$ je množina. Pak $X prec cal(P)(X)$.
]

#karticka(id: "vlastnosti-spocetnych-mnozin", druh: "veta")[
  Vlastnosti spočetných množin (Věta 1.4)
][
  + Každá podmnožina spočetné množiny je spočetná.
  + Existuje-li $f: A -> NN$ prosté, je $A$ spočetná.
  + Sjednocení spočetně mnoha spočetných množin je spočetné.
  + Obraz spočetné množiny je spočetná množina.
  + Každá nekonečná množina obsahuje nekonečnou spočetnou podmnožinu.
]

#karticka(id: "axiomy-scitani-nasobeni", druh: "definice")[
  Vlastnosti sčítání a násobení reálných čísel (skupina I)
][
  Pro všechna $x, y, z in RR$:
  - $x + (y + z) = (x + y) + z$, $x + y = y + x$,
  - $exists 0 in RR space forall x: 0 + x = x$; $forall x space exists (-x): x + (-x) = 0$,
  - $x (y z) = (x y) z$, $x y = y x$,
  - $exists 1 in RR without {0} space forall x: 1 dot x = x$;
    $forall x != 0 space exists x^(-1): x dot x^(-1) = 1$,
  - $(x + y) z = x z + y z$ (distributivita).
]

#karticka(id: "axiomy-usporadani", druh: "definice")[
  Vztah uspořádání a operací v $RR$ (skupina II)
][
  Pro všechna $x, y, z in RR$:
  - $(x <= y and y <= z) => x <= z$ (tranzitivita),
  - $(x <= y and y <= x) => x = y$ (slabá antisymetrie),
  - $x <= y or y <= x$,
  - $x <= y => x + z <= y + z$,
  - $(0 <= x and 0 <= y) => 0 <= x y$.
]

#karticka(id: "horni-dolni-zavora", druh: "definice")[
  Definice horní a dolní závory, omezené množiny
][
  Nechť $A subset RR$. Číslo $x in RR$ je
  - horní závorou $A$, jestliže $forall a in A: a <= x$,
  - dolní závorou $A$, jestliže $forall a in A: x <= a$.

  Množina $A$ je shora (zdola) omezená, má-li horní (dolní) závoru, a omezená,
  je-li omezená shora i zdola.
]

#karticka(id: "supremum", druh: "definice")[
  Definice suprema
][
  Nechť $A subset RR$. Číslo $G in RR$ splňující
  - $forall x in A: x <= G$,
  - $forall G' in RR, G' < G space exists x in A: G' < x$,

  nazýváme supremem množiny $A$ a značíme $sup A$.
]

#karticka(id: "axiom-suprema", druh: "definice")[
  Vlastnost existence suprema (skupina III)
][
  Každá neprázdná shora omezená podmnožina $RR$ má supremum.
]

#karticka(id: "existence-realnych-cisel", druh: "veta")[
  Existence a jednoznačnost množiny reálných čísel (Věta 1.5)
][
  Existuje čtveřice $(RR, +, dot, <=)$ splňující podmínky I–III. Je jimi určena
  jednoznačně: splňuje-li $(tilde(RR), plus.o, dot.o, <=^*)$ také I–III, pak
  existuje bijekce $phi: RR -> tilde(RR)$ taková, že pro každé $x, y in RR$
  - $phi(x + y) = phi(x) plus.o phi(y)$,
  - $phi(x dot y) = phi(x) dot.o phi(y)$,
  - $x <= y => phi(x) <=^* phi(y)$.
]

#karticka(id: "infimum", druh: "definice")[
  Definice infima
][
  Nechť $A subset RR$. Číslo $g in RR$ splňující
  - $forall x in A: g <= x$,
  - $forall g' in RR, g < g' space exists x in A: x < g'$,

  nazýváme infimem množiny $A$ a značíme $inf A$.
]

#karticka(id: "maximum-mnoziny", druh: "definice")[
  Definice maxima a minima množiny
][
  Nechť $A subset RR$. Číslo $a$ je největší prvek (maximum) $A$, jestliže
  $a in A$ a $a$ je horní závorou $A$. Obdobně nejmenší prvek (minimum).
  Značíme $max A$, $min A$.
]

#karticka(id: "supremum-nejmensi-horni-zavora", druh: "tvrzeni")[
  Vztah suprema, maxima a horních závor
][
  - Existuje-li $sup A$, je to nejmenší horní závora $A$; existuje-li $inf A$,
    je to největší dolní závora $A$.
  - Existuje-li $max A$, pak existuje $sup A$ a $max A = sup A$ (obdobně pro
    minimum a infimum).
  - $sup A$ může, ale nemusí být prvkem $A$.
]

#karticka(id: "absolutni-hodnota", druh: "definice")[
  Definice absolutní hodnoty reálného čísla
][
  $ abs(x) = cases(x & "jestliže" x >= 0, -x & "jestliže" x < 0.) $
]

#karticka(id: "vlastnosti-absolutni-hodnoty", druh: "tvrzeni")[
  Vlastnosti absolutní hodnoty, trojúhelníková nerovnost
][
  Pro $x, y in RR$:
  $abs(x) >= 0$; $abs(x) = 0 <=> x = 0$; $abs(x) = abs(-x)$; $abs(abs(x)) = abs(x)$;
  $abs(lambda x) = abs(lambda) abs(x)$; $abs(x) = max{x, -x}$;
  $ abs(x + y) <= abs(x) + abs(y) quad "(trojúhelníková nerovnost)", $
  $ abs(x - y) >= abs(abs(x) - abs(y)). $
]

#karticka(id: "interval", druh: "definice")[
  Definice intervalů
][
  Pro $a, b in RR$, $a <= b$: $(a, b) = {x; a < x < b}$, $[a, b] = {x; a <= x <= b}$,
  $(a, b]$, $[a, b)$, $(-oo, b)$, $(-oo, b]$, $(a, oo)$, $[a, oo)$, $(-oo, oo) = RR$.

  Otevřené: $(a, b)$, $(-oo, b)$, $(a, oo)$, $RR$. Uzavřený: $[a, b]$.
  Polouzavřené: $[a, b)$, $(a, b]$, $(-oo, b]$, $[a, oo)$.

  Také $emptyset = (a, a)$ a ${a} = [a, a]$ jsou intervaly.
]

#karticka(id: "charakterizace-intervalu", druh: "tvrzeni")[
  Charakterizace intervalu
][
  Množina $A subset RR$ je interval právě tehdy, když
  $ forall x, y in A space forall z in RR: (x < z < y => z in A). $
]

#karticka(id: "existence-infima", druh: "veta")[
  Existence infima (Věta 1.6)
][
  Nechť $M subset RR$ je zdola omezená neprázdná množina. Potom existuje
  $inf M$ a pro $-M = {x in RR; -x in M}$ platí
  $ inf M = -sup(-M). $
]

#karticka(id: "cela-cast", druh: "veta")[
  Existence celé části reálného čísla (Věta 1.7)
][
  Pro každé $x in RR$ existuje právě jedno $k in ZZ$ takové, že
  $k <= x < k + 1$. Toto $k$ nazýváme celou částí $x$ a značíme $[x]$.
]

#karticka(id: "archimedova-vlastnost", druh: "veta")[
  Archimédova vlastnost reálných čísel (Věta 1.8)
][
  Pro každé $x in RR$ existuje $n in NN$ splňující $x < n$.
]

#karticka(id: "hustota-q", druh: "veta")[
  Hustota $QQ$ v $RR$ (Věta 1.9)
][
  Nechť $a, b in RR$, $a < b$. Pak existuje $y in QQ$ takové, že $a < y < b$.

  (Obdobně existuje $z in RR without QQ$ takové, že $a < z < b$.)
]

#karticka(id: "komplexni-cisla", druh: "definice")[
  Definice komplexních čísel
][
  $CC$ je množina uspořádaných dvojic $[a, b]$, $a, b in RR$, s operacemi
  $ [a, b] + [c, d] = [a + c, b + d], quad [a, b] dot [c, d] = [a c - b d, a d + b c]. $
  $a$ je reálná a $b$ imaginární část, $abs(x) = sqrt(a^2 + b^2)$,
  $i = [0, 1]$, komplexně sdružené číslo $overline(x) = [a, -b]$.
]

// ===== 2. Limita posloupnosti =====

#karticka(id: "posloupnost", druh: "definice")[
  Definice posloupnosti reálných čísel
][
  Posloupností reálných čísel rozumíme každé zobrazení $n |-> a_n$ množiny $NN$
  do $RR$. Značíme $\{a_n\}_(n=1)^oo$ nebo $\{a_n\}$; $a_n$ je $n$-tý člen.
  Posloupnost s $a_n = c$ pro všechna $n$ je konstantní.
]

#karticka(id: "geometricka-posloupnost", druh: "definice")[
  Definice geometrické a Fibonacciovy posloupnosti
][
  - Pro $q, alpha in RR$ je $\{alpha q^n\}_(n=1)^oo$ geometrická posloupnost.
  - Fibonacciova posloupnost: $a_1 = a_2 = 1$ a $a_n = a_(n-2) + a_(n-1)$ pro
    $n >= 3$ (zadání rekurentně).
]

#karticka(id: "limita-posloupnosti", druh: "definice")[
  Definice vlastní limity posloupnosti, konvergence
][
  Posloupnost $\{a_n\}$ má limitu $A in RR$, jestliže
  $ forall epsilon > 0 space exists n_0 in NN space forall n in NN, n >= n_0:
    abs(a_n - A) < epsilon. $
  Posloupnost konverguje, má-li vlastní limitu; jinak diverguje.
]

#karticka(id: "libovolne-male-veliciny", druh: "veta")[
  Věta o libovolně malých veličinách (Věta 2.1)
][
  Nechť $a, b in RR$. Jestliže existuje $K > 0$ takové, že pro každé
  $epsilon > 0$ platí $abs(a - b) <= K epsilon$, potom $a = b$.
]

#karticka(id: "jednoznacnost-limity-posloupnosti", druh: "veta")[
  Jednoznačnost vlastní limity posloupnosti (Věta 2.2)
][
  Má-li posloupnost $\{a_n\}$ limitu $A in RR$ a zároveň limitu $B in RR$,
  pak $A = B$.
]

#karticka(id: "omezena-posloupnost", druh: "definice")[
  Definice omezené posloupnosti
][
  Posloupnost $\{a_n\}$ je shora omezená (zdola omezená), je-li množina
  ${a_n; n in NN}$ shora omezená (zdola omezená), a omezená, je-li omezená
  shora i zdola.
]

#karticka(id: "charakterizace-omezenosti", druh: "veta")[
  Charakterizace omezenosti posloupnosti (Věta 2.3)
][
  Posloupnost $\{a_n\}$ je omezená právě tehdy, když existuje $K > 0$ takové, že
  pro všechna $n in NN$ platí $abs(a_n) <= K$.
]

#karticka(id: "monotonni-posloupnost", druh: "definice")[
  Definice monotónní posloupnosti
][
  Posloupnost $\{a_n\}$ je pro každé $n in NN$
  - neklesající, jestliže $a_n <= a_(n+1)$; rostoucí, jestliže $a_n < a_(n+1)$,
  - nerostoucí, jestliže $a_n >= a_(n+1)$; klesající, jestliže $a_n > a_(n+1)$.

  Monotónní = neklesající nebo nerostoucí; ryze monotónní = rostoucí nebo
  klesající.
]

#karticka(id: "charakterizace-monotonie-posloupnosti", druh: "tvrzeni")[
  Charakterizace neklesající posloupnosti
][
  Posloupnost $\{a_n\}$ je neklesající právě tehdy, když
  $ forall m, n in NN, m < n: a_m <= a_n. $
  Obdobně pro ostatní typy monotonie. Výrok „posloupnost je neklesající“
  není negací výroku „posloupnost je klesající“.
]

#karticka(id: "limita-absolutni-hodnota", druh: "veta")[
  Limita posloupnosti a absolutní hodnota (Věta 2.4)
][
  Nechť $A in RR$ a $lim a_n = A$. Potom $lim abs(a_n) = abs(A)$.

  (Opačná implikace obecně neplatí, např. $a_n = (-1)^n$.)
]

#karticka(id: "nulova-limita-absolutni-hodnota", druh: "veta")[
  Nulová limita posloupnosti a absolutní hodnota (Věta 2.5)
][
  $lim a_n = 0$ právě tehdy, když $lim abs(a_n) = 0$.
]

#karticka(id: "charakterizace-limity-k-epsilon", druh: "veta")[
  Charakterizace existence limity pomocí $K epsilon$ (Věta 2.6)
][
  Nechť $A in RR$. Pak $lim a_n = A$ právě tehdy, když existuje $K > 0$ takové, že
  $ forall epsilon > 0 space exists n_0 in NN space forall n >= n_0:
    abs(a_n - A) < K epsilon. $
]

#karticka(id: "konvergence-omezenost", druh: "veta")[
  Vztah konvergence a omezenosti posloupnosti (Věta 2.7)
][
  Každá konvergentní posloupnost je omezená.

  (Omezená posloupnost nemusí být konvergentní, např. $\{(-1)^n\}$.)
]

#karticka(id: "vybrana-posloupnost", druh: "definice")[
  Definice vybrané posloupnosti (podposloupnosti)
][
  Nechť $\{a_n\}$ je posloupnost a $\{n_k\}_(k=1)^oo$ je rostoucí posloupnost
  přirozených čísel. Pak $\{a_(n_k)\}_(k=1)^oo$ nazýváme vybranou posloupností
  (podposloupností) z $\{a_n\}$.
]

#karticka(id: "lemma-n-k", druh: "lemma")[
  Lemma o rostoucí posloupnosti přirozených čísel
][
  Nechť $\{n_k\}_(k=1)^oo$ je rostoucí posloupnost přirozených čísel. Potom pro
  každé $k in NN$ platí $n_k >= k$.
]

#karticka(id: "limita-vybrane-posloupnosti", druh: "veta")[
  Limita vybrané posloupnosti (Věta 2.8)
][
  Nechť $\{n_k\}$ je rostoucí posloupnost přirozených čísel a $A in RR$ (platí
  i pro $A in RR^*$). Jestliže $lim a_n = A$, pak $lim_(k -> oo) a_(n_k) = A$.
]

#karticka(id: "dve-podposloupnosti", druh: "tvrzeni")[
  Divergence pomocí dvou podposloupností
][
  Existují-li dvě podposloupnosti posloupnosti $\{a_n\}$ s různými limitami,
  pak $\{a_n\}$ nemá limitu.
]

#karticka(id: "aritmetika-vlastnich-limit", druh: "veta")[
  Aritmetika vlastních limit posloupností (Věta 2.9)
][
  Nechť $A, B in RR$, $lim a_n = A$ a $lim b_n = B$. Potom
  + $lim(a_n + b_n) = A + B$,
  + $lim(a_n dot b_n) = A dot B$,
  + je-li navíc $B != 0$ a $b_n != 0$ pro každé $n$, pak $lim a_n / b_n = A / B$.
]

#karticka(id: "nulova-krat-omezena", druh: "veta")[
  Limita součinu omezené posloupnosti a posloupnosti s nulovou limitou (Věta 2.10)
][
  Nechť $lim a_n = 0$ a $\{b_n\}$ je omezená. Potom $lim a_n b_n = 0$.
]

#karticka(id: "limita-usporadani", druh: "veta")[
  Limita posloupnosti a uspořádání (Věta 2.11)
][
  Nechť $lim a_n = A$ a $lim b_n = B$ (platí i pro $A, B in RR^*$).
  + Je-li $A < B$, pak existuje $n_0 in NN$ takové, že pro všechna $n >= n_0$
    platí $a_n < b_n$.
  + Existuje-li $n_1 in NN$ takové, že pro všechna $n >= n_1$ platí
    $a_n >= b_n$, pak $A >= B$.

  (Z $a_n > b_n$ neplyne $A > B$.)
]

#karticka(id: "dva-straznici-posloupnosti", druh: "veta")[
  Věta o dvou strážnících pro posloupnosti (Věta 2.12)
][
  Nechť posloupnosti $\{a_n\}$, $\{b_n\}$, $\{c_n\}$ splňují:
  + existuje $n_0 in NN$ takové, že pro každé $n >= n_0$ platí
    $a_n <= c_n <= b_n$,
  + existuje $A in RR$ (platí i pro $A in RR^*$) takové, že $lim a_n = lim b_n = A$.

  Potom $lim c_n = A$.
]

#karticka(id: "limita-n-te-odmocniny", druh: "tvrzeni")[
  Limita $root(n, n)$ a $root(n, A)$
][
  $ lim_(n -> oo) root(n, n) = 1 quad "a" quad lim_(n -> oo) root(n, A) = 1
    "pro každé" A > 0. $
]

#karticka(id: "nevlastni-limita-posloupnosti", druh: "definice")[
  Definice nevlastní limity posloupnosti
][
  Posloupnost $\{a_n\}$ má limitu $oo$, jestliže
  $ forall K in RR space exists n_0 in NN space forall n >= n_0: a_n > K, $
  a limitu $-oo$, jestliže
  $ forall K in RR space exists n_0 in NN space forall n >= n_0: a_n < K. $
  Říkáme, že diverguje k $oo$, resp. k $-oo$.
]

#karticka(id: "rozsirena-realna-cisla", druh: "definice")[
  Rozšířená reálná čísla $RR^*$ a operace v nich
][
  $RR^* = RR union {oo, -oo}$, $-oo <= a <= oo$ pro všechna $a in RR^*$,
  $abs(plus.minus oo) = oo$.
  - $oo + a = oo$ pro $a in RR union {oo}$, $-oo + a = -oo$ pro $a in RR union {-oo}$,
  - $a dot (plus.minus oo) = plus.minus oo$ pro $a > 0$ (včetně $oo$),
    $a dot (plus.minus oo) = minus.plus oo$ pro $a < 0$ (včetně $-oo$),
  - $a / (plus.minus oo) = 0$ pro $a in RR$.

  Nedefinováno: $oo - oo$, $0 dot (plus.minus oo)$ a podíly typu
  $(plus.minus oo) / (plus.minus oo)$, $a / 0$.
]

#karticka(id: "supremum-v-r-star", druh: "definice")[
  Definice suprema v $RR^*$
][
  Nechť $A subset RR$ a $G in RR^*$. $G$ je supremem $A$, jestliže
  + $forall a in A: a <= G$,
  + $forall G' in RR^*, G' < G space exists a in A: G' < a$.

  Obdobně infimum. Shora neomezená množina má $sup = oo$, zdola neomezená
  $inf = -oo$; $sup emptyset = -oo$, $inf emptyset = oo$.
]

#karticka(id: "jednoznacnost-limity-podruhe", druh: "veta")[
  Jednoznačnost limity posloupnosti v $RR^*$ (Věta 2.13)
][
  Má-li posloupnost $\{a_n\}$ limitu $A in RR^*$ a zároveň limitu $B in RR^*$,
  pak $A = B$.
]

#karticka(id: "okoli-bodu", druh: "definice")[
  Definice okolí bodu v $RR^*$
][
  Nechť $epsilon > 0$.
  - Pro $c in RR$: $B(c, epsilon) = (c - epsilon, c + epsilon)$,
  - $B(oo, epsilon) = (1/epsilon, oo)$,
  - $B(-oo, epsilon) = (-oo, -1/epsilon)$.
]

#karticka(id: "lemma-disjunktni-okoli", druh: "lemma")[
  Lemma o disjunktních okolích
][
  Nechť $A, tilde(A) in RR^*$, $A != tilde(A)$. Potom existuje $epsilon > 0$
  takové, že $A in.not B(tilde(A), epsilon)$.

  (Důsledek: různé body $c_1 != c_2$ z $RR^*$ mají pro vhodné $epsilon$
  disjunktní okolí $B(c_1, epsilon) inter B(c_2, epsilon) = emptyset$.)
]

#karticka(id: "limita-a-okoli", druh: "veta")[
  Limita posloupnosti a okolí (Věta 2.14)
][
  Nechť $A in RR^*$. Pak $lim a_n = A$ právě tehdy, když
  $ forall epsilon > 0 space exists n_0 in NN space forall n >= n_0:
    a_n in B(A, epsilon). $
]

#karticka(id: "nevlastni-limita-omezenost", druh: "veta")[
  Nevlastní limita posloupnosti a jednostranná omezenost (Věta 2.15)
][
  Jestliže $lim a_n = oo$, potom je $\{a_n\}$ zdola omezená.
  Jestliže $lim a_n = -oo$, potom je $\{a_n\}$ shora omezená.
]

#karticka(id: "veta-o-andelovi", druh: "veta")[
  Věta o andělovi (Věta 2.16)
][
  Nechť existuje $n_0 in NN$ takové, že pro každé $n >= n_0$ platí
  $a_n <= c_n$, a nechť $lim a_n = oo$. Potom $lim c_n = oo$.
]

#karticka(id: "veta-o-dablovi", druh: "veta")[
  Věta o ďáblovi (Věta 2.17)
][
  Nechť existuje $n_0 in NN$ takové, že pro každé $n >= n_0$ platí
  $c_n <= b_n$, a nechť $lim b_n = -oo$. Potom $lim c_n = -oo$.
]

#karticka(id: "zmena-konecne-mnoha-clenu", druh: "veta")[
  Změna konečně mnoha členů posloupnosti (Věta 2.18)
][
  Nechť $A in RR^*$, $lim a_n = A$ a existuje $n_0 in NN$ takové, že pro každé
  $n >= n_0$ platí $a_n = b_n$. Potom $lim b_n = A$.
]

#karticka(id: "aritmetika-limit", druh: "veta")[
  Aritmetika limit posloupností v $RR^*$ (Věta 2.19)
][
  Nechť $A, B in RR^*$, $lim a_n = A$ a $lim b_n = B$. Potom
  + $lim(a_n + b_n) = A + B$,
  + $lim(a_n dot b_n) = A dot B$,
  + je-li $b_n != 0$ pro všechna $n$, pak $lim a_n / b_n = A / B$,

  vždy za předpokladu, že je výraz na pravé straně definován.
]

#karticka(id: "nevlastni-limita-podilu", druh: "veta")[
  Nevlastní limita podílu posloupností (Věta 2.20)
][
  Nechť $A in RR^*$, $A > 0$, a platí:
  - $b_n != 0$ pro každé $n in NN$,
  - $lim a_n = A$, $lim b_n = 0$,
  - existuje $n_0 in NN$ takové, že pro každé $n >= n_0$ platí $b_n > 0$.

  Potom $lim a_n / b_n = oo$.
]

#karticka(id: "limita-monotonni-posloupnosti", druh: "veta")[
  Limita monotónní posloupnosti (Věta 2.21)
][
  Každá monotónní posloupnost $\{a_n\}$ má limitu. Je-li neklesající, pak
  $lim a_n = sup{a_n; n in NN}$; je-li nerostoucí, pak
  $lim a_n = inf{a_n; n in NN}$.
]

#karticka(id: "monotonie-konvergence", druh: "veta")[
  Vztah monotonie a konvergence (Věta 2.22)
][
  Je-li posloupnost $\{a_n\}$ neklesající a shora omezená, nebo nerostoucí
  a zdola omezená, pak je konvergentní.
]

#karticka(id: "eulerovo-cislo", druh: "definice")[
  Definice Eulerova čísla
][
  $ e = lim_(n -> oo) (1 + 1/n)^n. $
  Posloupnost $(1 + 1/n)^n$ je rostoucí, $(1 + 1/n)^(n+1)$ klesající, obě jsou
  omezené a mají stejnou vlastní limitu.
]

#karticka(id: "bolzano-weierstrass", druh: "veta")[
  Bolzanova–Weierstrassova věta (Věta 2.23)
][
  Z každé omezené posloupnosti reálných čísel lze vybrat konvergentní
  podposloupnost.
]

#karticka(id: "limsup-liminf", druh: "definice")[
  Definice limes superior a limes inferior
][
  $ limsup_(n -> oo) a_n = cases(
      lim_(n -> oo) sup{a_k; k >= n} & "je-li" \{a_n\} "shora omezená",
      oo & "jinak",
    ) $
  $ liminf_(n -> oo) a_n = cases(
      lim_(n -> oo) inf{a_k; k >= n} & "je-li" \{a_n\} "zdola omezená",
      -oo & "jinak".
    ) $
  Obě hodnoty vždy existují v $RR^*$ a $liminf a_n <= limsup a_n$.
]

#karticka(id: "limita-limsup-liminf", druh: "veta")[
  Vztah limity, limes superior a limes inferior (Věta 2.24)
][
  Nechť $A in RR^*$. Potom $lim a_n = A$ právě tehdy, když
  $ limsup a_n = liminf a_n = A. $
]

#karticka(id: "limsup-soucet-usporadani", druh: "tvrzeni")[
  Limes superior a inferior součtu a uspořádání
][
  - $liminf a_n + liminf b_n <= liminf(a_n + b_n)$, je-li levá strana definována,
  - $limsup(a_n + b_n) <= limsup a_n + limsup b_n$, je-li pravá strana definována,
  - je-li $a_n <= b_n$ pro všechna $n >= n_0$, pak $limsup a_n <= limsup b_n$
    a $liminf a_n <= liminf b_n$.
]

#karticka(id: "hromadna-hodnota", druh: "definice")[
  Definice hromadné hodnoty posloupnosti
][
  $A in RR^*$ je hromadná hodnota posloupnosti $\{a_n\}$, jestliže existuje
  podposloupnost $\{a_(n_k)\}$ s $lim_(k -> oo) a_(n_k) = A$. Množinu všech
  hromadných hodnot značíme $H(\{a_n\})$.
]

#karticka(id: "limsup-hromadne-hodnoty", druh: "veta")[
  Limes superior, limes inferior a hromadné hodnoty (Věta 2.25)
][
  Pro každou posloupnost $\{a_n\}$ platí $limsup a_n, liminf a_n in H(\{a_n\})$
  a pro každé $y in H(\{a_n\})$
  $ liminf a_n <= y <= limsup a_n. $
  Důsledek: $H(\{a_n\})$ je vždy neprázdná.
]

#karticka(id: "bolzano-cauchyova-podminka", druh: "definice")[
  Definice Bolzanovy–Cauchyovy podmínky pro posloupnosti
][
  Posloupnost $\{a_n\}$ splňuje Bolzanovu–Cauchyovu podmínku, jestliže
  $ forall epsilon > 0 space exists n_0 in NN space forall m, n >= n_0:
    abs(a_n - a_m) < epsilon. $
]

#karticka(id: "bolzano-cauchy-posloupnosti", druh: "veta")[
  Bolzanova–Cauchyova podmínka pro posloupnosti (Věta 2.26)
][
  Posloupnost $\{a_n\}$ má vlastní limitu právě tehdy, když splňuje
  Bolzanovu–Cauchyovu podmínku.
]

// ===== 3. Limita a spojitost funkce =====

#karticka(id: "realna-funkce", druh: "definice")[
  Definice reálné funkce jedné reálné proměnné
][
  Reálnou funkcí jedné reálné proměnné rozumíme zobrazení z $RR$ do $RR$,
  tj. $f: M -> RR$, kde $M subset RR$.
]

#karticka(id: "prstencove-okoli", druh: "definice")[
  Definice prstencového okolí bodu
][
  Nechť $epsilon > 0$.
  - Pro $c in RR$: $P(c, epsilon) = (c - epsilon, c + epsilon) without {c}$,
  - $P(oo, epsilon) = (1/epsilon, oo)$,
  - $P(-oo, epsilon) = (-oo, -1/epsilon)$.
]

#karticka(id: "limita-funkce", druh: "definice")[
  Definice limity funkce v bodě
][
  $A in RR^*$ je limitou funkce $f$ v bodě $c in RR^*$, jestliže
  $ forall epsilon > 0 space exists delta > 0 space forall x in P(c, delta):
    f(x) in B(A, epsilon). $
  Píšeme $lim_(x -> c) f(x) = A$.
]

#karticka(id: "jednoznacnost-limity-funkce", druh: "veta")[
  Jednoznačnost limity funkce (Věta 3.1)
][
  Funkce má v bodě nejvýše jednu limitu.
]

#karticka(id: "jednostranna-okoli", druh: "definice")[
  Definice pravého a levého (prstencového) okolí bodu
][
  Pro $c in RR$, $epsilon > 0$:
  $B_+(c, epsilon) = [c, c + epsilon)$, $B_-(c, epsilon) = (c - epsilon, c]$,
  $P_+(c, epsilon) = (c, c + epsilon)$, $P_-(c, epsilon) = (c - epsilon, c)$.

  Dále $B_+(-oo, epsilon) = P_+(-oo, epsilon) = (-oo, -1/epsilon)$ a
  $B_-(oo, epsilon) = P_-(oo, epsilon) = (1/epsilon, oo)$.
]

#karticka(id: "jednostranna-limita", druh: "definice")[
  Definice limity funkce zprava a zleva
][
  Nechť $A in RR^*$, $c in RR union {-oo}$. Funkce $f$ má v bodě $c$ limitu
  zprava rovnou $A$, jestliže
  $ forall epsilon > 0 space exists delta > 0 space forall x in P_+(c, delta):
    f(x) in B(A, epsilon). $
  Analogicky limita zleva v $c in RR union {oo}$ (s $P_-(c, delta)$).
  Značíme $lim_(x -> c+) f(x)$, $lim_(x -> c-) f(x)$.
]

#karticka(id: "limita-jednostranne-limity", druh: "veta")[
  Limita a jednostranné limity (Věta 3.2)
][
  Nechť $c in RR$. Limita $f$ v bodě $c$ existuje právě tehdy, když má $f$ v $c$
  limitu zprava i zleva a tyto se rovnají. Pak
  $ lim_(x -> c) f(x) = lim_(x -> c-) f(x) = lim_(x -> c+) f(x). $
]

#karticka(id: "spojitost-v-bode", druh: "definice")[
  Definice spojitosti funkce v bodě
][
  Nechť $c in RR$. Funkce $f$ je v bodě $c$ spojitá, jestliže
  $lim_(x -> c) f(x) = f(c)$; spojitá zprava (zleva), jestliže
  $lim_(x -> c+) f(x) = f(c)$ ($lim_(x -> c-) f(x) = f(c)$).
]

#karticka(id: "sign-dirichlet-riemann", druh: "definice")[
  Definice funkce signum, Dirichletovy a Riemannovy funkce
][
  - $sign x = 1$ pro $x > 0$, $sign 0 = 0$, $sign x = -1$ pro $x < 0$.
  - Dirichletova funkce: $D(x) = 1$ pro $x in QQ$, $D(x) = 0$ pro $x in RR without QQ$.
  - Riemannova funkce: $R(x) = 1/q$ pro $x = p/q$, $p in ZZ without {0}$,
    $q in NN$ nesoudělná; $R(x) = 0$ pro $x in.not QQ$; $R(0) = 1$.
]

#karticka(id: "spojitost-specialnich-funkci", druh: "tvrzeni")[
  Spojitost funkcí signum, Dirichletovy a Riemannovy
][
  - $sign$ nemá limitu v $0$ (jednostranné jsou $plus.minus 1$), jinde je spojitá.
  - Dirichletova funkce nemá limitu (ani jednostrannou) v žádném bodě.
  - Riemannova funkce má v každém bodě limitu $0$, je tedy spojitá právě
    v iracionálních bodech.
  - $x dot D(x)$ je spojitá právě v bodě $0$.
]

#karticka(id: "limita-slozene-funkce", druh: "veta")[
  Limita složené funkce (Věta 3.3)
][
  Nechť $c, D, A in RR^*$, $lim_(x -> c) g(x) = D$ a $lim_(y -> D) f(y) = A$.
  Je-li splněna alespoň jedna z podmínek
  - (P) existuje $eta > 0$ takové, že $g(x) != D$ pro každé $x in P(c, eta)$,
  - (S) $f$ je spojitá v $D$,

  potom $lim_(x -> c) (f compose g)(x) = A$.
]

#karticka(id: "spojitost-slozene-funkce", druh: "dusledek")[
  Spojitost složené funkce
][
  Je-li $g$ spojitá v bodě $c in RR$ a $f$ spojitá v bodě $g(c)$, pak je
  $f compose g$ spojitá v bodě $c$.
]

#karticka(id: "heineova-veta", druh: "veta")[
  Heineova věta (Věta 3.4)
][
  Nechť $c, A in RR^*$ a $f$ je definována na prstencovém okolí $c$. Potom
  $lim_(x -> c) f(x) = A$ právě tehdy, když pro každou posloupnost $\{x_n\}$
  splňující ${x_n; n in NN} subset D(f)$, $lim x_n = c$ a $x_n != c$ pro všechna
  $n$ platí $lim_(n -> oo) f(x_n) = A$.
]

#karticka(id: "heineova-veta-spojitost", druh: "dusledek")[
  Heineova věta pro spojitost
][
  Nechť $c in RR$ a $f$ je definována na okolí $c$. Pak $f$ je spojitá v $c$
  právě tehdy, když pro každou posloupnost $\{x_n\}$ s ${x_n; n in NN} subset D(f)$
  a $lim x_n = c$ platí $lim f(x_n) = f(c)$.
]

#karticka(id: "aritmetika-limit-funkci", druh: "veta")[
  Aritmetika limit funkcí (Věta 3.5)
][
  Nechť $c, A, B in RR^*$, $lim_(x -> c) f(x) = A$, $lim_(x -> c) g(x) = B$. Potom
  + $lim_(x -> c) (f(x) + g(x)) = A + B$,
  + $lim_(x -> c) f(x) g(x) = A B$,
  + $lim_(x -> c) f(x) / g(x) = A / B$,

  pokud je výraz na pravé straně definován.
]

#karticka(id: "spojitost-aritmetika", druh: "dusledek")[
  Spojitost a aritmetické operace
][
  Jsou-li $f$ a $g$ spojité v bodě $c in RR$, jsou v $c$ spojité i $f + g$ a $f g$.
  Je-li navíc $g(c) != 0$, je v $c$ spojitá i $f / g$.
]

#karticka(id: "veta-o-srovnani", druh: "veta")[
  Věta o srovnání limit funkcí (Věta 3.6)
][
  Nechť $c in RR^*$.
  + Je-li $lim_(x -> c) f(x) > lim_(x -> c) g(x)$, pak existuje $delta > 0$
    s $f(x) > g(x)$ pro všechna $x in P(c, delta)$.
  + Je-li $f(x) <= g(x)$ na $P(c, delta)$ a obě limity existují, pak
    $lim_(x -> c) f(x) <= lim_(x -> c) g(x)$.
  + (Dva strážníci) Je-li $f(x) <= h(x) <= g(x)$ na $P(c, eta)$ a
    $lim_(x -> c) f(x) = lim_(x -> c) g(x) = A in RR^*$, pak
    $lim_(x -> c) h(x) = A$.
]

#karticka(id: "omezena-funkce", druh: "definice")[
  Definice omezené funkce na množině
][
  Nechť $M subset D(f)$. Funkce $f$ je na $M$
  - shora omezená, jestliže $exists K in RR space forall x in M: f(x) <= K$,
  - zdola omezená, jestliže $exists K in RR space forall x in M: f(x) >= K$,
  - omezená, jestliže $exists K in RR space forall x in M: abs(f(x)) <= K$.
]

#karticka(id: "vlastni-limita-omezenost", druh: "veta")[
  Vlastní limita funkce a omezenost (Věta 3.7)
][
  Nechť $c in RR^*$ a existuje vlastní $lim_(x -> c) f(x)$. Potom existuje
  $delta > 0$ takové, že $f$ je na $P(c, delta)$ omezená.
]

#karticka(id: "nevlastni-limita-podilu-funkce", druh: "veta")[
  Nevlastní limita podílu funkcí (Věta 3.8)
][
  Nechť $A, c in RR^*$, $A > 0$, $lim_(x -> c) g(x) = 0$ a
  $lim_(x -> c) f(x) = A$. Jestliže existuje $delta > 0$ takové, že $g(x) > 0$
  pro všechna $x in P(c, delta)$, potom $lim_(x -> c) f(x) / g(x) = oo$.
]

#karticka(id: "monotonni-funkce", druh: "definice")[
  Definice monotónní funkce na množině
][
  Nechť $M subset D(f)$. Funkce $f$ je na $M$ pro každá $x, y in M$, $x < y$:
  - neklesající, jestliže $f(x) <= f(y)$; rostoucí, jestliže $f(x) < f(y)$,
  - nerostoucí, jestliže $f(x) >= f(y)$; klesající, jestliže $f(x) > f(y)$.

  Monotónní = neklesající nebo nerostoucí; ryze monotónní = rostoucí nebo
  klesající.
]

#karticka(id: "limita-monotonni-funkce", druh: "veta")[
  Limita monotónní funkce (Věta 3.9)
][
  Nechť $a, b in RR^*$, $a < b$, a $f$ je monotónní na $(a, b)$. Pak existují
  $lim_(x -> a+) f(x)$ a $lim_(x -> b-) f(x)$. Je-li $f$ neklesající, pak
  $ lim_(x -> a+) f(x) = inf f((a, b)), quad lim_(x -> b-) f(x) = sup f((a, b)); $
  je-li nerostoucí, jsou role $inf$ a $sup$ prohozeny.
]

#karticka(id: "zavedeni-exponencialy", druh: "veta")[
  Zavedení exponenciální funkce (Věta 3.10)
][
  Existuje právě jedna funkce $exp: RR -> RR$ splňující
  - (E1) $forall x, y in RR: exp(x + y) = exp x dot exp y$,
  - (E2) $lim_(x -> 0) (exp x - 1) / x = 1$.
]

#karticka(id: "vlastnosti-exponencialy", druh: "tvrzeni")[
  Vlastnosti exponenciální funkce
][
  $exp 0 = 1$, $exp(-x) = 1 / exp x$, $exp x > 0$, $exp$ je spojitá a rostoucí
  na $RR$, $lim_(x -> oo) exp x = oo$, $lim_(x -> -oo) exp x = 0$,
  $H(exp) = (0, oo)$, $exp 1 = e$ a $exp x = e^x$.
]

#karticka(id: "logaritmus", druh: "definice")[
  Definice přirozeného logaritmu a logaritmu o základu $a$
][
  $log: (0, oo) -> RR$ je inverzní funkce k $exp$ (přirozený logaritmus).

  Pro $a in (0, oo) without {1}$ je $log_a x = (log x) / (log a)$, $x in (0, oo)$.
]

#karticka(id: "obecna-mocnina", druh: "definice")[
  Definice obecné mocniny a $n$-té odmocniny
][
  Pro $a > 0$, $b in RR$ je $a^b = exp(b log a)$; funkce $x |-> a^x$ je obecná
  mocnina.

  $n$-tá odmocnina je inverzní funkce k $x |-> x^n$: pro liché $n$ na $RR$,
  pro sudé $n$ na $[0, oo)$.
]

#karticka(id: "vlastnosti-logaritmu", druh: "tvrzeni")[
  Vlastnosti logaritmu
][
  $D(log) = (0, oo)$, $H(log) = RR$, $log$ je rostoucí a spojitá na $(0, oo)$,
  $log(x y) = log x + log y$, $log a^b = b log a$,
  $lim_(x -> 0+) log x = -oo$, $lim_(x -> oo) log x = oo$, $log e = 1$.
]

#karticka(id: "licha-suda-periodicka", druh: "definice")[
  Definice liché, sudé a periodické funkce
][
  Funkce $f$ je
  - lichá, jestliže pro každé $x in D(f)$ je $-x in D(f)$ a $f(-x) = -f(x)$,
  - sudá, jestliže pro každé $x in D(f)$ je $-x in D(f)$ a $f(-x) = f(x)$,
  - periodická s periodou $a > 0$, jestliže pro každé $x in D(f)$ je
    $x plus.minus a in D(f)$ a $f(x + a) = f(x - a) = f(x)$.
]

#karticka(id: "zavedeni-sinu", druh: "veta")[
  Zavedení sinu, kosinu a čísla $pi$ (Věta 3.11)
][
  Existuje právě jedna dvojice funkcí $sin, cos: RR -> RR$ a právě jedno číslo
  $pi > 0$ splňující
  - (S1) $sin(x + y) = sin x cos y + cos x sin y$,
  - (S2) $cos(x + y) = cos x cos y - sin x sin y$,
  - (S3) $sin$ je lichá a $cos$ sudá,
  - (S4) $sin 0 = 0$, $sin$ je rostoucí na $[0, pi/2]$ a $sin(pi/2) = 1$,
  - (S5) $lim_(x -> 0) (sin x) / x = 1$.
]

#karticka(id: "vlastnosti-sinu-kosinu", druh: "tvrzeni")[
  Vlastnosti sinu a kosinu
][
  $cos 0 = 1$, $sin^2 x + cos^2 x = 1$, $cos(pi/2) = 0$,
  $sin(x + pi/2) = cos x$, $cos(x + pi/2) = -sin x$,
  $sin(x + pi) = -sin x$, $cos(x + pi) = -cos x$, obě jsou spojité na $RR$,
  $sin x = 0 <=> x = k pi$, $cos x = 0 <=> x = pi/2 + k pi$ ($k in ZZ$),
  $ lim_(x -> 0) (1 - cos x) / x^2 = 1/2. $
]

#karticka(id: "tangens-kotangens", druh: "definice")[
  Definice tangens a kotangens
][
  $ tg x = (sin x) / (cos x), quad x in RR without {pi/2 + k pi; k in ZZ}, $
  $ cotg x = (cos x) / (sin x), quad x in RR without {k pi; k in ZZ}. $
  Obě jsou liché a $pi$-periodické; $tg$ je rostoucí na $(-pi/2, pi/2)$,
  $cotg$ klesající na $(0, pi)$.
]

#karticka(id: "cyklometricke-funkce", druh: "definice")[
  Definice cyklometrických funkcí
][
  $ arcsin = (sin|_[-pi/2, pi/2])^(-1), quad arccos = (cos|_[0, pi])^(-1), $
  $ arctg = (tg|_((-pi/2, pi/2)))^(-1), quad arccotg = (cotg|_((0, pi)))^(-1). $
  $D(arcsin) = D(arccos) = [-1, 1]$, $H(arcsin) = [-pi/2, pi/2]$,
  $H(arccos) = [0, pi]$, $D(arctg) = D(arccotg) = RR$,
  $H(arctg) = (-pi/2, pi/2)$, $H(arccotg) = (0, pi)$.
]

#karticka(id: "hyperbolicke-funkce", druh: "definice")[
  Definice hyperbolických funkcí
][
  $ sinh x = (e^x - e^(-x)) / 2, quad cosh x = (e^x + e^(-x)) / 2, $
  $ tgh x = (sinh x) / (cosh x), quad cotgh x = (cosh x) / (sinh x) quad (x != 0). $
]

#karticka(id: "spojitost-na-intervalu", druh: "definice")[
  Definice spojitosti funkce na intervalu
][
  Nechť $J subset RR$ je nedegenerovaný interval. Funkce $f: J -> RR$ je spojitá
  na $J$, jestliže
  - je spojitá zprava v levém krajním bodě $J$, pokud do $J$ patří,
  - je spojitá zleva v pravém krajním bodě $J$, pokud do $J$ patří,
  - je spojitá v každém vnitřním bodě $J$.
]

#karticka(id: "bolzanova-veta", druh: "veta")[
  Bolzanova věta o mezihodnotě (Věta 3.12)
][
  Nechť $a < b$, $f$ je spojitá na $[a, b]$ a $f(a) < f(b)$. Potom pro každé
  $y in (f(a), f(b))$ existuje $xi in (a, b)$ takové, že $f(xi) = y$.
  (Obdobně pro $f(a) > f(b)$.)
]

#karticka(id: "zobrazeni-intervalu", druh: "veta")[
  Zobrazení intervalu spojitou funkcí (Věta 3.13)
][
  Nechť $J$ je interval a $f: J -> RR$ je spojitá na $J$. Potom $f(J)$ je
  interval.
]

#karticka(id: "maximum-funkce", druh: "definice")[
  Definice maxima a minima funkce na množině
][
  Nechť $M subset D(f)$ a $x in M$. Funkce $f$ nabývá v $x$ maxima (minima)
  na $M$, jestliže $forall y in M: f(y) <= f(x)$ ($f(y) >= f(x)$). Bod $x$ je
  bodem maxima (minima). Bod extrému = bod maxima či minima.
]

#karticka(id: "lokalni-extrem", druh: "definice")[
  Definice lokálního a ostrého lokálního extrému
][
  Nechť $M subset D(f)$ a $x in M$. Funkce $f$ nabývá v $x$
  - lokálního maxima vzhledem k $M$, jestliže existuje $delta > 0$ takové, že
    $forall y in B(x, delta) inter M: f(y) <= f(x)$,
  - ostrého lokálního maxima, jestliže existuje $delta > 0$ takové, že
    $forall y in P(x, delta) inter M: f(y) < f(x)$.

  Obdobně (ostré) lokální minimum.
]

#karticka(id: "nabyvani-extremu", druh: "veta")[
  Nabývání extrémů spojité funkce (Věta 3.14)
][
  Nechť $a < b$ a $f$ je spojitá na $[a, b]$. Potom $f$ nabývá na $[a, b]$
  svého maxima i minima.
]

#karticka(id: "spojitost-omezenost", druh: "veta")[
  Spojitost a omezenost (Věta 3.15)
][
  Nechť $a < b$ a $f$ je spojitá na $[a, b]$. Potom je $f$ na $[a, b]$ omezená.
]

#karticka(id: "spojitost-inverzni-funkce", druh: "veta")[
  Spojitost inverzní funkce (Věta 3.16)
][
  Nechť $f$ je spojitá a rostoucí (klesající) na intervalu $J$. Potom $f^(-1)$
  je spojitá a rostoucí (klesající) na intervalu $f(J)$.
]

// ===== 4. Derivace =====

#karticka(id: "derivace", druh: "definice")[
  Definice derivace a jednostranných derivací
][
  Nechť $a in RR$. Derivace funkce $f$ v bodě $a$ je
  $ f'(a) = lim_(h -> 0) (f(a + h) - f(a)) / h, $
  pokud limita existuje. Derivace zprava $f'_(+)(a)$ a zleva $f'_(-)(a)$
  jsou příslušné jednostranné limity ($h -> 0+$, $h -> 0-$).
]

#karticka(id: "derivace-jednostranne", druh: "tvrzeni")[
  Derivace a jednostranné derivace
][
  - $f'(a) = lim_(x -> a) (f(x) - f(a)) / (x - a)$, má-li alespoň jedna strana smysl.
  - Existuje-li $f'(a)$, je $f$ definována na okolí $a$.
  - $f'(a)$ existuje právě tehdy, když existují $f'_(+)(a)$ i $f'_(-)(a)$
    a rovnají se.
]

#karticka(id: "derivace-spojitost", druh: "veta")[
  Vztah derivace a spojitosti (Věta 4.1)
][
  Nechť $a in RR$ a existuje vlastní $f'(a)$. Potom je $f$ v bodě $a$ spojitá.
]

#karticka(id: "derivace-aritmetika", druh: "veta")[
  Derivace a aritmetické operace (Věta 4.2)
][
  Nechť $a in RR$ a existují $f'(a)$, $g'(a)$.
  + $(f + g)'(a) = f'(a) + g'(a)$,
  + je-li alespoň jedna z $f$, $g$ spojitá v $a$, pak
    $(f g)'(a) = f'(a) g(a) + f(a) g'(a)$,
  + je-li $g$ spojitá v $a$, pak
    $(f / g)'(a) = (f'(a) g(a) - f(a) g'(a)) / g(a)^2$,

  je-li výraz na pravé straně definován.
]

#karticka(id: "derivace-slozene-funkce", druh: "veta")[
  Derivace složené funkce (Věta 4.3)
][
  Nechť $a in RR$, $g$ je spojitá v $a$ a existují $g'(a)$ a $f'(g(a))$. Potom
  $ (f compose g)'(a) = f'(g(a)) g'(a), $
  je-li výraz na pravé straně definován.
]

#karticka(id: "derivace-inverzni-funkce", druh: "veta")[
  Derivace inverzní funkce (Věta 4.4)
][
  Nechť $I$ je interval, $a in Int I$, $f$ je ryze monotónní a spojitá na $I$
  a existuje $f'(a)$. Označme $b = f(a)$.
  + Je-li $f'(a) != 0$, pak $(f^(-1))'(b) = 1 / f'(a)$.
  + Je-li $f'(a) = 0$ a $f$ rostoucí, pak $(f^(-1))'(b) = oo$.
  + Je-li $f'(a) = 0$ a $f$ klesající, pak $(f^(-1))'(b) = -oo$.
]

#karticka(id: "derivace-elementarnich-funkci", druh: "tvrzeni")[
  Derivace elementárních funkcí
][
  $(x^n)' = n x^(n-1)$, $exp' = exp$, $sin' = cos$, $cos' = -sin$,
  $log' x = 1/x$ ($x > 0$), $tg' x = 1 / (cos^2 x)$, $cotg' x = -1 / (sin^2 x)$,
  $arcsin' x = 1 / sqrt(1 - x^2)$, $arccos' x = -1 / sqrt(1 - x^2)$ ($abs(x) < 1$),
  $arctg' x = 1 / (1 + x^2)$, $arccotg' x = -1 / (1 + x^2)$,
  $(x^alpha)' = alpha x^(alpha - 1)$ ($x > 0$), $(a^x)' = a^x log a$.
]

#karticka(id: "nutna-podminka-extremu", druh: "veta")[
  Nutná podmínka existence lokálního extrému (Věta 4.5)
][
  Je-li $a$ bodem lokálního extrému funkce $f$, potom buď $f'(a)$ neexistuje,
  nebo $f'(a) = 0$.
]

#karticka(id: "rolleova-veta", druh: "veta")[
  Rolleova věta (Věta 4.6)
][
  Nechť $a < b$, $f: [a, b] -> RR$ je spojitá, $f(a) = f(b)$ a $f$ má derivaci
  v každém bodě $(a, b)$. Pak existuje $c in (a, b)$ takové, že $f'(c) = 0$.
]

#karticka(id: "lagrangeova-veta", druh: "veta")[
  Lagrangeova věta o střední hodnotě (Věta 4.7)
][
  Nechť $a < b$, $f: [a, b] -> RR$ je spojitá a má derivaci v každém bodě
  $(a, b)$. Pak existuje $c in (a, b)$ takové, že
  $ f'(c) = (f(b) - f(a)) / (b - a). $
]

#karticka(id: "limita-derivace", druh: "veta")[
  Věta o limitě derivace (Věta 4.8)
][
  Nechť $f$ je spojitá zprava v bodě $a in RR$ a existuje
  $lim_(x -> a+) f'(x)$. Pak existuje $f'_(+)(a)$ a
  $ f'_(+)(a) = lim_(x -> a+) f'(x). $
  (Obdobně zleva, a tedy i pro oboustrannou derivaci.)
]

#karticka(id: "derivace-monotonie", druh: "veta")[
  Vztah derivace a monotonie (Věta 4.9)
][
  Nechť $f$ je spojitá na intervalu $I$ a v každém vnitřním bodě $I$ má
  nezápornou (kladnou, zápornou, nekladnou) derivaci. Pak $f$ je na $I$
  neklesající (rostoucí, klesající, nerostoucí).
]

#karticka(id: "cauchyova-veta", druh: "veta")[
  Cauchyova věta o střední hodnotě (Věta 4.10)
][
  Nechť $a < b$, $f$, $g$ jsou spojité na $[a, b]$, $f$ má v každém bodě
  $(a, b)$ derivaci a $g$ v každém bodě $(a, b)$ vlastní nenulovou derivaci.
  Potom $g(a) != g(b)$ a existuje $c in (a, b)$ takové, že
  $ (f'(c)) / (g'(c)) = (f(b) - f(a)) / (g(b) - g(a)). $
]

#karticka(id: "lhospitalovo-pravidlo", druh: "veta")[
  L’Hospitalovo pravidlo (Věta 4.11)
][
  Nechť $a in RR union {-oo}$, existuje $lim_(x -> a+) (f'(x)) / (g'(x))$
  a platí buď
  + $lim_(x -> a+) f(x) = lim_(x -> a+) g(x) = 0$, nebo
  + $lim_(x -> a+) abs(g(x)) = oo$.

  Potom $ lim_(x -> a+) f(x) / g(x) = lim_(x -> a+) (f'(x)) / (g'(x)). $
  (Obdobně zleva, a tedy i pro oboustrannou limitu.)
]

#karticka(id: "konvexni-funkce", druh: "definice")[
  Definice konvexní a konkávní funkce
][
  Nechť $I$ je interval. Funkce $f$ je na $I$
  - konvexní, jestliže $forall x, y in I space forall lambda in (0, 1):
    f(lambda x + (1 - lambda) y) <= lambda f(x) + (1 - lambda) f(y)$,
  - konkávní, platí-li nerovnost $>=$,
  - ryze konvexní (ryze konkávní), platí-li pro $x != y$ ostrá nerovnost
    $<$ ($>$).
]

#karticka(id: "lemma-konvexita", druh: "lemma")[
  Lemma o ekvivalentních podmínkách pro konvexitu
][
  Nechť $I$ je interval a $f: I -> RR$. Následující výroky jsou ekvivalentní:
  + $f$ je konvexní na $I$,
  + $forall x_1 < x_2 < x_3$ z $I$:
    $(f(x_2) - f(x_1)) / (x_2 - x_1) <= (f(x_3) - f(x_1)) / (x_3 - x_1)$,
  + $forall x_1 < x_2 < x_3$ z $I$:
    $(f(x_3) - f(x_1)) / (x_3 - x_1) <= (f(x_3) - f(x_2)) / (x_3 - x_2)$,
  + $forall x_1 < x_2 < x_3$ z $I$:
    $(f(x_2) - f(x_1)) / (x_2 - x_1) <= (f(x_3) - f(x_2)) / (x_3 - x_2)$.
]

#karticka(id: "konvexita-jednostranne-derivace", druh: "veta")[
  Konvexita a jednostranné derivace (Věta 4.12)
][
  Nechť $f$ je konvexní na nedegenerovaném intervalu $I$ a $a in I$.
  + Je-li $a$ vnitřní bod $I$, existují vlastní $f'_(+)(a)$, $f'_(-)(a)$
    a $f'_(-)(a) <= f'_(+)(a)$.
  + Je-li $a$ pravý krajní bod $I$, existuje $f'_(-)(a)$.
  + Je-li $a$ levý krajní bod $I$, existuje $f'_(+)(a)$.

  V (b) a (c) může být derivace nevlastní.
]

#karticka(id: "konkavita-jednostranne-derivace", druh: "tvrzeni")[
  Konkávní funkce a jednostranné derivace
][
  Je-li $f$ konkávní na intervalu $I$, pak pro každé $a in Int I$ existují
  vlastní $f'_(+)(a)$, $f'_(-)(a)$ a platí $f'_(-)(a) >= f'_(+)(a)$.

  Jednostranné derivace se nemusí rovnat (např. $f(x) = -abs(x)$, $a = 0$).
]

#karticka(id: "konvexita-spojitost", druh: "veta")[
  Konvexita a spojitost (Věta 4.13)
][
  Nechť $I$ je interval, $a$ je vnitřní bod $I$ a $f: I -> RR$ je konvexní
  na $I$. Potom je $f$ spojitá v $a$.

  (V krajních bodech spojitost platit nemusí, např. $sign$ na $(-1, 0]$.)
]

#karticka(id: "druha-derivace", druh: "definice")[
  Definice druhé a $n$-té derivace
][
  $ f''(a) = lim_(h -> 0) (f'(a + h) - f'(a)) / h, $
  pokud limita existuje. Obdobně induktivně $n$-tá derivace $f^((n))$;
  $f^((0)) = f$.
]

#karticka(id: "druha-derivace-konvexita", druh: "veta")[
  Druhá derivace a konvexita (Věta 4.14)
][
  Nechť $I$ je nedegenerovaný interval, $f: I -> RR$ je spojitá, má v každém
  vnitřním bodě $I$ vlastní derivaci a $f'$ je spojitá na $Int I$.
  + Je-li $f'$ neklesající na $Int I$, je $f$ konvexní na $I$.
  + Je-li $f''(x) >= 0$ pro každé $x in Int I$, je $f$ konvexní na $I$.
]

#karticka(id: "inflexe", druh: "definice")[
  Definice inflexního bodu
][
  Funkce $f$ má v bodě $a in RR$ inflexi, jestliže existuje vlastní $f'(a)$
  a existuje $delta > 0$ takové, že buď
  $ f(x) > f(a) + f'(a)(x - a) "na" P_-(a, delta) quad "a" quad
    f(x) < f(a) + f'(a)(x - a) "na" P_+(a, delta), $
  nebo naopak (graf přechází z jedné strany tečny na druhou).
]

#karticka(id: "nutna-podminka-inflexe", druh: "veta")[
  Nutná podmínka inflexe (Věta 4.15)
][
  Nechť $a in RR$ a $f''(a)$ existuje a je různá od nuly. Potom $a$ není
  inflexním bodem $f$.

  (Z $f''(a) = 0$ inflexe neplyne, např. $x^4$ v bodě $0$.)
]

#karticka(id: "postacujici-podminka-inflexe", druh: "veta")[
  Postačující podmínka pro inflexi (Věta 4.16)
][
  Nechť $f$ má spojitou první derivaci na $(a, b)$, $c in (a, b)$ a buď
  $f'' > 0$ na $(a, c)$ a $f'' < 0$ na $(c, b)$, nebo $f'' < 0$ na $(a, c)$
  a $f'' > 0$ na $(c, b)$. Pak $c$ je inflexním bodem $f$.
]

#karticka(id: "asymptota", druh: "definice")[
  Definice asymptoty funkce
][
  Nechť $a, b in RR$. Funkce $f$ má v $oo$ asymptotu $a x + b$, jestliže
  $ lim_(x -> oo) (f(x) - a x - b) = 0. $
  Obdobně v $-oo$.
]

#karticka(id: "tvar-asymptoty", druh: "veta")[
  Tvar asymptoty (Věta 4.17)
][
  Funkce $f$ má v $oo$ asymptotu $a x + b$ právě tehdy, když
  $ lim_(x -> oo) f(x) / x = a quad "a" quad lim_(x -> oo) (f(x) - a x) = b. $
  Obdobně v $-oo$.
]

// ===== 5. Taylorův polynom =====

#karticka(id: "tecna", druh: "definice")[
  Definice tečny ke grafu funkce
][
  Nechť $a in RR$ a $f'(a)$ existuje vlastní. Tečnou ke grafu $f$ v bodě $a$
  nazýváme afinní funkci
  $ t(x) = f(a) + f'(a)(x - a), quad x in RR. $
  Platí $lim_(x -> a) (f(x) - t(x)) / (x - a) = 0$.
]

#karticka(id: "tayloruv-polynom", druh: "definice")[
  Definice Taylorova polynomu
][
  Nechť $a in RR$, $n in NN$ a existuje vlastní $f^((n))(a)$. Taylorův polynom
  funkce $f$ v bodě $a$ řádu $n$ je
  $ T_n^(f,a)(x) &= f(a) + f'(a)(x - a) + 1/(2!) f''(a)(x - a)^2 + dots.c
    + 1/(n!) f^((n))(a)(x - a)^n \
    &= sum_(k=0)^n (f^((k))(a)) / (k!) (x - a)^k. $
]

#karticka(id: "vlastnosti-taylorova-polynomu", druh: "tvrzeni")[
  Základní vlastnosti Taylorova polynomu
][
  Existuje-li vlastní $f^((n))(a)$, pak
  - $T_1^(f,a) = t$ (tečna),
  - $st T_n^(f,a) <= n$ (nerovnost může být ostrá),
  - $(T_n^(f,a))' = T_(n-1)^(f',a)$.
]

#karticka(id: "peanuv-tvar-zbytku", druh: "veta")[
  Peanův tvar zbytku (Věta 5.1)
][
  Nechť $a in RR$, $n in NN$ a existuje vlastní $f^((n))(a)$. Potom
  $ lim_(x -> a) (f(x) - T_n^(f,a)(x)) / (x - a)^n = 0, $
  tj. $f(x) - T_n^(f,a)(x) = o((x - a)^n)$, $x -> a$.
]

#karticka(id: "lemma-aproximace-polynomu", druh: "lemma")[
  Lemma o aproximaci polynomu
][
  Nechť $Q$ je polynom, $n in NN$, $st Q <= n$, $a in RR$ a
  $ lim_(x -> a) Q(x) / (x - a)^n = 0. $
  Pak $Q$ je nulový polynom.
]

#karticka(id: "jednoznacnost-taylorova-polynomu", druh: "veta")[
  Jednoznačnost Taylorova polynomu (Věta 5.2)
][
  Nechť $a in RR$, $n in NN$, existuje vlastní $f^((n))(a)$ a $P$ je polynom,
  $st P <= n$, splňující
  $ lim_(x -> a) (f(x) - P(x)) / (x - a)^n = 0. $
  Potom $P = T_n^(f,a)$.
]

#karticka(id: "obecny-tvar-zbytku", druh: "veta")[
  Obecný tvar zbytku Taylorova polynomu (Věta 5.3)
][
  Nechť $n in NN$, $a < x$, $f$ má v každém bodě $[a, x]$ vlastní derivaci řádu
  $n + 1$ a $phi$ je spojitá na $[a, x]$ s vlastní nenulovou derivací v každém
  bodě $(a, x)$. Pak existuje $xi in (a, x)$ takové, že
  $ f(x) - T_n^(f,a)(x) = 1/(n!) dot (phi(x) - phi(a)) / (phi'(xi))
    dot f^((n+1))(xi) (x - xi)^n. $
  (Obdobně pro $x < a$.)
]

#karticka(id: "lagrangeuv-tvar-zbytku", druh: "veta")[
  Lagrangeův tvar zbytku (Věta 5.4)
][
  Nechť $n in NN$, $a < x$ a $f$ má v každém bodě $[a, x]$ vlastní derivaci
  řádu $n + 1$. Potom existuje $xi in (a, x)$ takové, že
  $ f(x) - T_n^(f,a)(x) = 1/((n+1)!) f^((n+1))(xi) (x - a)^(n+1). $
]

#karticka(id: "cauchyuv-tvar-zbytku", druh: "veta")[
  Cauchyův tvar zbytku (Věta 5.5)
][
  Nechť $n in NN$, $a < x$ a $f$ má v každém bodě $[a, x]$ vlastní derivaci
  řádu $n + 1$. Potom existuje $xi in (a, x)$ takové, že
  $ f(x) - T_n^(f,a)(x) = 1/(n!) f^((n+1))(xi) (x - xi)^n (x - a). $
]

#karticka(id: "male-o", druh: "definice")[
  Definice symbolu „malé o“
][
  Nechť $a in RR^*$. Funkce $f$ je v bodě $a$ malé o od $g$, píšeme
  $f(x) = o(g(x))$, $x -> a$, jestliže
  $ lim_(x -> a) f(x) / g(x) = 0. $
]

#karticka(id: "velke-o", druh: "definice")[
  Definice symbolu „velké O“
][
  Nechť $a in RR^*$. Funkce $f$ je v bodě $a$ velké O od $g$, píšeme
  $f(x) = O(g(x))$, $x -> a$, jestliže existují $C > 0$ a $delta > 0$ taková, že
  $ forall x in P(a, delta): abs(f(x)) <= C abs(g(x)). $
]

#karticka(id: "aritmetika-maleho-o", druh: "veta")[
  Aritmetika malého o (Věta 5.6)
][
  Nechť $a in RR^*$, vše pro $x -> a$.
  + $f_1 = o(g)$, $f_2 = o(g)$ $=>$ $f_1 + f_2 = o(g)$.
  + $f_1 = o(g_1)$, $f_2 = o(g_2)$ $=>$ $f_1 f_2 = o(g_1 g_2)$.
  + $f_1 = o(g_1)$, $f_2$ nenulová na prstencovém okolí $a$ $=>$
    $f_1 f_2 = o(g_1 f_2)$.
  + $f = o(g_1)$ a $lim g_1 / g_2$ je vlastní $=>$ $f = o(g_2)$.
  + $f = o(g)$ a $h$ omezená na prstencovém okolí $a$ $=>$ $h f = o(g)$.
  + $a in RR$, $m <= n$, $f = o((x - a)^n)$ $=>$ $f = o((x - a)^m)$.
]

#karticka(id: "male-o-skladani", druh: "veta")[
  Malé o a skládání (Věta 5.7)
][
  Nechť $a, b in RR^*$, $f(y) = o(g(y))$, $y -> b$, $lim_(x -> a) phi(x) = b$
  a existuje $delta > 0$ takové, že $phi(x) != b$ pro všechna $x in P(a, delta)$.
  Potom $f(phi(x)) = o(g(phi(x)))$, $x -> a$.
]

#karticka(id: "taylorovy-polynomy-elementarnich-funkci", druh: "veta")[
  Taylorovy polynomy elementárních funkcí v bodě 0 (Věta 5.8)
][
  Pro $n in NN$ a $alpha in RR$:
  $ T_n^(exp,0)(x) &= sum_(k=0)^n x^k / (k!) \
    T_(2n+1)^(sin,0)(x) &= sum_(k=0)^n (-1)^k / ((2k+1)!) x^(2k+1) \
    T_(2n)^(cos,0)(x) &= sum_(k=0)^n (-1)^k / ((2k)!) x^(2k) \
    T_(n+1)^(log(1+x),0)(x) &= sum_(k=0)^n (-1)^k / (k+1) x^(k+1) \
    T_(2n+1)^(log sqrt((1+x)/(1-x)),0)(x) &= sum_(k=0)^n x^(2k+1) / (2k+1) \
    T_(2n+1)^(arctg,0)(x) &= sum_(k=0)^n (-1)^k / (2k+1) x^(2k+1) \
    T_n^((1+x)^alpha,0)(x) &= sum_(k=0)^n binom(alpha, k) x^k. $
]
