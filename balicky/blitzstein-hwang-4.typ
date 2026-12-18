#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 4: Vícerozměrné veličiny a transformace (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 7–8: sdružená rozdělení, transformace.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly, $q = 1 - p$.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Var = math.op("Var")
#let SD = math.op("SD")
#let Cov = math.op("Cov")
#let Corr = math.op("Corr")
#let Bin = math.op("Bin")
#let NBin = math.op("NBin")
#let HGeom = math.op("HGeom")
#let Pois = math.op("Pois")
#let Unif = math.op("Unif")
#let Expo = math.op("Expo")
#let Gam = math.op("Gamma")
#let BetaR = math.op("Beta")
#let Mult = math.op("Mult")

// ===== 7. Sdružená rozdělení =====

#karticka(id: "sdruzena-cdf", druh: "definice")[
  Definice sdružené distribuční funkce
][
  Sdružená distribuční funkce (joint CDF) náhodných veličin $X$ a $Y$ je funkce
  $ F_(X, Y)(x, y) = P(X <= x, Y <= y). $
  Pro $n$ veličin analogicky
  $F(x_1, ..., x_n) = P(X_1 <= x_1, ..., X_n <= x_n)$.
]

#karticka(id: "sdruzena-pmf", druh: "definice")[
  Definice sdružené pravděpodobnostní funkce
][
  Sdružená pravděpodobnostní funkce (joint PMF) diskrétních veličin $X$ a $Y$ je
  funkce
  $ p_(X, Y)(x, y) = P(X = x, Y = y). $
  Je nezáporná, součet přes všechna $x$, $y$ je 1 a
  $ P((X, Y) in A) = sum_((x, y) in A) P(X = x, Y = y). $
]

#karticka(id: "marginalni-pmf", druh: "definice")[
  Definice marginální pravděpodobnostní funkce
][
  Pro diskrétní $X$ a $Y$ je marginální pravděpodobnostní funkce (marginal PMF)
  $X$
  $ P(X = x) = sum_y P(X = x, Y = y). $
  Sčítání přes $y$ se nazývá marginalizace.
]

#karticka(id: "podminena-pmf", druh: "definice")[
  Definice podmíněné pravděpodobnostní funkce $Y$ za podmínky $X = x$
][
  Pro diskrétní $X$ a $Y$ a $x$ s $P(X = x) > 0$ je podmíněná pravděpodobnostní
  funkce (conditional PMF) $Y$ za podmínky $X = x$
  $ P(Y = y|X = x) = P(X = x, Y = y) / P(X = x). $
  Je to sdružená pravděpodobnostní funkce pro pevné $x$, renormalizovaná tak,
  aby součet byl 1.
]

#karticka(id: "nezavislost-diskretnich-velicin", druh: "definice")[
  Nezávislost diskrétních veličin pomocí sdružené pravděpodobnostní funkce
][
  Diskrétní $X$ a $Y$ jsou nezávislé, právě když pro všechna $x$ a $y$
  $ P(X = x, Y = y) = P(X = x) P(Y = y), $
  ekvivalentně $P(Y = y|X = x) = P(Y = y)$ pro všechna $y$ a všechna $x$
  s $P(X = x) > 0$.
]

#karticka(id: "slepice-a-vejce", druh: "veta")[
  Příběh slepice a vajec: rozdělení počtu vylíhnutých a nevylíhnutých vajec a
  jejich (ne)závislost
][
  Slepice snese $N sim Pois(lambda)$ vajec, každé se nezávisle vylíhne
  s pravděpodobností $p$ (#box[chicken-egg]). Nechť $X$ je počet vylíhnutých a
  $Y = N - X$ počet nevylíhnutých vajec. Pak
  $ X sim Pois(lambda p), quad Y sim Pois(lambda q) $
  a $X$, $Y$ jsou *nezávislé*. (Kdyby bylo $N$ pevné, závislé by byly.)
]

#karticka(id: "dosazeni-do-podminky", druh: "postup")[
  Kde je chyba v úvaze
  „$P(X = x|N = n) = P(X = x|X + Y = n) = P(X = x|Y = n - x)$“
  v příběhu slepice a vajec?
][
  V $P(X = x|N = n)$ nepodmiňujeme jevem $X = x$, takže za $X$ napravo od
  svislé čáry nesmíme dosadit $x$. Ve skutečnosti je $P(X = x|N = n)$
  pravděpodobnostní funkce $Bin(n, p)$, kdežto $P(X = x|Y = n - x) = P(X = x)$
  je pravděpodobnostní funkce $Pois(lambda p)$ (z nezávislosti).

  Ponaučení: pečlivě rozlišovat $X$ a $x$ a levou a pravou stranu podmínky.
]

