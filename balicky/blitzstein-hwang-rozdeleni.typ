#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost: Přehled rozdělení (Blitzstein–Hwang)])[
  Pojmenovaná rozdělení podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019, včetně tabulky
  rozdělení v příloze C. U každého rozdělení je příběh s pravděpodobnostní
  funkcí nebo hustotou, momenty a vztahy k ostatním rozdělením.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly, $q = 1 - p$.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let Bern = math.op("Bern")
#let Bin = math.op("Bin")
#let HGeom = math.op("HGeom")
#let NHGeom = math.op("NHGeom")
#let DUnif = math.op("DUnif")
#let Geom = math.op("Geom")
#let FS = math.op("FS")
#let NBin = math.op("NBin")
#let Pois = math.op("Pois")
#let Unif = math.op("Unif")
#let Expo = math.op("Expo")
#let Gam = math.op("Gamma")
#let BetaR = math.op("Beta")
#let Mult = math.op("Mult")
#let Wei = math.op("Wei")

// ===== Diskrétní rozdělení =====

#karticka(id: "bernoulli", druh: "definice")[
  Bernoulliho rozdělení $Bern(p)$: příběh, pravděpodobnostní funkce, momenty a
  MGF
][
  Indikátor úspěchu v jednom pokusu s pravděpodobností úspěchu $p$.
  $ P(X = 1) = p, quad P(X = 0) = q. $
  $Ev(X) = p$, $Var(X) = p q$, $M(t) = q + p e^t$.
]

#karticka(id: "binomicke", druh: "definice")[
  Binomické rozdělení $Bin(n, p)$: příběh a pravděpodobnostní funkce
][
  Počet úspěchů v $n$ nezávislých pokusech, každý s pravděpodobností úspěchu
  $p$ (pevný počet pokusů, výběr s vracením).
  $ P(X = k) = binom(n, k) p^k q^(n - k), quad k in {0, 1, ..., n}. $
]

#karticka(id: "binomicke-momenty", druh: "tvrzeni")[
  Binomické rozdělení $Bin(n, p)$: střední hodnota, rozptyl a MGF
][
  $ Ev(X) = n p, quad Var(X) = n p q, quad M(t) = (q + p e^t)^n. $
  Odvození: $X$ je součet $n$ i.i.d. $Bern(p)$; střední hodnoty, rozptyly
  (díky nezávislosti) i MGF se sčítají, resp. násobí.
]

#karticka(id: "hypergeometricke", druh: "definice")[
  Hypergeometrické rozdělení $HGeom(w, b, n)$: příběh a pravděpodobnostní funkce
][
  Počet bílých koulí mezi $n$ koulemi vytaženými *bez vracení* z urny s $w$
  bílými a $b$ černými koulemi.
  $ P(X = k) = (binom(w, k) binom(b, n - k)) / binom(w + b, n),
    quad k in {0, 1, ..., n}. $
]

#karticka(id: "hypergeometricke-momenty", druh: "tvrzeni")[
  Hypergeometrické rozdělení $HGeom(w, b, n)$: střední hodnota a rozptyl
][
  Označme $p = w \/ (w + b)$. Pak
  $ Ev(X) = n p = (n w) / (w + b), quad
    Var(X) = (w + b - n) / (w + b - 1) n p q, $
  tj. rozptyl binomického rozdělení vynásobený korekcí pro konečnou populaci.
  Odvození: indikátory a linearita; tahy jsou závislé, proto rozptyl obsahuje
  kovariance.
]

#karticka(id: "diskretni-rovnomerne", druh: "definice")[
  Diskrétní rovnoměrné rozdělení $DUnif(C)$: příběh a pravděpodobnostní funkce
][
  Náhodně vybraný prvek konečné neprázdné množiny čísel $C$, všechny prvky
  stejně pravděpodobné.
  $ P(X = x) = 1 / (|C|), quad x in C. $
  Pro $C = {1, ..., n}$ je $Ev(X) = (n + 1) \/ 2$.
]

#karticka(id: "geometricke", druh: "definice")[
  Geometrické rozdělení $Geom(p)$: příběh a pravděpodobnostní funkce
][
  Počet *neúspěchů před prvním úspěchem* v nezávislých pokusech
  s pravděpodobností úspěchu $p$.
  $ P(X = k) = p q^k, quad k in NN_0. $
  Platí $P(X >= k) = q^k$. Je to jediné bezpaměťové rozdělení na $NN_0$.
]

