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
#let Bern = math.op("Bern")
#let Bin = math.op("Bin")
#let Pois = math.op("Pois")
#let Unif = math.op("Unif")
#let Expo = math.op("Expo")
#let Gam = math.op("Gamma")

// ===== 9. Podmíněná střední hodnota =====

#karticka(id: "podminena-stredni-hodnota-jev", druh: "definice")[
  Definice podmíněné střední hodnoty za podmínky jevu
][
  Nechť $A$ je jev s $P(A) > 0$. Pro diskrétní $Y$ je
  $ Ev(Y|A) = sum_y y P(Y = y|A), $
  pro spojitou $Y$ s podmíněnou hustotou $f(y|A)$ je
  $ Ev(Y|A) = integral_(-oo)^oo y f(y|A) dif y. $
  Je to *číslo*.
]

#karticka(id: "zakon-uplne-stredni-hodnoty", druh: "veta")[
  Zákon úplné střední hodnoty
][
  Zákon úplné střední hodnoty (law of total expectation): nechť $A_1, ..., A_n$
  je rozklad prostoru elementárních jevů, $P(A_i) > 0$ pro všechna $i$, a $Y$ je
  náhodná veličina. Pak
  $ Ev(Y) = sum_(i = 1)^n Ev(Y|A_i) P(A_i). $
]

#karticka(id: "analyza-prvniho-kroku-stredni-hodnota", druh: "postup")[
  Jak spočítat střední dobu čekání na vzor (například OP nebo OO v hodech
  mincí, O = orel, P = panna)?
][
  Analýzou prvního kroku se zákonem úplné střední hodnoty: podmínit výsledkem
  prvního (nebo několika prvních) hodů a sestavit rovnice pro střední doby
  z jednotlivých stavů.

  Pro férovou minci vyjde střední počet hodů do OP 4 a do OO 6. Při čekání na
  OP nás po prvním O další O nevrací zpět, kdežto u OO nás P po O vrací na
  začátek. Pro $e = Ev(W_"OO")$ podmíněním prvními hody (P; OO; OP):
  $ e = 1/2 (1 + e) + 1/4 dot 2 + 1/4 (2 + e), quad "tedy" quad e = 6. $
]

#karticka(id: "podminena-stredni-hodnota-velicina", druh: "definice")[
  Definice podmíněné střední hodnoty za podmínky náhodné veličiny
][
  Nechť $g(x) = Ev(Y|X = x)$. Pak podmíněná střední hodnota $Y$ za podmínky $X$
  (conditional expectation given an r.v.) je náhodná veličina
  $ Ev(Y|X) = g(X). $
  Pozor: $Ev(Y|X = x)$ je číslo, kdežto $Ev(Y|X)$ je náhodná veličina (funkce
  $X$). Nejdřív se spočítá funkce $g(x)$ a teprve pak se dosadí $X$; nejde
  o „#box($Ev(Y|X = X) = Ev(Y)$)“. Například pro $g(x) = x^2$ je
  $Ev(Y|X) = X^2$.
]

#karticka(id: "vlastnosti-podminene-stredni-hodnoty", druh: "veta")[
  Základní vlastnosti podmíněné střední hodnoty $Ev(Y|X)$
][
  - *Vypuštění nezávislého* (dropping what's independent): jsou-li $X$ a $Y$
    nezávislé, pak $Ev(Y|X) = Ev(Y)$.
  - *Vytknutí známého* (taking out what's known): pro každou funkci $h$ je
    #box($Ev(h(X) Y|X) = h(X) Ev(Y|X)$).
  - *Linearita*: $Ev(Y_1 + Y_2|X) = Ev(Y_1|X) + Ev(Y_2|X)$.
]

#karticka(id: "linearita-jen-vlevo", druh: "postup")[
  Platí $Ev(Y|X_1 + X_2) = Ev(Y|X_1) + Ev(Y|X_2)$? Jaká je častá chyba?
][
  Neplatí. Linearita podmíněné střední hodnoty platí jen vlevo od svislice,
  $ Ev(Y_1 + Y_2|X) = Ev(Y_1|X) + Ev(Y_2|X), $
  ale podmínku takto rozdělit nelze. Například pro $Y = 1$ je levá strana 1
  a pravá 2.
]

#karticka(id: "adamuv-zakon", druh: "veta")[
  Adamův zákon (zákon iterované střední hodnoty)
][
  Pro libovolné náhodné veličiny $X$ a $Y$ platí (Adam's law, law of iterated
  expectation, tower property)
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
  s nejmenší střední kvadratickou chybou $Ev((Y - g(X))^2)$.
]