#karticka(id: "sdruzena-hustota", druh: "definice")[
  Definice sdružené hustoty
][
  Jsou-li $X$ a $Y$ spojité se sdruženou distribuční funkcí $F_(X, Y)$, je jejich
  sdružená hustota (joint PDF)
  $ f_(X, Y)(x, y) = (partial^2) / (partial x partial y) F_(X, Y)(x, y). $
  Je nezáporná, integruje se na 1 a
  $ P((X, Y) in A) = integral.double_A f_(X, Y)(x, y) dif x dif y. $
]

#karticka(id: "marginalni-hustota", druh: "definice")[
  Definice marginální hustoty
][
  Pro spojité $X$ a $Y$ se sdruženou hustotou $f_(X, Y)$ je marginální hustota
  (marginal PDF) $X$
  $ f_X (x) = integral_(-oo)^oo f_(X, Y)(x, y) dif y. $
]

#karticka(id: "podminena-hustota", druh: "definice")[
  Definice podmíněné hustoty
][
  Pro spojité $X$ a $Y$ se sdruženou hustotou $f_(X, Y)$ je podmíněná hustota
  (conditional PDF) $Y$ za podmínky $X = x$
  $ f_(Y|X)(y|x) = (f_(X, Y)(x, y)) / (f_X (x)) $
  pro všechna $x$ s $f_X (x) > 0$. Podmiňujeme jevem s pravděpodobností 0, což
  dává smysl jako limita podmínění $X in (x - epsilon, x + epsilon)$.
]

#karticka(id: "spojita-bayesova-veta-a-lotp", druh: "veta")[
  Spojitá Bayesova věta a věta o úplné pravděpodobnosti
][
  Pro spojité $X$ a $Y$ platí
  $ f_(Y|X)(y|x) = (f_(X|Y)(x|y) f_Y (y)) / (f_X (x)) quad "pro" f_X (x) > 0, $
  $ f_X (x) = integral_(-oo)^oo f_(X|Y)(x|y) f_Y (y) dif y. $
  Analogické vzorce platí i pro kombinaci diskrétní a spojité veličiny
  (hybridní případ).
]

#karticka(id: "nezavislost-spojitych-velicin", druh: "definice")[
  Nezávislost spojitých veličin pomocí sdružené hustoty
][
  Spojité $X$ a $Y$ jsou nezávislé, právě když pro všechna $x$ a $y$
  $ f_(X, Y)(x, y) = f_X (x) f_Y (y), $
  ekvivalentně $f_(Y|X)(y|x) = f_Y (y)$ pro všechna $y$ a všechna $x$ s
  $f_X (x) > 0$.
]

#karticka(id: "faktorizace-hustoty", druh: "tvrzeni")[
  Kritérium nezávislosti pomocí rozkladu sdružené hustoty na součin
][
  Lze-li sdruženou hustotu zapsat jako
  $f_(X, Y)(x, y) = g(x) h(y)$ pro všechna $x$, $y$, kde $g$, $h$ jsou nezáporné,
  pak jsou $X$ a $Y$ nezávislé. Je-li navíc $g$ nebo $h$ hustota, je hustotou
  i druhá funkce a jde o marginální hustoty.

  Pozor: rozklad musí platit pro _všechna_ $x$, $y$, tedy i nosič musí být
  „obdélník“. Například hustota konstantní na kruhu dá závislé veličiny.
]

#karticka(id: "lotus-2d", druh: "veta")[
  Dvourozměrný LOTUS
][
  Je-li $g: RR^2 -> RR$, pak pro diskrétní $X$, $Y$
  $ Ev(g(X, Y)) = sum_x sum_y g(x, y) P(X = x, Y = y) $
  a pro spojité $X$, $Y$ se sdruženou hustotou
  $ Ev(g(X, Y)) = integral_(-oo)^oo integral_(-oo)^oo g(x, y) f_(X, Y)(x, y)
    dif x dif y. $
]

#karticka(id: "kovariance", druh: "definice")[
  Definice kovariance
][
  Kovariance (covariance) náhodných veličin $X$ a $Y$ je
  $ Cov(X, Y) = Ev((X - Ev X)(Y - Ev Y)) = Ev(X Y) - Ev(X) Ev(Y). $
  Je-li $Cov(X, Y) = 0$, jsou veličiny *nekorelované* (uncorrelated).
]