#karticka(id: "geometricke-momenty", druh: "tvrzeni")[
  Geometrické rozdělení $Geom(p)$: střední hodnota, rozptyl a MGF
][
  $ Ev(X) = q / p, quad Var(X) = q / p^2, quad M(t) = p / (1 - q e^t)
    quad "pro" q e^t < 1. $
]

#karticka(id: "prvni-uspech", druh: "definice")[
  Rozdělení prvního úspěchu $FS(p)$: příběh, pravděpodobnostní funkce a momenty
][
  Počet pokusů *včetně* prvního úspěchu (First Success).
  $ P(X = k) = p q^(k - 1), quad k in {1, 2, ...}. $
  $X - 1 sim Geom(p)$, proto $Ev(X) = 1 \/ p$ a $Var(X) = q \/ p^2$.
]

#karticka(id: "negativne-binomicke", druh: "definice")[
  Negativně binomické rozdělení $NBin(r, p)$: příběh a pravděpodobnostní funkce
][
  Počet *neúspěchů před $r$-tým úspěchem* v nezávislých pokusech
  s pravděpodobností úspěchu $p$ (pevný počet úspěchů, s vracením).
  $ P(X = k) = binom(r + k - 1, r - 1) p^r q^k, quad k in NN_0. $
]

#karticka(id: "negativne-binomicke-momenty", druh: "tvrzeni")[
  Negativně binomické rozdělení $NBin(r, p)$: střední hodnota, rozptyl a MGF
][
  $ Ev(X) = (r q) / p, quad Var(X) = (r q) / p^2,
    quad M(t) = (p / (1 - q e^t))^r quad "pro" q e^t < 1. $
  Odvození: $X$ je součet $r$ i.i.d. $Geom(p)$.
]

#karticka(id: "negativne-hypergeometricke", druh: "definice")[
  Negativně hypergeometrické rozdělení $NHGeom(w, b, r)$: příběh, pravděpodobnostní
  funkce a střední hodnota
][
  Z urny s $w$ bílými a $b$ černými koulemi taháme bez vracení, dokud nemáme
  $r$ bílých ($r <= w$). $X$ je počet černých koulí tažených před $r$-tou
  bílou.
  $ P(X = k) = (binom(r + k - 1, r - 1) binom(w + b - r - k, w - r)) / binom(w + b, w),
    quad k in {0, 1, ..., b}, quad Ev(X) = (r b) / (w + 1). $
  Příklad: počet karet před prvním esem je $NHGeom(4, 48, 1)$.
]

#karticka(id: "tabulka-vyberovych-schemat", druh: "tvrzeni")[
  Která rozdělení odpovídají výběru s vracením a bez vracení při pevném počtu
  pokusů a pevném počtu úspěchů?
][
  #table(
    columns: 3,
    [], [s vracením], [bez vracení],
    [pevný počet pokusů], [binomické], [hypergeometrické],
    [pevný počet úspěchů], [negativně binomické], [negativně hypergeometrické],
  )
]

#karticka(id: "poissonovo", druh: "definice")[
  Poissonovo rozdělení $Pois(lambda)$: příběh a pravděpodobnostní funkce
][
  Přibližný počet nastalých jevů, je-li jevů mnoho, každý má malou
  pravděpodobnost a jsou nezávislé nebo slabě závislé (Poissonovo paradigma);
  přesně počet příchodů Poissonova procesu za jednotku času.
  $ P(X = k) = (e^(-lambda) lambda^k) / k!, quad k in NN_0. $
]

#karticka(id: "poissonovo-momenty", druh: "tvrzeni")[
  Poissonovo rozdělení $Pois(lambda)$: střední hodnota, rozptyl a MGF
][
  $ Ev(X) = Var(X) = lambda, quad M(t) = e^(lambda(e^t - 1)). $
  MGF plyne z Taylorovy řady exponenciály:
  $sum_k e^(t k) e^(-lambda) lambda^k \/ k! = e^(-lambda) e^(lambda e^t)$.
]

#karticka(id: "multinomicke", druh: "definice")[
  Multinomické rozdělení $Mult_k (n, bold(p))$: příběh, pravděpodobnostní funkce a
  momenty
][
  Počty objektů v $k$ kategoriích, když každý z $n$ objektů nezávisle padne do
  kategorie $j$ s pravděpodobností $p_j$.
  $ P(X_1 = n_1, ..., X_k = n_k) = n! / (n_1 ! dots.c n_k !) p_1^(n_1) dots.c p_k^(n_k). $
  $X_j sim Bin(n, p_j)$, $Cov(X_i, X_j) = -n p_i p_j$ pro $i != j$.
]