#karticka(id: "geometricka-interpretace", druh: "tvrzeni")[
  Geometrický výklad podmíněné střední hodnoty, Adamova a Evina zákona
][
  Na prostoru náhodných veličin s konečným rozptylem je skalární součin
  $chevron.l U, V chevron.r = Ev(U V)$.
  - $Ev(Y|X)$ je projekce $Y$ na podprostor funkcí $X$ (minimalizuje
    $Ev((Y - g(X))^2)$).
  - $Ev(Y)$ je projekce $Y$ na konstanty (minimalizuje $Ev((Y - c)^2)$).
    Adamův zákon: projekce na konstanty přímo a přes $Ev(Y|X)$ dají totéž.
  - Evin zákon je Pythagorova věta pro ortogonální rozklad
    $Y = (Y - Ev(Y|X)) + Ev(Y|X)$:
    $ Var(Y) = Var(Y - Ev(Y|X)) + Var(Ev(Y|X)). $
]

#karticka(id: "linearni-regrese", druh: "tvrzeni")[
  Koeficienty lineární regrese z podmíněné střední hodnoty
][
  Je-li $Ev(Y|X) = a + b X$ a $Var(X) > 0$, pak
  $ b = Cov(X, Y) / Var(X), quad a = Ev(Y) - b Ev(X). $
  Odvození: z Adamova zákona $Ev(Y) = a + b Ev(X)$ a z projekční interpretace
  ($Y - Ev(Y|X)$ je nekorelovaná s $X$) $Cov(X, Y) = b Var(X)$.
]

#karticka(id: "paradox-dvou-obalek", druh: "postup")[
  Kde je chyba v paradoxu dvou obálek?
][
  V jedné obálce je dvakrát víc peněz než ve druhé; $X$ a $Y$ jsou částky
  v levé a pravé obálce (obálky neotevíráme). Chybná úvaha: „$Y$ je $2X$ nebo
  $X\/2$, obojí s pravděpodobností $1\/2$, tedy
  #box($Ev(Y) = Ev(2X) dot 1\/2 + Ev(X\/2) dot 1\/2 = (5\/4) Ev(X)$), proto je
  výhodné vyměnit.“

  Chyba: #box($Ev(Y|Y = 2X) = Ev(2X|Y = 2X)$), ale podmínku $Y = 2X$ nelze
  vynechat a psát $Ev(2X)$, protože $X$ není nezávislé na jevu $Y = 2X$ (za
  této podmínky je $X$ ta menší částka). Ze symetrie mají $X$ a $Y$ stejné
  rozdělení, takže $Ev(X) = Ev(Y)$.
]

