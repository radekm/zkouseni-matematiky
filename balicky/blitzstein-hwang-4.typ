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
  Je nezáporná a součet přes všechna $x$, $y$ je 1;
  $P((X, Y) in A) = sum_((x, y) in A) P(X = x, Y = y)$.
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
  Příběh slepice a vajec
][
  Slepice snese $N sim Pois(lambda)$ vajec, každé se nezávisle vylíhne
  s pravděpodobností $p$ (chicken-egg). Nechť $X$ je počet vylíhnutých a
  $Y = N - X$ počet nevylíhnutých vajec. Pak
  $ X sim Pois(lambda p), quad Y sim Pois(lambda q) $
  a $X$, $Y$ jsou *nezávislé*. (Kdyby bylo $N$ pevné, závislé by byly.)

  Naopak jsou-li $X sim Pois(lambda p)$, $Y sim Pois(lambda q)$ nezávislé, pak
  $N = X + Y sim Pois(lambda)$ a $X|N = n sim Bin(n, p)$.
]

#karticka(id: "sdruzena-hustota", druh: "definice")[
  Definice sdružené hustoty
][
  Jsou-li $X$ a $Y$ spojité se sdruženou distribuční funkcí $F_(X, Y)$, je jejich
  sdružená hustota (joint PDF)
  $ f_(X, Y)(x, y) = (partial^2) / (partial x partial y) F_(X, Y)(x, y). $
  Je nezáporná, integruje se na 1 a
  $P((X, Y) in A) = integral.double_A f_(X, Y)(x, y) dif x dif y$.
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
  - $Cov(X + Y, Z) = Cov(X, Z) + Cov(Y, Z)$ (bilinearita),
  - $Var(X + Y) = Var(X) + Var(Y) + 2 Cov(X, Y)$,
  - $Var(X_1 + dots.c + X_n) = sum_i Var(X_i) + 2 sum_(i < j) Cov(X_i, X_j)$.
]

#karticka(id: "rozptyl-souctu-indikatoru", druh: "postup")[
  Jak spočítat rozptyl počtu výskytů $X = I_1 + dots.c + I_n$?
][
  $ Var(X) = sum_j Var(I_j) + 2 sum_(i < j) Cov(I_i, I_j), $
  kde $Var(I_j) = p_j (1 - p_j)$ a $Cov(I_i, I_j) = P(A_i inter A_j) - p_i p_j$.
  Často pomůže symetrie: všechny $Var(I_j)$ jsou stejné a všechny kovariance také,
  pak $Var(X) = n Var(I_1) + 2 binom(n, 2) Cov(I_1, I_2)$.
]

#karticka(id: "korelace", druh: "definice")[
  Definice korelace
][
  Korelace (correlation) náhodných veličin $X$ a $Y$ je
  $ Corr(X, Y) = (Cov(X, Y)) / sqrt(Var(X) Var(Y)). $
  Je to kovariance standardizovaných veličin, takže nezávisí na poloze a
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
  - *Slučování* (lumping): sloučením kategorií $i$ a $j$ dostaneme
    $(X_1, ..., X_i + X_j, ...) sim Mult_(k - 1)(n, (p_1, ..., p_i + p_j, ...))$.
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
  o dvourozměrné normální rozdělení (BVN).

  Pozor: normální marginály nestačí, vektor normálních veličin nemusí být MVN.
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
  Definice sdružené momentové vytvořující funkce a MGF vícerozměrného
  normálního rozdělení
][
  Sdružená MGF vektoru $bold(X) = (X_1, ..., X_k)$ je
  $M(bold(t)) = Ev(e^(t_1 X_1 + dots.c + t_k X_k))$, je-li konečná na nějakém
  kvádru obsahujícím počátek.

  Pro MVN je exponent normální a pro normální $W$ je
  $Ev(e^W) = e^(Ev(W) + Var(W) \/ 2)$, takže
  $ M(bold(t)) = exp(sum_i t_i mu_i + 1/2 Var(sum_i t_i X_i)). $
]

#karticka(id: "mvn-nekorelovane-nezavisle", druh: "veta")[
  Nekorelovanost a nezávislost ve vícerozměrném normálním rozdělení
][
  Uvnitř MVN vektoru nekorelovanost implikuje nezávislost: je-li
  $bold(X) = (bold(X)_1, bold(X)_2)$ MVN a každá složka $bold(X)_1$ je
  nekorelovaná s každou složkou $bold(X)_2$, pak jsou $bold(X)_1$ a $bold(X)_2$
  nezávislé.

  Příklad: pro i.i.d. $X, Y sim N(0, 1)$ jsou $X + Y$ a $X - Y$ nezávislé.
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

  Příklad: $Y = X^2$ pro $X sim N(0, 1)$:
  $F_Y (y) = P(-sqrt(y) <= X <= sqrt(y)) = 2 Phi(sqrt(y)) - 1$.
]