// ===== Spojitá rozdělení =====

#karticka(id: "rovnomerne", druh: "definice")[
  Rovnoměrné rozdělení $Unif(a, b)$: příběh, hustota a momenty
][
  „Zcela náhodné“ číslo z intervalu $(a, b)$; pravděpodobnost je úměrná délce.
  $ f(x) = 1 / (b - a), quad x in (a, b), $
  $ Ev(X) = (a + b) / 2, quad Var(X) = (b - a)^2 / 12, quad
    M(t) = (e^(t b) - e^(t a)) / (t (b - a)) quad (t != 0). $
]

#karticka(id: "normalni", druh: "definice")[
  Normální rozdělení $N(mu, sigma^2)$: hustota a momenty
][
  $ f(x) = 1 / (sigma sqrt(2 pi)) e^(-(x - mu)^2 \/ (2 sigma^2)), quad x in RR, $
  $ Ev(X) = mu, quad Var(X) = sigma^2, quad M(t) = e^(mu t + sigma^2 t^2 \/ 2). $
  Proč je důležité: podle centrální limitní věty aproximuje rozdělení součtu
  mnoha i.i.d. veličin.
]

#karticka(id: "normalni-momenty-vyssi", druh: "tvrzeni")[
  Momenty standardního normálního rozdělení
][
  Pro $Z sim N(0, 1)$ jsou liché momenty nulové a
  $ Ev(Z^(2 n)) = (2n)! / (2^n n!) = 1 dot 3 dot 5 dots.c (2n - 1). $
  Speciálně $Ev(Z^2) = 1$, $Ev(Z^4) = 3$, proto je špičatost normálního
  rozdělení 0. Plyne z MGF $e^(t^2 \/ 2) = sum_n t^(2n) \/ (2^n n!)$.
]

#karticka(id: "lognormalni", druh: "definice")[
  Lognormální rozdělení s parametry $mu$, $sigma^2$: definice a momenty
][
  $Y = e^X$, kde $X sim N(mu, sigma^2)$ (logaritmus je normální).
  $ f(y) = 1 / (y sigma sqrt(2 pi)) e^(-(log y - mu)^2 \/ (2 sigma^2)), quad y > 0, $
  $ Ev(Y) = theta = e^(mu + sigma^2 \/ 2), quad Var(Y) = theta^2 (e^(sigma^2) - 1). $
  Všechny momenty existují ($Ev(Y^n) = e^(n mu + n^2 sigma^2 \/ 2)$), ale MGF ne.
]

#karticka(id: "exponencialni", druh: "definice")[
  Exponenciální rozdělení $Expo(lambda)$: příběh, hustota a momenty
][
  Doba čekání na první příchod v Poissonově procesu s intenzitou $lambda$;
  spojitá obdoba geometrického rozdělení, jediné bezpaměťové spojité rozdělení
  na $(0, oo)$.
  $ f(x) = lambda e^(-lambda x), quad x > 0, $
  $ Ev(X) = 1 / lambda, quad Var(X) = 1 / lambda^2,
    quad M(t) = lambda / (lambda - t) quad "pro" t < lambda. $
]

#karticka(id: "weibullovo", druh: "definice")[
  Weibullovo rozdělení $Wei(lambda, gamma)$: definice, hustota a střední hodnota
][
  $T = X^(1 \/ gamma)$, kde $X sim Expo(lambda)$; naopak $T^gamma sim Expo(lambda)$.
  $ f(t) = gamma lambda e^(-lambda t^gamma) t^(gamma - 1), quad t > 0, quad
    Ev(T) = Gamma(1 + 1 \/ gamma) / lambda^(1 \/ gamma). $
  Pro $gamma = 1$ jde o $Expo(lambda)$.
]

#karticka(id: "gama", druh: "definice")[
  Gama rozdělení $Gam(a, lambda)$: příběh a hustota
][
  Pro celé $a$ doba čekání na $a$-tý příchod v Poissonově procesu s intenzitou
  $lambda$, tj. součet $a$ i.i.d. $Expo(lambda)$; spojitá obdoba negativně
  binomického rozdělení.
  $ f(y) = 1 / Gamma(a) (lambda y)^a e^(-lambda y) 1 / y, quad y > 0. $
  $Gam(1, lambda) = Expo(lambda)$.
]