#karticka(id: "tajemna-cena", druh: "postup")[
  Tajemná cena (mystery prize): hodnota ceny je $V sim Unif(0, 1)$, nabídka $b$
  je přijata, právě když $b >= 2V\/3$, a pak je zisk $V - b$ (jinak 0). Jaká
  nabídka maximalizuje střední zisk a jaké poučení z příkladu plyne?
][
  Pro $b < 2\/3$ je zisk $W$ v průměru
  $ Ev(W) = (Ev(V|V <= 3b\/2) - b) P(V <= 3b\/2) = ((3 b)/4 - b) (3 b)/2
    = -(3 b^2)/8, $
  pro $b >= 2\/3$ je $Ev(W) = 1\/2 - b < 0$. Optimální nabídka je $b = 0$
  (nehrát).

  Poučení: podmínit veškerou informací. Přijetí nabídky prozrazuje, že cena je
  nízká; chybou je použít $Ev(V) = 1\/2$ místo $Ev(V|V <= 3b\/2) = 3b\/4$.
  Souvisí to s prokletím vítěze (winner's curse).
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

#karticka(id: "e-z-za-podminky-z2", druh: "tvrzeni")[
  Čemu se rovnají $Ev(Z|Z^2)$ a $Var(Z|Z^2)$ pro $Z sim N(0, 1)$? Co tento
  příklad ukazuje?
][
  Za podmínky $Z^2 = y$ je $Z = plus.minus sqrt(y)$, obojí se stejnou
  pravděpodobností (symetrie), proto
  $ Ev(Z|Z^2) = 0, quad Var(Z|Z^2) = Ev(Z^2|Z^2) - 0^2 = Z^2. $
  Obrácení vypuštění nezávislého neplatí: $Ev(Z|Z^2) = Ev(Z)$, ačkoli $Z$ a
  $Z^2$ jsou závislé.
]

#karticka(id: "podminena-stredni-hodnota-bvn", druh: "tvrzeni")[
  Podmíněná střední hodnota a podmíněný rozptyl ve dvourozměrném normálním
  rozdělení $(Z, W)$ se standardními normálními marginálami a korelací $rho$
][
  $ Ev(W|Z) = rho Z, quad Var(W|Z) = 1 - rho^2 $
  a symetricky $Ev(Z|W) = rho W$, $Var(Z|W) = 1 - rho^2$.

  Odvození: $Z = X$, $W = rho X + sqrt(1 - rho^2) Y$ pro i.i.d.
  $X, Y sim N(0, 1)$, vytknutí známého a vypuštění nezávislého.

  Oběma směry se násobí stejným $rho$ (nedělí se), což souvisí s regresí
  k průměru (regression toward the mean).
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

#karticka(id: "rozptyl-za-podminky-jevu-chyba", druh: "postup")[
  Platí $Var(Y) = Var(Y|A) P(A) + Var(Y|A^c) P(A^c)$? Jaká je častá chyba?
][
  Neplatí, i když to připomíná zákon úplné střední hodnoty: chybí rozptyl mezi
  skupinami. Protipříklad: $Y sim Bern(1\/2)$ a $A = {Y = 0}$; pak
  $Var(Y|A) = Var(Y|A^c) = 0$, ale $Var(Y) = 1\/4$.

  Správně podle Evina zákona s indikátorem $I$ jevu $A$:
  $ Var(Y) = Ev(Var(Y|I)) + Var(Ev(Y|I)), $
  kde $Ev(Var(Y|I))$ je právě chybný výraz.
]

#karticka(id: "nahodny-soucet", druh: "tvrzeni")[
  Střední hodnota a rozptyl náhodného součtu
][
  Nechť $N$ je nezáporná celočíselná veličina s konečnou střední hodnotou
  a rozptylem, $X_1, X_2, ...$ jsou i.i.d. se střední hodnotou $mu$ a rozptylem
  $sigma^2$, nezávislé na $N$, a
  $ S = sum_(j = 1)^N X_j $
  (random sum). Podmíněním $N$ je $Ev(S|N) = N mu$ a $Var(S|N) = N sigma^2$,
  takže podle Adamova a Evina zákona
  $ Ev(S) = mu Ev(N), quad Var(S) = sigma^2 Ev(N) + mu^2 Var(N). $
  Častá chyba: „$Ev(S) = N mu$ z linearity“ je kategoriální chyba (vlevo
  číslo, vpravo náhodná veličina); linearita platí jen pro pevný počet sčítanců.
]