#karticka(id: "nezavisle-jsou-nekorelovane", druh: "veta")[
  Vztah nezávislosti a nekorelovanosti
][
  Jsou-li $X$ a $Y$ nezávislé, pak jsou nekorelované (protože
  $Ev(X Y) = Ev(X) Ev(Y)$).

  Opak neplatí: pro $X sim N(0, 1)$ a $Y = X^2$ je $Cov(X, Y) = Ev(X^3) = 0$,
  ale $Y$ je funkcí $X$. Kovariance měří jen _lineární_ závislost.
]

#karticka(id: "vlastnosti-kovariance", druh: "tvrzeni")[
  Vlastnosti kovariance
][
  - $Cov(X, X) = Var(X)$, $Cov(X, Y) = Cov(Y, X)$,
  - $Cov(X, c) = 0$ pro konstantu $c$,
  - $Cov(a X, Y) = a Cov(X, Y)$,
  - $Cov(X + Y, Z) = Cov(X, Z) + Cov(Y, Z)$,
  - $Cov(X + Y, Z + W) = Cov(X, Z) + Cov(X, W) + Cov(Y, Z) + Cov(Y, W)$
    (bilinearita),
  - $Var(X + Y) = Var(X) + Var(Y) + 2 Cov(X, Y)$,
  - $Var(X_1 + dots.c + X_n) = sum_i Var(X_i) + 2 sum_(i < j) Cov(X_i, X_j)$.
]

#karticka(id: "rozptyl-rozdilu", druh: "postup")[
  Čemu se rovná $Var(X - Y)$ pro nezávislé $X$, $Y$ a obecně? Jaká je častá
  chyba?
][
  Pro nezávislé $X$ a $Y$
  $ Var(X - Y) = Var(X) + Var(-Y) = Var(X) + Var(Y), $
  obecně $Var(X - Y) = Var(X) + Var(Y) - 2 Cov(X, Y)$.

  Chyba: „$Var(X - Y) = Var(X) - Var(Y)$“. Rozdíl rozptylů může vyjít
  záporný, rozptyl nikdy.
]

#karticka(id: "rozptyl-souctu-indikatoru", druh: "postup")[
  Jak spočítat rozptyl počtu výskytů $X = I_1 + dots.c + I_n$?
][
  Nechť $I_j$ je indikátor jevu $A_j$ a $p_j = P(A_j)$. Pak
  $ Var(X) = sum_j Var(I_j) + 2 sum_(i < j) Cov(I_i, I_j), $
  kde $Var(I_j) = p_j (1 - p_j)$ a $Cov(I_i, I_j) = P(A_i inter A_j) - p_i p_j$.
  Často pomůže symetrie: všechny $Var(I_j)$ jsou stejné a všechny kovariance také,
  pak
  $ Var(X) = n Var(I_1) + 2 binom(n, 2) Cov(I_1, I_2). $
]

#karticka(id: "rozptyl-hypergeometrickeho", druh: "tvrzeni")[
  Rozptyl hypergeometrického rozdělení a jeho odvození pomocí indikátorů
][
  Pro $X sim HGeom(w, b, n)$, $N = w + b$ a $p = w \/ N$ je
  $ Var(X) = (N - n) / (N - 1) n p (1 - p). $
  Odvození: $X = I_1 + dots.c + I_n$, kde $I_j$ indikuje, že $j$-tá vytažená
  koule je bílá. Ze symetrie
  $ Var(X) = n p (1 - p) + 2 binom(n, 2) (w / N dot (w - 1) / (N - 1) - p^2). $
  Faktor $(N - n) \/ (N - 1)$ je korekce pro konečný soubor (finite population
  correction); oproti binomickému rozdělení táhneme bez vracení.
]

#karticka(id: "korelace", druh: "definice")[
  Definice korelace
][
  Korelace (correlation) náhodných veličin $X$ a $Y$ je
  $ Corr(X, Y) = (Cov(X, Y)) / sqrt(Var(X) Var(Y)). $
  Pro $Var(X) = 0$ nebo $Var(Y) = 0$ není definována. Je to kovariance standardizovaných veličin, takže nezávisí na poloze a
  měřítku (pro kladná měřítka) ani na jednotkách.
]

#karticka(id: "meze-korelace", druh: "veta")[
  Meze korelace
][
  Pro libovolné náhodné veličiny $X$ a $Y$ (s kladnými konečnými rozptyly)
  platí
  $ -1 <= Corr(X, Y) <= 1. $
  Důkaz: rozptyl součtu i rozdílu standardizovaných veličin je nezáporný.
]