#karticka(id: "gama-momenty", druh: "tvrzeni")[
  Gama rozdělení $Gam(a, lambda)$: střední hodnota, rozptyl a MGF
][
  $ Ev(Y) = a / lambda, quad Var(Y) = a / lambda^2,
    quad M(t) = (lambda / (lambda - t))^a quad "pro" t < lambda. $
  Součet nezávislých $Gam(a, lambda)$ a $Gam(b, lambda)$ je $Gam(a + b, lambda)$.
]

#karticka(id: "beta", druh: "definice")[
  Beta rozdělení $BetaR(a, b)$: hustota, momenty a použití
][
  $ f(x) = (Gamma(a + b)) / (Gamma(a) Gamma(b)) x^(a - 1) (1 - x)^(b - 1),
    quad 0 < x < 1, $
  $ Ev(X) = mu = a / (a + b), quad Var(X) = (mu (1 - mu)) / (a + b + 1). $
  Použití: apriorní rozdělení pravděpodobnosti (konjugované k binomickému),
  pořadové statistiky rovnoměrného rozdělení, podíl $X \/ (X + Y)$ gama
  veličin. $BetaR(1, 1) = Unif(0, 1)$.
]

#karticka(id: "chi-kvadrat-prehled", druh: "definice")[
  Rozdělení chí-kvadrát $chi_n^2$: definice, hustota a momenty
][
  Součet čtverců $n$ i.i.d. $N(0, 1)$. Je to $Gam(n\/2, 1\/2)$.
  $ f(x) = 1 / (2^(n \/ 2) Gamma(n \/ 2)) x^(n \/ 2 - 1) e^(-x \/ 2), quad x > 0, $
  $ Ev(X) = n, quad Var(X) = 2 n. $
]

#karticka(id: "studentovo-prehled", druh: "definice")[
  Studentovo rozdělení $t_n$: definice a momenty
][
  $T = Z \/ sqrt(V \/ n)$, kde $Z sim N(0, 1)$ a $V sim chi_n^2$ jsou nezávislé.
  $ f(t) = Gamma((n + 1) \/ 2) / (sqrt(n pi) Gamma(n \/ 2)) (1 + t^2 / n)^(-(n + 1) \/ 2), $
  $Ev(T) = 0$ pro $n > 1$, $Var(T) = n \/ (n - 2)$ pro $n > 2$. Pro $n -> oo$
  se blíží $N(0, 1)$.
]

#karticka(id: "cauchyho", druh: "definice")[
  Cauchyho rozdělení: definice, hustota a momenty
][
  Podíl $X \/ Y$ dvou i.i.d. $N(0, 1)$; je to $t_1$.
  $ f(x) = 1 / (pi (1 + x^2)), quad x in RR. $
  Nemá střední hodnotu (ani rozptyl a MGF). Průměr $n$ i.i.d. Cauchyho veličin
  má opět Cauchyho rozdělení, zákon velkých čísel tedy neplatí.
]

#karticka(id: "vicerozmerne-normalni-prehled", druh: "definice")[
  Vícerozměrné normální rozdělení: definice a hlavní vlastnosti
][
  Vektor $(X_1, ..., X_k)$, jehož každá lineární kombinace má normální rozdělení.
  - Je určeno vektorem středních hodnot a kovarianční maticí.
  - Marginály a podvektory jsou normální (MVN).
  - Uvnitř MVN vektoru nekorelovanost implikuje nezávislost.
]

// ===== Vztahy mezi rozděleními =====

#karticka(id: "vztah-bin-pois", druh: "tvrzeni")[
  Vztahy binomického a Poissonova rozdělení
][
  - *Limita*: $Bin(n, p) -> Pois(lambda)$ pro $n -> oo$, $p -> 0$, $n p -> lambda$.
  - *Podmínění*: pro nezávislé $X sim Pois(lambda_1)$, $Y sim Pois(lambda_2)$ je
    $X|X + Y = n sim Bin(n, lambda_1 \/ (lambda_1 + lambda_2))$.
  - *Slepice a vejce*: je-li $N sim Pois(lambda)$ a $X|N sim Bin(N, p)$, pak
    $X sim Pois(lambda p)$ a je nezávislá na $N - X sim Pois(lambda q)$.
]