#karticka(id: "adam-a-eva-postup", druh: "postup")[
  Jak spočítat střední hodnotu a rozptyl veličiny ve dvoustupňovém
  (hierarchickém) modelu?
][
  Podmínit veličinou z prvního stupně $X$ („podmiň tím, co bys chtěl vědět“):
  spočítat $Ev(Y|X)$ a $Var(Y|X)$ jako funkce $X$ a pak použít Adamův zákon
  #box($Ev(Y) = Ev(Ev(Y|X))$) a Evin zákon
  #box($Var(Y) = Ev(Var(Y|X)) + Var(Ev(Y|X))$).

  Příklady: náhodný součet, náhodný vzorek z náhodně vybraného města, Poisson
  s náhodnou intenzitou.
]

#karticka(id: "nahodne-mesto", druh: "tvrzeni")[
  Střední hodnota a rozptyl počtu nemocných $X$ v náhodném vzorku velikosti $n$
  z náhodně vybraného města, je-li podíl nemocných ve městě $Q sim Unif(0, 1)$
  a $X|Q sim Bin(n, Q)$
][
  Z $Ev(X|Q) = n Q$, $Var(X|Q) = n Q (1 - Q)$, $Ev(Q) = 1\/2$,
  $Ev(Q^2) = 1\/3$ a $Var(Q) = 1\/12$ podle Adamova a Evina zákona
  $ Ev(X) = Ev(n Q) = n / 2, $
  $ Var(X) = Ev(n Q (1 - Q)) + Var(n Q) = n / 6 + n^2 / 12. $
  Ve skutečnosti je $X$ diskrétní rovnoměrné na ${0, 1, ..., n}$ (Bayesův
  kulečník); Adamův a Evin zákon ale fungují i tam, kde rozdělení neznáme.
]

#karticka(id: "gama-poisson-adam-eva", druh: "tvrzeni")[
  Střední hodnota a rozptyl $Y$ v modelu $lambda sim Gam(r_0, b_0)$,
  $Y|lambda sim Pois(lambda t)$ pomocí Adamova a Evina zákona. Jak se liší od
  modelu s pevnou intenzitou $lambda = Ev(lambda)$?
][
  Z $Ev(Y|lambda) = Var(Y|lambda) = lambda t$, $Ev(lambda) = r_0 \/ b_0$
  a $Var(lambda) = r_0 \/ b_0^2$:
  $ Ev(Y) = (r_0 t) / b_0, quad
    Var(Y) = Ev(lambda t) + Var(lambda t) = (r_0 t) / b_0 + (r_0 t^2) / b_0^2. $
  Při pevné intenzitě $r_0 \/ b_0$ je $Y sim Pois(r_0 t \/ b_0)$ se stejnou
  střední hodnotou, ale s rozptylem jen $r_0 t \/ b_0$: nejistota o $lambda$
  přidává člen $r_0 t^2 \/ b_0^2$.
]

// ===== 10. Nerovnosti a limitní věty =====

#karticka(id: "cauchyho-schwarzova-nerovnost", druh: "veta")[
  Cauchyho–Schwarzova nerovnost
][
  Pro libovolné náhodné veličiny $X$ a $Y$ s konečnými rozptyly platí
  $ abs(Ev(X Y)) <= sqrt(Ev(X^2) Ev(Y^2)). $
  Pro centrované veličiny z ní plyne $abs(Corr(X, Y)) <= 1$.
]

#karticka(id: "existence-sdruzene-mgf", druh: "tvrzeni")[
  Plyne z existence MGF veličin $X_1$ a $X_2$ existence sdružené MGF vektoru
  $(X_1, X_2)$? Zdůvodněte.
][
  Ano, i když $X_1$ a $X_2$ nejsou nezávislé. Jsou-li MGF $X_1$ a $X_2$ konečné
  na $(-a, a)$, pak pro #box($s, t in (-a\/2, a\/2)$) podle Cauchyho–Schwarzovy
  nerovnosti
  $ Ev(e^(s X_1 + t X_2)) <= sqrt(Ev(e^(2 s X_1)) Ev(e^(2 t X_2))) < oo, $
  takže sdružená MGF je konečná ve čtverci kolem počátku.
]