#karticka(id: "multinomicke-rozdeleni", druh: "definice")[
  Příběh multinomického rozdělení
][
  Každý z $n$ objektů nezávisle zařadíme do jedné z $k$ kategorií, do $j$-té
  s pravděpodobností $p_j$, $sum_j p_j = 1$. Nechť $X_j$ je počet objektů
  v kategorii $j$. Pak $bold(X) = (X_1, ..., X_k)$ má multinomické rozdělení,
  $bold(X) sim Mult_k (n, bold(p))$, $bold(p) = (p_1, ..., p_k)$.
]

#karticka(id: "multinomicka-pmf", druh: "veta")[
  Sdružená pravděpodobnostní funkce multinomického rozdělení
][
  Je-li $bold(X) sim Mult_k (n, bold(p))$, pak
  $ P(X_1 = n_1, ..., X_k = n_k) = n! / (n_1 ! n_2 ! dots.c n_k !)
    p_1^(n_1) p_2^(n_2) dots.c p_k^(n_k) $
  pro $n_1, ..., n_k in NN_0$ se součtem $n$, jinak 0.
]

#karticka(id: "multinomicke-marginaly-a-sloucenu", druh: "veta")[
  Marginální rozdělení a slučování kategorií u multinomického rozdělení
][
  Nechť $bold(X) sim Mult_k (n, bold(p))$.
  - *Marginální rozdělení*: $X_j sim Bin(n, p_j)$.
  - *Slučování* (lumping): pro různá $i$, $j$ je $X_i + X_j sim Bin(n, p_i + p_j)$
    a vektor po sloučení kategorií je opět multinomický, například
    $ (X_1 + X_2, X_3, ..., X_k) sim Mult_(k - 1)(n, (p_1 + p_2, p_3, ..., p_k)). $
]

#karticka(id: "multinomicke-podmineni", druh: "veta")[
  Podmíněné rozdělení u multinomického rozdělení
][
  Je-li $bold(X) sim Mult_k (n, bold(p))$, pak
  $ (X_2, ..., X_k)|X_1 = n_1 quad sim quad
    Mult_(k - 1)(n - n_1, (p'_2, ..., p'_k)), quad
    p'_j = p_j / (p_2 + dots.c + p_k). $
]

#karticka(id: "multinomicka-kovariance", druh: "veta")[
  Kovariance složek multinomického rozdělení
][
  Je-li $(X_1, ..., X_k) sim Mult_k (n, bold(p))$, pak pro $i != j$
  $ Cov(X_i, X_j) = -n p_i p_j. $
  Kovariance je záporná, protože součet složek je pevně $n$. Odvození:
  $Var(X_i + X_j)$ ze slučování kategorií.
]

#karticka(id: "vicerozmerne-normalni", druh: "definice")[
  Definice vícerozměrného normálního rozdělení
][
  Náhodný vektor $bold(X) = (X_1, ..., X_k)$ má vícerozměrné normální rozdělení
  (Multivariate Normal, MVN), jestliže každá lineární kombinace
  $t_1 X_1 + dots.c + t_k X_k$ má normální rozdělení (konstantu považujeme za
  degenerované normální rozdělení s rozptylem 0). Pro $k = 2$ jde
  o dvourozměrné normální rozdělení (Bivariate Normal, BVN).

  Pozor: normální marginály nestačí. Pro $X sim N(0, 1)$ a na ní nezávislé
  náhodné znaménko $S$ ($plus.minus 1$ s pravděpodobností $1\/2$) je
  $Y = S X sim N(0, 1)$, ale $P(X + Y = 0) = 1\/2$, takže $(X, Y)$ není BVN.
]

#karticka(id: "mvn-podvektor-a-spojeni", druh: "veta")[
  Podvektory a spojení vícerozměrných normálních vektorů
][
  - Je-li $(X_1, ..., X_k)$ MVN, je MVN i každý jeho podvektor, například
    $(X_1, X_2)$.
  - Jsou-li $bold(X) = (X_1, ..., X_n)$ a $bold(Y) = (Y_1, ..., Y_m)$ MVN a
    nezávislé, je MVN i spojený vektor $(X_1, ..., X_n, Y_1, ..., Y_m)$.
]

#karticka(id: "sdruzena-mgf", druh: "definice")[
  Definice sdružené momentové vytvořující funkce
][
  Sdružená momentová vytvořující funkce (joint MGF) náhodného vektoru
  $bold(X) = (X_1, ..., X_k)$ je funkce
  $ M(bold(t)) = Ev(e^(t_1 X_1 + dots.c + t_k X_k)), quad bold(t) = (t_1, ..., t_k) in RR^k, $
  pokud je tato střední hodnota konečná na nějakém kvádru obsahujícím počátek;
  jinak sdružená MGF neexistuje. Určuje sdružené rozdělení.
]