#karticka(id: "zamena-promennych", druh: "veta")[
  Vícerozměrná záměna proměnných
][
  Nechť $bold(X) = (X_1, ..., X_n)$ je spojitý vektor se sdruženou hustotou
  $f_bold(X)$, $g: A_0 -> B_0$ je invertibilní ($A_0, B_0 subset.eq RR^n$
  otevřené, $A_0$ obsahuje nosič $bold(X)$), $bold(Y) = g(bold(X))$ a parciální
  derivace $partial x_i \/ partial y_j$ existují a jsou spojité. Pak
  $ f_bold(Y)(bold(y)) = f_bold(X)(bold(x)) abs(det (partial bold(x)) / (partial bold(y))) $
  pro $bold(y) in B_0$, kde $bold(x) = g^(-1)(bold(y))$ a
  $partial bold(x) \/ partial bold(y)$ je Jacobiho matice. Platí
  $abs(det (partial bold(x)) / (partial bold(y))) = abs(det (partial bold(y)) / (partial bold(x)))^(-1)$.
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

#karticka(id: "beta-rozdeleni", druh: "definice")[
  Definice beta rozdělení
][
  $X$ má beta rozdělení s parametry $a > 0$, $b > 0$, $X sim BetaR(a, b)$,
  jestliže má hustotu
  $ f(x) = 1 / beta(a, b) x^(a - 1) (1 - x)^(b - 1), quad 0 < x < 1, $
  kde $beta(a, b) = Gamma(a) Gamma(b) \/ Gamma(a + b)$ zajistí integrál 1.
  $BetaR(1, 1) = Unif(0, 1)$; $Ev(X) = a \/ (a + b)$.
]

#karticka(id: "bayesovo-kulecnik", druh: "tvrzeni")[
  Bayesův kulečník
][
  Pro celá čísla $0 <= k <= n$ platí (Bayes' billiards)
  $ integral_0^1 binom(n, k) x^k (1 - x)^(n - k) dif x = 1 / (n + 1). $
  Důkaz bez integrálu: hodíme na $[0, 1]$ náhodně $n + 1$ koulí, jednu bílou a
  $n$ šedých. Integrál je pravděpodobnost, že vlevo od bílé leží právě $k$
  šedých; ze symetrie je bílá se stejnou pravděpodobností na každé z $n + 1$
  pozic.
]

#karticka(id: "beta-binomicka-konjugovanost", druh: "veta")[
  Konjugovanost beta a binomického rozdělení
][
  Nechť apriorní rozdělení neznámé pravděpodobnosti úspěchu je
  $p sim BetaR(a, b)$ a $X|p sim Bin(n, p)$ (beta-binomial conjugacy). Pak
  aposteriorní rozdělení je
  $ p|X = k quad sim quad BetaR(a + k, b + n - k). $
  $a$ a $b$ lze chápat jako „předchozí počty“ úspěchů a neúspěchů; aposteriorní
  střední hodnota je $(a + k) \/ (a + b + n)$.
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
  $X \/ lambda sim Gam(a, lambda)$.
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
  počet příchodů za dobu $t$ je $Y|lambda sim Pois(lambda t)$ (gamma-Poisson
  conjugacy). Pak
  $ lambda|Y = y quad sim quad Gam(r_0 + y, b_0 + t) $
  a marginálně $Y sim NBin(r_0, b_0 \/ (b_0 + t))$.
]

#karticka(id: "banka-posta", druh: "veta")[
  Příběh banky a pošty (vztah beta a gama rozdělení)
][
  Nechť $X sim Gam(a, lambda)$ a $Y sim Gam(b, lambda)$ jsou nezávislé (se
  stejným $lambda$), $T = X + Y$ a $W = X \/ (X + Y)$ (bank–post office). Pak
  - $T sim Gam(a + b, lambda)$,
  - $W sim BetaR(a, b)$,
  - $T$ a $W$ jsou *nezávislé*.
]

#karticka(id: "poradove-statistiky", druh: "definice")[
  Definice pořadových statistik
][
  Pořadové statistiky (order statistics) náhodných veličin $X_1, ..., X_n$ jsou
  veličiny $X_((1)) <= X_((2)) <= dots.c <= X_((n))$, kde $X_((1)) = min(X_1, ..., X_n)$,
  $X_((2))$ je druhá nejmenší hodnota atd. až $X_((n)) = max(X_1, ..., X_n)$.

  Ani pro i.i.d. $X_j$ nejsou pořadové statistiky nezávislé.
]

#karticka(id: "cdf-poradove-statistiky", druh: "veta")[
  Distribuční funkce $j$-té pořadové statistiky
][
  Jsou-li $X_1, ..., X_n$ i.i.d. spojité s distribuční funkcí $F$, pak
  $ P(X_((j)) <= x) = sum_(k = j)^n binom(n, k) F(x)^k (1 - F(x))^(n - k). $
  Příběh: $X_((j)) <= x$, právě když alespoň $j$ z $X_i$ padne do $(-oo, x]$;
  počet takových je $Bin(n, F(x))$.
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