#karticka(id: "metoda-druheho-momentu", druh: "tvrzeni")[
  Metoda druhého momentu
][
  Pro nezápornou veličinu $X$ s $0 < Ev(X^2) < oo$ plyne
  z Cauchyho–Schwarzovy nerovnosti aplikované na součin $X dot I(X > 0)$
  (platí $X = X I(X > 0)$)
  $ P(X > 0) >= (Ev X)^2 / Ev(X^2), quad "ekvivalentně" quad
    P(X = 0) <= Var(X) / Ev(X^2). $
  Používá se k důkazu, že počet výskytů je s velkou pravděpodobností kladný
  (second moment method).
]

#karticka(id: "metoda-druheho-momentu-indikatory", druh: "tvrzeni")[
  Horní mez pro $P(X = 0)$, je-li $X = I_1 + dots.c + I_n$ součet
  nekorelovaných indikátorů se střední hodnotou $mu = Ev(X)$
][
  $ P(X = 0) <= 1 / (mu + 1). $
  Odvození: pro $p_j = Ev(I_j)$ a $c = p_1^2 + dots.c + p_n^2$ je
  $Var(X) = mu - c$ a $Ev(X^2) = mu^2 + mu - c$, takže podle metody druhého
  momentu
  $ P(X = 0) <= (mu - c) / (mu^2 + mu - c) <= 1 / (mu + 1). $
  Obecně velká střední hodnota nezaručuje malé $P(X = 0)$; zde ano.
]

#karticka(id: "jensenova-nerovnost", druh: "veta")[
  Jensenova nerovnost
][
  Nechť $X$ je náhodná veličina. Je-li $g$ konvexní, pak
  $ Ev(g(X)) >= g(Ev(X)). $
  Je-li $g$ konkávní, pak $Ev(g(X)) <= g(Ev(X))$. Rovnost nastane, jen když
  $g(X) = a + b X$ s pravděpodobností 1 pro nějaké konstanty $a$, $b$; pro ryze
  konvexní (konkávní) $g$ tedy jen pro $X$ konstantní s pravděpodobností 1.

  Příklady: $Ev(X^2) >= (Ev X)^2$, $Ev abs(X) >= abs(Ev X)$,
  $Ev(1\/X) >= 1 \/ Ev(X)$ a $Ev(log X) <= log Ev(X)$ pro kladné $X$.
  Výběrová směrodatná odchylka v průměru podhodnocuje $sigma$:
  #box($Ev(S_n) = Ev(sqrt(S_n^2)) <= sqrt(Ev(S_n^2)) = sigma$).
]

#karticka(id: "entropie-maximum", druh: "tvrzeni")[
  Které rozdělení na $n$ hodnotách má největší entropii a jak to dokázat?
][
  Entropie (entropy) diskrétní $X$ s hodnotami $a_1, ..., a_n$ a kladnými
  pravděpodobnostmi $p_1, ..., p_n$ je
  $ H(X) = sum_(j = 1)^n p_j log_2 (1 / p_j). $
  Největší je pro rovnoměrné rozdělení, kde $H(X) = log_2 n$. Důkaz: pro $Y$
  s hodnotami $1 \/ p_j$ s pravděpodobnostmi $p_j$ je $Ev(Y) = n$ a podle
  Jensenovy nerovnosti
  $ H(X) = Ev(log_2 Y) <= log_2 Ev(Y) = log_2 n. $
]