#karticka(id: "mgf-mvn", druh: "tvrzeni")[
  Sdružená momentová vytvořující funkce vícerozměrného normálního rozdělení
][
  Je-li $bold(X) = (X_1, ..., X_k)$ MVN a $mu_i = Ev(X_i)$, pak
  $ M(bold(t)) = exp(sum_i t_i mu_i + 1/2 Var(sum_i t_i X_i)). $
  Důvod: $W = t_1 X_1 + dots.c + t_k X_k$ je normální a pro normální $W$ je
  $ Ev(e^W) = exp(Ev(W) + 1/2 Var(W)). $
  Rozptyl se rozepíše pomocí kovariancí.
]

#karticka(id: "mvn-nekorelovane-nezavisle", druh: "veta")[
  Nekorelovanost a nezávislost ve vícerozměrném normálním rozdělení
][
  Uvnitř MVN vektoru nekorelovanost implikuje nezávislost: je-li
  $bold(X) = (bold(X)_1, bold(X)_2)$ MVN a každá složka $bold(X)_1$ je
  nekorelovaná s každou složkou $bold(X)_2$, pak jsou $bold(X)_1$ a $bold(X)_2$
  nezávislé.

  Příklady:
  - pro i.i.d. $X, Y sim N(0, 1)$ jsou $X + Y$ a $X - Y$ i.i.d. $N(0, 2)$,
  - pro i.i.d. $N(mu, sigma^2)$ je vektor
    $(macron(X)_n, X_1 - macron(X)_n, ..., X_n - macron(X)_n)$ MVN a
    $Cov(macron(X)_n, X_j - macron(X)_n) = 0$, proto jsou $macron(X)_n$ a výběrový
    rozptyl $S_n^2$ nezávislé.
]

#karticka(id: "generovani-bvn", druh: "postup")[
  Jak z i.i.d. $X, Y sim N(0, 1)$ vytvořit dvourozměrný normální vektor
  $(Z, W)$ se standardními normálními marginálami a korelací $rho$?
][
  $ Z = X, quad W = rho X + sqrt(1 - rho^2) Y. $
  Každý vektor $(a X + b Y, c X + d Y)$ je BVN; stačí splnit
  $a^2 + b^2 = 1$, $c^2 + d^2 = 1$ a $a c + b d = rho$, například volbou
  $a = 1$, $b = 0$.
]

// ===== 8. Transformace =====

#karticka(id: "zamena-promennych-1d", druh: "veta")[
  Hustota $g(X)$ pro ryze monotónní $g$ (záměna proměnných v jedné dimenzi)
][
  Nechť $X$ je spojitá s hustotou $f_X$ a $Y = g(X)$, kde $g$ je
  diferencovatelná a ryze rostoucí (nebo ryze klesající). Pak
  $ f_Y (y) = f_X (x) abs((dif x) / (dif y)), quad x = g^(-1)(y). $
  Nosič $Y$ tvoří všechna $g(x)$ pro $x$ z nosiče $X$.
]

#karticka(id: "hustota-pres-cdf", druh: "postup")[
  Jak najít hustotu $Y = g(X)$, když $g$ není monotónní (nebo si nevíme rady)?
][
  Přes distribuční funkci: vyjádřit $F_Y (y) = P(g(X) <= y)$ jako pravděpodobnost
  jevu pro $X$, spočítat ji a derivovat podle $y$.

  Výsledek vyjádřit jako funkci $y$ a uvést nosič $Y$.

  Příklad: $Y = X^2$ pro $X sim N(0, 1)$. Pro $y > 0$ je
  $F_Y (y) = P(-sqrt(y) <= X <= sqrt(y)) = 2 Phi(sqrt(y)) - 1$, takže
  $ f_Y (y) = phi(sqrt(y)) y^(-1\/2), quad y > 0. $
]

#karticka(id: "hustota-poloha-meritko", druh: "tvrzeni")[
  Hustota veličiny $Y = a + b X$ pro spojitou $X$ s hustotou $f_X$ a $b != 0$
][
  $ f_Y (y) = f_X ((y - a) / b) 1 / abs(b). $
  Plyne ze záměny proměnných s $x = (y - a) \/ b$, $dif x \/ dif y = 1 \/ b$.
]