#karticka(id: "vztah-hgeom-bin", druh: "tvrzeni")[
  Vztahy hypergeometrického a binomického rozdělení
][
  - *Limita*: $HGeom(w, b, n) -> Bin(n, p)$ pro $w + b -> oo$ s pevným
    $p = w \/ (w + b)$.
  - *Podmínění*: pro nezávislé $X sim Bin(n, p)$, $Y sim Bin(m, p)$ je
    $X|X + Y = r sim HGeom(n, m, r)$.
]

#karticka(id: "vztah-geom-expo", druh: "tvrzeni")[
  Vztahy geometrického a exponenciálního, negativně binomického a gama
  rozdělení
][
  - Exponenciální je spojitou limitou geometrického: jsou-li pokusy každých
    $1\/n$ jednotky času s $p = lambda \/ n$, konverguje doba do prvního úspěchu
    pro $n -> oo$ k $Expo(lambda)$.
  - Obdobně je gama spojitou obdobou negativně binomického (součet i.i.d.
    exponenciálních místo geometrických).
  - Směsi: Poissonovo rozdělení s exponenciálně rozdělenou intenzitou je
    geometrické, s gama rozdělenou intenzitou negativně binomické.
]

#karticka(id: "vztah-pois-expo-gama", druh: "tvrzeni")[
  Jak spojuje Poissonův proces pojmenovaná rozdělení?
][
  V Poissonově procesu s intenzitou $lambda$:
  - počet příchodů v intervalu délky $t$ je $Pois(lambda t)$,
  - doby mezi příchody jsou $Expo(lambda)$, čas $n$-tého příchodu $Gam(n, lambda)$,
  - podmíněné počty jsou binomické, podmíněné časy příchodů jsou rovnoměrné
    (pořadové statistiky), škálované beta,
  - počty příchodů jednoho typu před příchodem druhého typu jsou geometrické
    a negativně binomické.
]

#karticka(id: "vztah-beta-gama", druh: "tvrzeni")[
  Vztahy beta a gama rozdělení
][
  Pro nezávislé $X sim Gam(a, lambda)$ a $Y sim Gam(b, lambda)$ je
  $X + Y sim Gam(a + b, lambda)$, $X \/ (X + Y) sim BetaR(a, b)$ a tyto dvě
  veličiny jsou nezávislé (banka a pošta). Odtud
  $beta(a, b) = Gamma(a) Gamma(b) \/ Gamma(a + b)$ a $Ev(BetaR(a, b)) = a \/ (a + b)$.
]

#karticka(id: "vztah-normalni-chi-t", druh: "tvrzeni")[
  Vztahy normálního, chí-kvadrát a Studentova rozdělení
][
  - $Z_1^2 + dots.c + Z_n^2 sim chi_n^2 = Gam(n\/2, 1\/2)$ pro i.i.d. $Z_j sim N(0, 1)$.
  - $Z \/ sqrt(V \/ n) sim t_n$ pro nezávislé $Z sim N(0, 1)$, $V sim chi_n^2$.
  - $t_1$ je Cauchyho rozdělení, $t_n -> N(0, 1)$ pro $n -> oo$.
  - Lognormální je $e^X$ pro normální $X$.
]

#karticka(id: "konjugovana-rozdeleni", druh: "tvrzeni")[
  Konjugovaná apriorní rozdělení v knize
][
  - *Beta–binomické*: $p sim BetaR(a, b)$, $X|p sim Bin(n, p)$
    $=> p|X = k sim BetaR(a + k, b + n - k)$.
  - *Gama–Poissonovo*: $lambda sim Gam(r_0, b_0)$, $Y|lambda sim Pois(lambda t)$
    $=> lambda|Y = y sim Gam(r_0 + y, b_0 + t)$.
]

#karticka(id: "ktere-rozdeleni", druh: "postup")[
  Jak poznat, které pojmenované rozdělení má počet nebo doba v úloze?
][
  Hledat příběh:
  - počet úspěchů v pevném počtu pokusů: binomické (s vracením),
    hypergeometrické (bez vracení),
  - počet neúspěchů do $r$-tého úspěchu: geometrické ($r = 1$), negativně
    binomické, negativně hypergeometrické (bez vracení),
  - počet vzácných jevů: Poissonovo,
  - doba čekání ve spojitém čase: exponenciální (první příchod), gama
    ($n$-tý příchod),
  - pravděpodobnost nebo podíl v $(0, 1)$: beta,
  - součet nebo průměr mnoha i.i.d. veličin: přibližně normální.
]