#karticka(id: "kl-divergence", druh: "tvrzeni")[
  Kullbackova–Leiblerova divergence a její nezápornost
][
  Pro pravděpodobnostní vektory $bold(p) = (p_1, ..., p_n)$ a
  $bold(r) = (r_1, ..., r_n)$ s kladnými složkami je KL divergence
  (Kullback-Leibler divergence)
  $ D(bold(p), bold(r)) = sum_(j = 1)^n p_j log_2 (1 / r_j)
    - sum_(j = 1)^n p_j log_2 (1 / p_j). $
  Platí $D(bold(p), bold(r)) >= 0$ s rovností jen pro $bold(p) = bold(r)$.
  Důkaz: pro $Y$ s hodnotami $r_j \/ p_j$ s pravděpodobnostmi $p_j$ je
  $Ev(Y) = 1$ a podle Jensenovy nerovnosti
  $ D(bold(p), bold(r)) = -Ev(log_2 Y) >= -log_2 Ev(Y) = 0. $
  Důsledek: při skórování logaritmem pravděpodobnosti se vyplatí uvádět své
  skutečné pravděpodobnosti.
]

#karticka(id: "markovova-nerovnost", druh: "veta")[
  Markovova nerovnost
][
  Pro libovolnou náhodnou veličinu $X$ a konstantu $a > 0$ platí
  $ P(abs(X) >= a) <= (Ev abs(X)) / a. $
  Důkaz: $a I(abs(X) >= a) <= abs(X)$ a vzít střední hodnotu.
]

#karticka(id: "cebysevova-nerovnost", druh: "veta")[
  Čebyševova nerovnost
][
  Má-li $X$ střední hodnotu $mu$ a rozptyl $sigma^2$, pak pro každé $a > 0$
  $ P(abs(X - mu) >= a) <= sigma^2 / a^2. $
  Ekvivalentně $P(abs(X - mu) >= c sigma) <= 1 \/ c^2$ pro $c > 0$. Důkaz:
  Markovova nerovnost pro $(X - mu)^2$.
]

#karticka(id: "chernoffova-nerovnost", druh: "veta")[
  Chernoffova nerovnost
][
  Pro libovolnou náhodnou veličinu $X$ a konstanty $a > 0$ a $t > 0$ platí
  $ P(X >= a) <= Ev(e^(t X)) / e^(t a). $
  Důkaz: Markovova nerovnost pro $e^(t X)$. Volbou $t$ lze mez optimalizovat;
  často dává mnohem lepší mez než Čebyšev.
]

#karticka(id: "porovnani-mezi-normalni", druh: "postup")[
  Jaké horní meze dávají Markovova, Čebyševova a Chernoffova nerovnost pro
  $P(abs(Z) > 3)$, kde $Z sim N(0, 1)$, a jak se mají ke skutečné hodnotě?
][
  - Markov: $P(abs(Z) > 3) <= Ev abs(Z) \/ 3 = sqrt(2 \/ pi) \/ 3 approx 0.27$.
  - Čebyšev: $P(abs(Z) > 3) <= 1 \/ 9 approx 0.11$.
  - Chernoff se symetrií: $P(abs(Z) > 3) <= 2 e^(-3 t + t^2 \/ 2)$, minimum
    pro $t = 3$ dává $2 e^(-9 \/ 2) approx 0.022$.

  Skutečná hodnota je $2 Phi(-3) approx 0.003$. Všechny meze platí, Chernoffova
  je zdaleka nejlepší. Mez není aproximace: tvrdit, že
  $P(abs(Z) > 3) approx 0.27$, by byla chyba asi stonásobná.
]

#karticka(id: "volba-nerovnosti", druh: "postup")[
  Které nerovnosti použít pro meze středních hodnot a které pro meze
  pravděpodobností chvostů?
][
  - Meze pro *střední hodnoty*: Cauchyho–Schwarzova (součin veličin) a
    Jensenova (nelineární funkce veličiny).
  - Meze pro *pravděpodobnosti chvostů*: Markovova (stačí $Ev abs(X)$),
    Čebyševova (potřebuje rozptyl), Chernoffova (potřebuje MGF, obvykle
    nejtěsnější).
]