#karticka(id: "zamena-promennych", druh: "veta")[
  Vícerozměrná záměna proměnných
][
  Nechť $bold(X) = (X_1, ..., X_n)$ je spojitý vektor se sdruženou hustotou
  $f_bold(X)$, $g: A_0 -> B_0$ je invertibilní ($A_0, B_0 subset.eq RR^n$
  otevřené, $A_0$ obsahuje nosič $bold(X)$, $B_0$ je obor hodnot $g$) a
  $bold(Y) = g(bold(X))$. Nechť parciální derivace $partial x_i \/ partial y_j$
  existují a jsou spojité a determinant Jacobiho matice
  $partial bold(x) \/ partial bold(y)$ není nikde nulový. Pak
  $ f_bold(Y)(bold(y)) = f_bold(X)(bold(x)) abs(det (partial bold(x)) / (partial bold(y))) $
  pro $bold(y) in B_0$ a 0 jinak, kde $bold(x) = g^(-1)(bold(y))$. Platí
  $ abs(det (partial bold(x)) / (partial bold(y))) = abs(det (partial bold(y)) / (partial bold(x)))^(-1). $
]

#karticka(id: "jacobian-diskretni-vs-spojite", druh: "postup")[
  Kdy je při transformaci náhodné veličiny potřeba Jacobián (derivace) a kdy
  ne? Ukažte na $Y = X^3$ pro kladnou $X$.
][
  U diskrétní veličiny Jacobián potřeba není, pravděpodobnostní funkce se jen
  přenese: $P(Y = y) = P(X = y^(1\/3))$.

  U spojité veličiny je potřeba, hodnota hustoty není pravděpodobnost:
  $ f_Y (y) = f_X (x) abs((dif x) / (dif y)) = f_X (y^(1\/3)) 1 / (3 y^(2\/3)). $
]

#karticka(id: "box-muller", druh: "tvrzeni")[
  Box–Mullerova metoda
][
  Nechť $U sim Unif(0, 2 pi)$ a $T sim Expo(1)$ jsou nezávislé a
  $ X = sqrt(2 T) cos U, quad Y = sqrt(2 T) sin U. $
  Pak jsou $X$ a $Y$ i.i.d. $N(0, 1)$.

  Důkaz: $(sqrt(2 T), U)$ jsou polární souřadnice bodu $(X, Y)$; záměna
  proměnných (absolutní hodnota jakobiánu je 1) dá
  $ f_(X, Y)(x, y) = 1 / (2 pi) exp(-(x^2 + y^2) / 2), $
  což je součin dvou hustot $N(0, 1)$.
]

#karticka(id: "hustota-bvn", druh: "tvrzeni")[
  Sdružená hustota dvourozměrného normálního rozdělení se standardními
  normálními marginálami a korelací $rho in (-1, 1)$
][
  $ f_(Z, W)(z, w) = 1 / (2 pi tau) exp(-1 / (2 tau^2) (z^2 + w^2 - 2 rho z w)),
    quad tau = sqrt(1 - rho^2), $
  pro všechna reálná $z$, $w$. Odvození: záměna proměnných pro $Z = X$,
  $W = rho X + tau Y$ s i.i.d. $X, Y sim N(0, 1)$; absolutní hodnota
  jakobiánu inverzní transformace je $1 \/ tau$.
]

#karticka(id: "konvoluce", druh: "veta")[
  Rozdělení součtu nezávislých veličin (konvoluce)
][
  Nechť $X$ a $Y$ jsou nezávislé a $T = X + Y$. Pro diskrétní $X$, $Y$
  $ P(T = t) = sum_x P(Y = t - x) P(X = x), $
  pro spojité
  $ f_T (t) = integral_(-oo)^oo f_Y (t - x) f_X (x) dif x. $
]

#karticka(id: "postup-rozdeleni-souctu", druh: "postup")[
  Jak najít rozdělení součtu nezávislých veličin?
][
  V tomto pořadí preference:
  + *příběhem* (například součet nezávislých $Bin(n, p)$ a $Bin(m, p)$ je počet
    úspěchů v $n + m$ pokusech),
  + pomocí *MGF* (součin MGF a rozpoznání známého rozdělení),
  + *konvolučním součtem nebo integrálem* (pozor na meze podle nosiče).
]

#karticka(id: "soucet-rovnomernych", druh: "tvrzeni")[
  Rozdělení součtu dvou i.i.d. $Unif(0, 1)$
][
  Pro i.i.d. $X, Y sim Unif(0, 1)$ má $T = X + Y$ trojúhelníkové rozdělení
  (Triangle(0, 1, 2)) s hustotou
  $ f_T (t) = cases(t & quad "pro" 0 < t <= 1, 2 - t & quad "pro" 1 < t < 2.) $
  Odvození: v konvolučním integrálu je integrand 1, právě když
  $max(0, t - 1) < x < min(t, 1)$.
]

#karticka(id: "beta-rozdeleni", druh: "definice")[
  Definice beta rozdělení
][
  $X$ má beta rozdělení s parametry $a > 0$, $b > 0$, $X sim BetaR(a, b)$,
  jestliže má hustotu
  $ f(x) = 1 / beta(a, b) x^(a - 1) (1 - x)^(b - 1), quad 0 < x < 1, $
  kde normovací konstanta je beta integrál
  $ beta(a, b) = integral_0^1 x^(a - 1) (1 - x)^(b - 1) dif x
    = (Gamma(a) Gamma(b)) / Gamma(a + b). $
  $BetaR(1, 1) = Unif(0, 1)$; $Ev(X) = a \/ (a + b)$.
]

#karticka(id: "bayesovo-kulecnik", druh: "tvrzeni")[
  Bayesův kulečník: čemu se rovná následující integrál pro celá
  $0 <= k <= n$ a jak to dokázat bez integrálu?
  $ integral_0^1 binom(n, k) x^k (1 - x)^(n - k) dif x $
][
  Pro celá čísla $0 <= k <= n$ platí (Bayes' billiards)
  $ integral_0^1 binom(n, k) x^k (1 - x)^(n - k) dif x = 1 / (n + 1). $
  Důkaz: hodíme na $[0, 1]$ nezávisle rovnoměrně $n + 1$ koulí, jednu bílou a
  $n$ šedých. Podmíněně na poloze bílé koule $x$ je počet šedých vlevo od ní
  $Bin(n, x)$, takže integrál je (podle věty o úplné pravděpodobnosti)
  pravděpodobnost, že vlevo od bílé leží právě $k$ šedých. Bílou ale můžeme
  vybrat až po hodu, takže je se stejnou pravděpodobností na každé z $n + 1$
  pozic.
]

#karticka(id: "beta-binomicka-konjugovanost", druh: "veta")[
  Konjugovanost beta a binomického rozdělení
][
  Nechť apriorní rozdělení neznámé pravděpodobnosti úspěchu je
  $p sim BetaR(a, b)$ a #box($X|p sim Bin(n, p)$) (beta-binomial conjugacy).
  Pak aposteriorní rozdělení je
  $ p|X = k quad sim quad BetaR(a + k, b + n - k). $
  Pro celá $a$, $b$ lze $a - 1$ a $b - 1$ chápat jako počty dřívějších
  úspěchů a neúspěchů; aposteriorní střední hodnota je
  $(a + k) \/ (a + b + n)$.
]

#karticka(id: "beta-binomicke-rozdeleni", druh: "tvrzeni")[
  Marginální rozdělení $X$, je-li $X|p sim Bin(n, p)$ a $p sim BetaR(a, b)$
  (beta-binomické rozdělení)
][
  $ P(X = k) = binom(n, k) (beta(a + k, b + n - k)) / beta(a, b),
    quad k = 0, 1, ..., n. $
  Odvození: věta o úplné pravděpodobnosti a rozpoznání beta integrálu.
  Pro $a = b = 1$ (rovnoměrné apriorní rozdělení) je $X$ diskrétní rovnoměrné
  na ${0, 1, ..., n}$ (Bayesův kulečník).
]

#karticka(id: "gama-funkce", druh: "definice")[
  Definice a vlastnosti gama funkce
][
  Pro $a > 0$ je
  $ Gamma(a) = integral_0^oo x^a e^(-x) (dif x) / x. $
  Platí $Gamma(a + 1) = a Gamma(a)$, $Gamma(n) = (n - 1)!$ pro $n in NN$ a
  $Gamma(1\/2) = sqrt(pi)$.
]

#karticka(id: "gama-rozdeleni", druh: "definice")[
  Definice gama rozdělení
][
  $Y$ má gama rozdělení s parametry $a > 0$ a $lambda > 0$,
  $Y sim Gam(a, lambda)$, jestliže má hustotu
  $ f(y) = 1 / Gamma(a) (lambda y)^a e^(-lambda y) 1 / y, quad y > 0. $
  $Gam(1, lambda) = Expo(lambda)$; $Ev(Y) = a \/ lambda$,
  $Var(Y) = a \/ lambda^2$. Je-li $X sim Gam(a, 1)$, pak
  #box($X \/ lambda sim Gam(a, lambda)$).
]

#karticka(id: "momenty-gama", druh: "tvrzeni")[
  Momenty $Ev(Y^c)$ gama rozdělení a jejich odvození
][
  Pro $Y sim Gam(a, lambda)$ a reálné $c > -a$ je
  $ Ev(Y^c) = 1 / lambda^c dot Gamma(a + c) / Gamma(a). $
  Odvození: pro $X sim Gam(a, 1)$ dá LOTUS integrál, v němž poznáme
  $Gamma(a + c)$; pak $Y = X \/ lambda$. Speciálně $Ev(Y) = a \/ lambda$ a
  $Var(Y) = a \/ lambda^2$.
]