#karticka(id: "silny-zakon-velkych-cisel", druh: "veta")[
  Silný zákon velkých čísel
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. s konečnou střední hodnotou $mu$ a
  #box($macron(X)_n = (X_1 + dots.c + X_n) \/ n$). Pak výběrový průměr konverguje
  k $mu$ s pravděpodobností 1 (strong law of large numbers):
  $ P(macron(X)_n -> mu) = 1. $
]

#karticka(id: "slaby-zakon-velkych-cisel", druh: "veta")[
  Slabý zákon velkých čísel
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. s konečnou střední hodnotou $mu$ a konečným
  rozptylem $sigma^2$ a #box($macron(X)_n = (X_1 + dots.c + X_n) \/ n$). Pak pro
  každé $epsilon > 0$ (weak law of large numbers)
  $ P(abs(macron(X)_n - mu) > epsilon) -> 0 quad "pro" n -> oo, $
  tj. $macron(X)_n$ konverguje k $mu$ v pravděpodobnosti (convergence in
  probability). Důkaz: Čebyševova nerovnost, $Var(macron(X)_n) = sigma^2 \/ n$.
]

#karticka(id: "zakon-velkych-cisel-omyl", druh: "postup")[
  Musí po dlouhé sérii orlů při hodech férovou mincí častěji padat panna, aby
  platil zákon velkých čísel? Jaká je častá chyba?
][
  Nemusí, mince nemá paměť. Častá chyba (omyl hráče) je myslet si, že po sérii
  neúspěchů je úspěch „na řadě“, aby se průměr vyrovnal. Zákon velkých čísel
  nefunguje tak, že by budoucí pokusy kompenzovaly minulé; minulé odchylky se
  jen „rozředí“ v rostoucím počtu pokusů (swamping).
]

#karticka(id: "monte-carlo-integrace", druh: "postup")[
  Jak simulací přibližně spočítat integrál funkce $f$ s $0 <= f(x) <= c$ na
  intervalu $[a, b]$ a proč to funguje?
][
  Integrace metodou Monte Carlo (Monte Carlo integration): vygenerovat i.i.d.
  body $(X_j, Y_j)$ rovnoměrně v obdélníku $[a, b] times [0, c]$ a nechť $I_j$
  je indikátor, že bod leží pod grafem $f$. Pak
  $ integral_a^b f(x) dif x approx c (b - a) dot 1 / n sum_(j = 1)^n I_j. $
  Funguje to podle silného zákona velkých čísel: $I_j$ jsou i.i.d. Bernoulliho
  s pravděpodobností úspěchu rovnou podílu plochy pod grafem a plochy
  obdélníku, takže odhad s pravděpodobností 1 konverguje k integrálu.
]

#karticka(id: "empiricka-distribucni-funkce", druh: "tvrzeni")[
  Empirická distribuční funkce a její konvergence
][
  Pro i.i.d. $X_1, ..., X_n$ s distribuční funkcí $F$ je empirická distribuční
  funkce (empirical CDF)
  $ hat(F)_n (x) = 1 / n sum_(j = 1)^n I(X_j <= x). $
  Pro každé $x$ je $n hat(F)_n (x) sim Bin(n, F(x))$ a podle silného zákona
  velkých čísel $hat(F)_n (x) -> F(x)$ s pravděpodobností 1.
]

#karticka(id: "centralni-limitni-veta", druh: "veta")[
  Centrální limitní věta
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. s konečnou střední hodnotou $mu$ a konečným
  rozptylem $sigma^2 > 0$ a #box($macron(X)_n = (X_1 + dots.c + X_n) \/ n$). Pak pro
  $n -> oo$ (central limit theorem, CLT)
  $ sqrt(n) ((macron(X)_n - mu) / sigma) -> N(0, 1) quad "v distribuci", $
  tj. distribuční funkce levé strany konverguje k $Phi$.
]