#karticka(id: "soucet-exponencialnich-gama", druh: "veta")[
  Součet i.i.d. exponenciálních veličin
][
  Jsou-li $X_1, ..., X_n$ i.i.d. $Expo(lambda)$, pak
  $ X_1 + dots.c + X_n sim Gam(n, lambda). $
  Příběh: čas $n$-tého příchodu v Poissonově procesu s intenzitou $lambda$ má
  rozdělení $Gam(n, lambda)$. Gama je spojitou obdobou negativně binomického
  rozdělení.
]

#karticka(id: "gama-poissonova-konjugovanost", druh: "veta")[
  Konjugovanost gama a Poissonova rozdělení
][
  Nechť apriorní rozdělení neznámé intenzity je $lambda sim Gam(r_0, b_0)$ a
  počet příchodů za dobu $t$ je $Y|lambda sim Pois(lambda t)$, kde $r_0$ je
  celé (gamma-Poisson conjugacy). Pak
  $ lambda|Y = y quad sim quad Gam(r_0 + y, b_0 + t) $
  a marginálně $Y sim NBin(r_0, b_0 \/ (b_0 + t))$.
  Výklad: jako bychom dříve pozorovali $r_0$ příchodů za dobu $b_0$.
]

#karticka(id: "banka-posta", druh: "veta")[
  Příběh banky a pošty: rozdělení a (ne)závislost $T = X + Y$ a
  $W = X \/ (X + Y)$ pro nezávislé gama veličiny $X$, $Y$
][
  Nechť $X sim Gam(a, lambda)$ a $Y sim Gam(b, lambda)$ jsou nezávislé (se
  stejným $lambda$), $T = X + Y$ a #box($W = X \/ (X + Y)$) (bank–post office).
  Pak
  - $T sim Gam(a + b, lambda)$,
  - $W sim BetaR(a, b)$,
  - $T$ a $W$ jsou *nezávislé*.
]

#karticka(id: "poradove-statistiky", druh: "definice")[
  Definice pořadových statistik
][
  Pořadové statistiky (order statistics) náhodných veličin $X_1, ..., X_n$ jsou
  veličiny
  $ X_((1)) <= X_((2)) <= dots.c <= X_((n)), $
  kde $X_((1)) = min(X_1, ..., X_n)$, $X_((2))$ je druhá nejmenší hodnota atd.
  až $X_((n)) = max(X_1, ..., X_n)$. Pro liché $n$ je $X_(((n + 1)\/2))$
  výběrový medián.

  Ani pro i.i.d. $X_j$ nejsou pořadové statistiky nezávislé.
]

#karticka(id: "cdf-poradove-statistiky", druh: "veta")[
  Distribuční funkce $j$-té pořadové statistiky
][
  Jsou-li $X_1, ..., X_n$ i.i.d. spojité s distribuční funkcí $F$, pak
  $ P(X_((j)) <= x) = sum_(k = j)^n binom(n, k) F(x)^k (1 - F(x))^(n - k). $
  Příběh: $X_((j)) <= x$, právě když alespoň $j$ z $X_i$ padne do $(-oo, x]$;
  počet takových je $Bin(n, F(x))$.

  Speciálně pro maximum a minimum
  $ P(X_((n)) <= x) = F(x)^n, quad P(X_((1)) <= x) = 1 - (1 - F(x))^n. $
]

#karticka(id: "pdf-poradove-statistiky", druh: "veta")[
  Hustota $j$-té pořadové statistiky
][
  Jsou-li $X_1, ..., X_n$ i.i.d. spojité s distribuční funkcí $F$ a hustotou $f$,
  pak
  $ f_(X_((j)))(x) = n binom(n - 1, j - 1) f(x) F(x)^(j - 1) (1 - F(x))^(n - j). $
  Heuristika: jedna z $n$ veličin je v okolí $x$, $j - 1$ z ostatních je
  vlevo a $n - j$ vpravo.
]

#karticka(id: "poradove-statistiky-rovnomerneho", druh: "dusledek")[
  Rozdělení pořadových statistik rovnoměrného rozdělení
][
  Jsou-li $U_1, ..., U_n$ i.i.d. $Unif(0, 1)$, pak
  $ U_((j)) sim BetaR(j, n - j + 1), quad Ev(U_((j))) = j / (n + 1). $
]