#karticka(id: "clv-aproximace", druh: "dusledek")[
  Aproximační tvar centrální limitní věty
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. se střední hodnotou $mu$ a rozptylem
  $sigma^2$ a #box($macron(X)_n = (X_1 + dots.c + X_n) \/ n$). Pro velké $n$ má
  přibližně
  $ macron(X)_n limits(sim)^dot N(mu, sigma^2 / n), quad
    X_1 + dots.c + X_n limits(sim)^dot N(n mu, n sigma^2). $
  Pro velká $n$ lze proto normálně aproximovat
  - $Bin(n, p)$ (součet $n$ i.i.d. $Bern(p)$) rozdělením $N(n p, n p (1 - p))$,
  - $Pois(n)$ (součet $n$ i.i.d. $Pois(1)$) rozdělením $N(n, n)$,
  - $Gam(n, lambda)$ (součet $n$ i.i.d. $Expo(lambda)$) rozdělením
    $N(n \/ lambda, n \/ lambda^2)$.
]

#karticka(id: "oprava-na-spojitost", druh: "postup")[
  Jak aproximovat $P(Y = k)$ normálním rozdělením pro celočíselnou $Y$
  (například binomickou)?
][
  Opravou na spojitost (continuity correction): nahradit $P(Y = k)$
  pravděpodobností #box($P(k - 1\/2 < Y < k + 1\/2)$) a tu aproximovat. Pro
  $Y sim Bin(n, p)$:
  $ P(Y = k) approx Phi((k + 1/2 - n p) / sqrt(n p (1 - p)))
    - Phi((k - 1/2 - n p) / sqrt(n p (1 - p))). $
  Normální aproximace binomického rozdělení je dobrá pro velké $n$ a $p$
  blízko $1\/2$; pro malé $p$ je lepší Poissonova.
]

#karticka(id: "volatilni-akcie", druh: "postup")[
  Volatilní akcie: cena každý den nezávisle stoupne o 70 % nebo klesne o 50 %,
  obojí s pravděpodobností $1\/2$, a $Y_0 = 100$. Co se děje s $Ev(Y_n)$ a co
  s $Y_n$ pro $n -> oo$?
][
  Z $Ev(Y_(n + 1)|Y_n) = 1.1 Y_n$ podle Adamova zákona $Ev(Y_n) = 100 dot 1.1^n -> oo$.

  Pro počet růstů $U_n sim Bin(n, 1\/2)$ je
  $ Y_n = Y_0 dot 0.5^(n - U_n) dot 1.7^(U_n) = Y_0 (3.4^(U_n \/ n) / 2)^n. $
  Podle silného zákona velkých čísel $U_n \/ n -> 1\/2$, tedy
  $3.4^(U_n \/ n) -> sqrt(3.4) < 2$ a $Y_n -> 0$ s pravděpodobností 1.
  Střední hodnotu táhnou nahoru nepatrné pravděpodobnosti obřích zisků.
]

#karticka(id: "cauchy-bez-limitnich-vet", druh: "postup")[
  Proč pro i.i.d. Cauchyho veličiny neplatí zákon velkých čísel ani centrální
  limitní věta?
][
  Obě věty předpokládají konečnou střední hodnotu (centrální limitní věta
  i konečný rozptyl), ale Cauchyho rozdělení nemá střední hodnotu ani rozptyl.
  Výběrový průměr $n$ i.i.d. Cauchyho veličin má pro každé $n$ opět Cauchyho
  rozdělení: nekonverguje ke konstantě ani se neblíží normálnímu rozdělení.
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
  $ S_n^2 = 1 / (n - 1) sum_(j = 1)^n (X_j - macron(X)_n)^2 $
  platí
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
  $(macron(X)_n - mu) \/ (S_n \/ sqrt(n)) sim t_(n - 1)$, kde $S_n$ je výběrová
  směrodatná odchylka.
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
