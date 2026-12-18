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
#let Kurt = math.op("Kurt")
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
  $X sim Bern(p)$, $p in (0, 1)$, je indikátor úspěchu v jednom pokusu
  s pravděpodobností úspěchu $p$. Označme $q = 1 - p$.
  $ P(X = 1) = p, quad P(X = 0) = q. $
  $Ev(X) = p$, $Var(X) = p q$, MGF $M(t) = q + p e^t$.
]

#karticka(id: "binomicke", druh: "definice")[
  Binomické rozdělení $Bin(n, p)$: příběh a pravděpodobnostní funkce
][
  $X sim Bin(n, p)$, kde $n in NN$ a $p in (0, 1)$, je počet úspěchů v $n$
  nezávislých pokusech, každý s pravděpodobností úspěchu $p$ (pevný počet
  pokusů, výběr s vracením). Pro $q = 1 - p$ je
  $ P(X = k) = binom(n, k) p^k q^(n - k), quad k in {0, 1, ..., n}. $
]

#karticka(id: "binomicke-momenty", druh: "tvrzeni")[
  Binomické rozdělení $Bin(n, p)$: střední hodnota, rozptyl a MGF
][
  Pro $X sim Bin(n, p)$, $n in NN$, $p in (0, 1)$ a $q = 1 - p$ je
  $ Ev(X) = n p, quad Var(X) = n p q, quad M(t) = (q + p e^t)^n, $
  kde $M$ je MGF. Odvození: $X$ je součet $n$ i.i.d. $Bern(p)$; střední
  hodnoty a rozptyly (díky nezávislosti) se sčítají, MGF se násobí.
]

#karticka(id: "hypergeometricke", druh: "definice")[
  Hypergeometrické rozdělení $HGeom(w, b, n)$: příběh a pravděpodobnostní funkce
][
  $X sim HGeom(w, b, n)$, kde $w, b in NN_0$ a $n in {1, ..., w + b}$, je počet
  bílých koulí mezi $n$ koulemi vytaženými *bez vracení* z urny s $w$ bílými a
  $b$ černými koulemi.
  $ P(X = k) = (display(binom(w, k)) display(binom(b, n - k))) / display(binom(w + b, n)) $
  pro celá čísla $0 <= k <= w$, $0 <= n - k <= b$, jinak $P(X = k) = 0$.
]

#karticka(id: "hypergeometricke-momenty", druh: "tvrzeni")[
  Hypergeometrické rozdělení $HGeom(w, b, n)$: střední hodnota a rozptyl
][
  Pro $X sim HGeom(w, b, n)$ s $w + b >= 2$ označme $p = w \/ (w + b)$ a
  $q = 1 - p$. Pak
  $ Ev(X) = n p = (n w) / (w + b), quad
    Var(X) = (w + b - n) / (w + b - 1) n p q, $
  tj. rozptyl binomického rozdělení vynásobený korekcí pro konečnou populaci.
  Odvození: indikátory a linearita; tahy jsou závislé, proto rozptyl obsahuje
  kovariance.
]

#karticka(id: "diskretni-rovnomerne", druh: "definice")[
  Diskrétní rovnoměrné rozdělení $DUnif(C)$: příběh a pravděpodobnostní funkce
][
  $X sim DUnif(C)$ je náhodně vybraný prvek konečné neprázdné množiny čísel $C$,
  všechny prvky stejně pravděpodobné.
  $ P(X = x) = 1 / (|C|), quad x in C. $
  Pro $C = {1, ..., n}$ je $Ev(X) = (n + 1) \/ 2$.
]

#karticka(id: "geometricke", druh: "definice")[
  Geometrické rozdělení $Geom(p)$: příběh a pravděpodobnostní funkce
][
  $X sim Geom(p)$, $p in (0, 1)$, je počet *neúspěchů před prvním úspěchem*
  v nezávislých pokusech s pravděpodobností úspěchu $p$. Pro $q = 1 - p$ je
  $ P(X = k) = p q^k, quad k in {0, 1, 2, ...}. $
  Platí $P(X >= k) = q^k$. Je to jediné bezpaměťové diskrétní rozdělení
  s hodnotami v ${0, 1, 2, ...}$.
]

#karticka(id: "geometricke-momenty", druh: "tvrzeni")[
  Geometrické rozdělení $Geom(p)$: střední hodnota, rozptyl a MGF
][
  Pro $X sim Geom(p)$, $p in (0, 1)$ a $q = 1 - p$ je
  $ Ev(X) = q / p, quad Var(X) = q / p^2, quad M(t) = p / (1 - q e^t)
    quad "pro" q e^t < 1, $
  kde $M$ je MGF.
]

#karticka(id: "prvni-uspech", druh: "definice")[
  Rozdělení prvního úspěchu $FS(p)$: příběh, pravděpodobnostní funkce a momenty
][
  $X sim FS(p)$, $p in (0, 1)$, je počet pokusů *včetně* prvního úspěchu
  (First Success) v nezávislých pokusech s pravděpodobností úspěchu $p$.
  Pro $q = 1 - p$ je
  $ P(X = k) = p q^(k - 1), quad k in {1, 2, ...}. $
  $X - 1 sim Geom(p)$, proto $Ev(X) = 1 \/ p$ a $Var(X) = q \/ p^2$.
]

#karticka(id: "negativne-binomicke", druh: "definice")[
  Negativně binomické rozdělení $NBin(r, p)$: příběh a pravděpodobnostní funkce
][
  $X sim NBin(r, p)$, kde $r in NN$ a $p in (0, 1)$, je počet
  *neúspěchů před #box[$r$-tým] úspěchem* v nezávislých pokusech
  s pravděpodobností úspěchu $p$ (pevný počet úspěchů, s vracením).
  Pro $q = 1 - p$ je
  $ P(X = k) = binom(r + k - 1, r - 1) p^r q^k, quad k in {0, 1, 2, ...}. $
]

#karticka(id: "negativne-binomicke-momenty", druh: "tvrzeni")[
  Negativně binomické rozdělení $NBin(r, p)$: střední hodnota, rozptyl a MGF
][
  Pro $X sim NBin(r, p)$, $r in NN$, $p in (0, 1)$ a $q = 1 - p$ je
  $ Ev(X) = (r q) / p, quad Var(X) = (r q) / p^2,
    quad M(t) = (p / (1 - q e^t))^r quad "pro" q e^t < 1, $
  kde $M$ je MGF. Odvození: $X$ je součet $r$ i.i.d. $Geom(p)$.
]

#karticka(id: "negativne-hypergeometricke", druh: "definice")[
  Negativně hypergeometrické rozdělení $NHGeom(w, b, r)$: příběh,
  pravděpodobnostní funkce, střední hodnota a rozptyl
][
  Z urny s $w$ bílými a $b$ černými koulemi ($w in NN$, $b in NN_0$) taháme bez
  vracení, dokud nemáme $r$ bílých, $r in {1, ..., w}$. $X sim NHGeom(w, b, r)$
  je počet černých koulí tažených před #box[$r$-tou] bílou.
  $ P(X = k) = (display(binom(r + k - 1, r - 1)) display(binom(w + b - r - k, w - r)))
    / display(binom(w + b, w)), quad k in {0, 1, ..., b}, $
  $ Ev(X) = (r b) / (w + 1), quad
    Var(X) = (r b (w + b + 1) (w - r + 1)) / ((w + 1)^2 (w + 2)). $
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
  $X sim Pois(lambda)$, $lambda > 0$, je přibližný počet nastalých jevů, je-li
  jevů mnoho, každý má malou pravděpodobnost a jsou nezávislé nebo slabě
  závislé (Poissonovo paradigma); přesně počet příchodů Poissonova procesu
  s intenzitou $lambda$ v intervalu délky 1.
  $ P(X = k) = (e^(-lambda) lambda^k) / k!, quad k in {0, 1, 2, ...}. $
]

#karticka(id: "poissonovo-momenty", druh: "tvrzeni")[
  Poissonovo rozdělení $Pois(lambda)$: střední hodnota, rozptyl a MGF
][
  Pro $X sim Pois(lambda)$, $lambda > 0$, je
  $ Ev(X) = Var(X) = lambda, quad M(t) = exp(lambda (e^t - 1)), $
  kde $M$ je MGF. MGF plyne z Taylorovy řady exponenciály:
  $ M(t) = sum_(k = 0)^oo e^(t k) (e^(-lambda) lambda^k) / k!
    = e^(-lambda) e^(lambda e^t). $
]

#karticka(id: "multinomicke", druh: "definice")[
  Multinomické rozdělení $Mult_k (n, bold(p))$: příběh, pravděpodobnostní funkce a
  momenty
][
  $(X_1, ..., X_k) sim Mult_k (n, bold(p))$, kde $n in NN$ a
  $bold(p) = (p_1, ..., p_k)$ s $p_j >= 0$, $p_1 + dots.c + p_k = 1$, jsou počty
  objektů v $k$ kategoriích, když každý z $n$ objektů nezávisle padne do
  kategorie $j$ s pravděpodobností $p_j$.
  $ P(X_1 = n_1, ..., X_k = n_k) = n! / (n_1 ! dots.c n_k !) p_1^(n_1) dots.c p_k^(n_k) $
  pro $n_j in NN_0$ s $n_1 + dots.c + n_k = n$, jinak je pravděpodobnost 0.
  $X_j sim Bin(n, p_j)$, $Cov(X_i, X_j) = -n p_i p_j$ pro $i != j$.
]

// ===== Spojitá rozdělení =====

#karticka(id: "rovnomerne", druh: "definice")[
  Rovnoměrné rozdělení $Unif(a, b)$: příběh, hustota a momenty
][
  $X sim Unif(a, b)$, $a < b$, je „zcela náhodné“ číslo z intervalu $(a, b)$;
  pravděpodobnost je úměrná délce.
  $ f(x) = 1 / (b - a), quad x in (a, b), $
  $ Ev(X) = (a + b) / 2, quad Var(X) = (b - a)^2 / 12, quad
    M(t) = (e^(t b) - e^(t a)) / (t (b - a)) quad (t != 0), $
  kde $M$ je MGF, $M(0) = 1$.
]

#karticka(id: "normalni", druh: "definice")[
  Normální rozdělení $N(mu, sigma^2)$: hustota a momenty
][
  Pro $X sim N(mu, sigma^2)$, $mu in RR$, $sigma > 0$, je
  $ f(x) = 1 / (sigma sqrt(2 pi)) exp(-(x - mu)^2 / (2 sigma^2)), quad x in RR, $
  $ Ev(X) = mu, quad Var(X) = sigma^2, quad M(t) = exp(mu t + (sigma^2 t^2) / 2), $
  kde $M$ je MGF. Proč je důležité: podle centrální limitní věty aproximuje
  rozdělení součtu mnoha i.i.d. veličin.
]

#karticka(id: "normalni-momenty-vyssi", druh: "tvrzeni")[
  Momenty standardního normálního rozdělení
][
  Pro $Z sim N(0, 1)$ jsou liché momenty nulové a pro $n in NN$
  $ Ev(Z^(2 n)) = (2n)! / (2^n n!) = 1 dot 3 dot 5 dots.c (2n - 1). $
  Speciálně $Ev(Z^2) = 1$, $Ev(Z^4) = 3$, proto je špičatost
  $Kurt(Z) = Ev(Z^4) - 3 = 0$ (s definicí špičatosti z knihy). Plyne z MGF
  $ e^(t^2 \/ 2) = sum_(n = 0)^oo t^(2n) / (2^n n!). $
]

#karticka(id: "lognormalni", druh: "definice")[
  Lognormální rozdělení s parametry $mu$, $sigma^2$: definice, hustota a momenty
][
  $Y = e^X$, kde #box($X sim N(mu, sigma^2)$), $mu in RR$, $sigma > 0$
  (logaritmus je normální).
  $ f(y) = 1 / (y sigma sqrt(2 pi)) exp(-(log y - mu)^2 / (2 sigma^2)), quad y > 0, $
  $ Ev(Y) = theta = exp(mu + sigma^2 / 2), quad Var(Y) = theta^2 (e^(sigma^2) - 1). $
  Všechny momenty existují,
  $ Ev(Y^n) = exp(n mu + (n^2 sigma^2) / 2), $
  ale MGF ne.
]

#karticka(id: "exponencialni", druh: "definice")[
  Exponenciální rozdělení $Expo(lambda)$: příběh, hustota a momenty
][
  $X sim Expo(lambda)$, $lambda > 0$, je doba čekání na první příchod
  v Poissonově procesu s intenzitou $lambda$; spojitá obdoba geometrického
  rozdělení, jediné bezpaměťové spojité rozdělení na $(0, oo)$.
  $ f(x) = lambda e^(-lambda x), quad x > 0, $
  $ Ev(X) = 1 / lambda, quad Var(X) = 1 / lambda^2,
    quad M(t) = lambda / (lambda - t) quad "pro" t < lambda, $
  kde $M$ je MGF.
]

#karticka(id: "weibullovo", druh: "definice")[
  Weibullovo rozdělení $Wei(lambda, gamma)$: definice, hustota, střední hodnota a
  rozptyl
][
  $T = X^(1 \/ gamma) sim Wei(lambda, gamma)$, kde #box($X sim Expo(lambda)$) a
  $lambda, gamma > 0$; naopak $T^gamma sim Expo(lambda)$.
  $ f(t) = gamma lambda exp(-lambda t^gamma) t^(gamma - 1), quad t > 0, $
  $ Ev(T) = mu = Gamma(1 + 1 \/ gamma) / lambda^(1 \/ gamma), quad
    Var(T) = Gamma(1 + 2 \/ gamma) / lambda^(2 \/ gamma) - mu^2, $
  kde $Gamma$ je gama funkce. Pro $gamma = 1$ jde o $Expo(lambda)$.
]

#karticka(id: "logisticke-rayleighovo", druh: "definice")[
  Logistické a Rayleighovo rozdělení: distribuční funkce, hustota a generování
  logistického rozdělení z rovnoměrného
][
  Logistické rozdělení (Logistic):
  $ F(x) = e^x / (1 + e^x), quad f(x) = e^x / (1 + e^x)^2, quad x in RR. $
  Rayleighovo rozdělení (Rayleigh):
  $ F(x) = 1 - exp(-x^2 / 2), quad f(x) = x exp(-x^2 / 2), quad x > 0. $
  Z univerzality rovnoměrného rozdělení: pro $U sim Unif(0, 1)$ má
  $log(U \/ (1 - U))$ logistické rozdělení ($u |-> log(u \/ (1 - u))$ je
  inverze logistické distribuční funkce).
]

#karticka(id: "gama", druh: "definice")[
  Gama rozdělení $Gam(a, lambda)$: příběh a hustota
][
  Pro $Y sim Gam(a, lambda)$, $a > 0$, $lambda > 0$, je
  $ f(y) = 1 / Gamma(a) (lambda y)^a e^(-lambda y) 1 / y, quad y > 0, $
  kde $Gamma$ je gama funkce. Pro $a in NN$ je $Y$ doba čekání na
  #box[$a$-tý] příchod v Poissonově procesu s intenzitou $lambda$, tj. součet
  $a$ i.i.d. $Expo(lambda)$; spojitá obdoba negativně binomického rozdělení.
  $Gam(1, lambda) = Expo(lambda)$.
]

#karticka(id: "gama-momenty", druh: "tvrzeni")[
  Gama rozdělení $Gam(a, lambda)$: střední hodnota, rozptyl a MGF
][
  Pro $Y sim Gam(a, lambda)$, $a > 0$, $lambda > 0$, je
  $ Ev(Y) = a / lambda, quad Var(Y) = a / lambda^2,
    quad M(t) = (lambda / (lambda - t))^a quad "pro" t < lambda, $
  kde $M$ je MGF. Součet nezávislých $Gam(a, lambda)$ a $Gam(b, lambda)$,
  $b > 0$, je $Gam(a + b, lambda)$.
]

#karticka(id: "beta", druh: "definice")[
  Beta rozdělení $BetaR(a, b)$: hustota, momenty a použití
][
  Pro $X sim BetaR(a, b)$, $a, b > 0$, je
  $ f(x) = (Gamma(a + b)) / (Gamma(a) Gamma(b)) x^(a - 1) (1 - x)^(b - 1),
    quad 0 < x < 1, $
  $ Ev(X) = mu = a / (a + b), quad Var(X) = (mu (1 - mu)) / (a + b + 1), $
  kde $Gamma$ je gama funkce. Použití:
  - apriorní rozdělení pravděpodobnosti (konjugované k binomickému),
  - #box[$j$-tá] pořadová statistika $n$ i.i.d. $Unif(0, 1)$ je
    $BetaR(j, n - j + 1)$,
  - $G_a \/ (G_a + G_b) sim BetaR(a, b)$ pro nezávislé $G_a sim Gam(a, lambda)$,
    $G_b sim Gam(b, lambda)$, $lambda > 0$.

  $BetaR(1, 1) = Unif(0, 1)$.
]

#karticka(id: "chi-kvadrat-prehled", druh: "definice")[
  Rozdělení chí-kvadrát $chi_n^2$: definice, hustota a momenty
][
  Pro $n in NN$ je $chi_n^2$ rozdělení součtu čtverců $n$ i.i.d. $N(0, 1)$.
  Je to $Gam(n\/2, 1\/2)$. Pro $X sim chi_n^2$ je
  $ f(x) = 1 / (2^(n \/ 2) Gamma(n \/ 2)) x^(n \/ 2 - 1) e^(-x \/ 2), quad x > 0, $
  $ Ev(X) = n, quad Var(X) = 2 n, $
  kde $Gamma$ je gama funkce.
]

#karticka(id: "studentovo-prehled", druh: "definice")[
  Studentovo rozdělení $t_n$: definice, hustota a momenty
][
  $T = Z \/ sqrt(V \/ n) sim t_n$, kde $n in NN$ a $Z sim N(0, 1)$,
  $V sim chi_n^2$ jsou nezávislé.
  $ f(t) = Gamma((n + 1) \/ 2) / (sqrt(n pi) Gamma(n \/ 2)) (1 + t^2 / n)^(-(n + 1) \/ 2),
    quad t in RR, $
  kde $Gamma$ je gama funkce. $Ev(T) = 0$ pro $n > 1$, $Var(T) = n \/ (n - 2)$
  pro $n > 2$. Pro $n -> oo$ se blíží $N(0, 1)$.
]

#karticka(id: "cauchyho", druh: "definice")[
  Cauchyho rozdělení: definice, hustota a momenty
][
  Podíl $X \/ Y$ dvou i.i.d. $N(0, 1)$; je to $t_1$.
  $ f(x) = 1 / (pi (1 + x^2)), quad x in RR. $
  Nemá střední hodnotu (ani rozptyl a MGF). Průměr $n$ i.i.d. Cauchyho veličin
  má opět stejné Cauchyho rozdělení, takže výběrový průměr nekonverguje;
  předpoklad konečné střední hodnoty v zákoně velkých čísel není splněn.
]

#karticka(id: "vicerozmerne-normalni-prehled", druh: "definice")[
  Vícerozměrné normální rozdělení: definice a hlavní vlastnosti
][
  Vektor $(X_1, ..., X_k)$, jehož každá lineární kombinace
  $t_1 X_1 + dots.c + t_k X_k$ má normální rozdělení; konstantu (rozptyl 0)
  přitom považujeme za normálně rozdělenou.
  - Je určeno vektorem středních hodnot a kovarianční maticí.
  - Marginály a podvektory jsou normální (MVN).
  - Uvnitř MVN vektoru nekorelovanost implikuje nezávislost.
]

#karticka(id: "distribucni-funkce-prehled", druh: "tvrzeni")[
  Distribuční funkce rozdělení $Unif(a, b)$, $Expo(lambda)$, $Wei(lambda, gamma)$,
  $Geom(p)$ a $FS(p)$
][
  Pro $a < b$, $lambda, gamma > 0$, $p in (0, 1)$ a $q = 1 - p$:
  - $Unif(a, b)$: $F(x) = (x - a) \/ (b - a)$ pro $a <= x <= b$,
  - $Expo(lambda)$: $F(x) = 1 - e^(-lambda x)$ pro $x > 0$,
  - $Wei(lambda, gamma)$: $F(t) = 1 - e^(-lambda t^gamma)$ pro $t > 0$,
  - $Geom(p)$: $P(X <= k) = 1 - q^(k + 1)$ pro $k in {0, 1, 2, ...}$,
  - $FS(p)$: $P(X <= k) = 1 - q^k$ pro $k in {1, 2, ...}$.
]

// ===== Vztahy mezi rozděleními =====

#karticka(id: "specialni-pripady-rozdeleni", druh: "tvrzeni")[
  Která pojmenovaná rozdělení jsou speciálními případy jiných?
][
  Pro $p in (0, 1)$, $lambda > 0$ a $n in NN$:
  - $Bern(p) = Bin(1, p)$,
  - $Geom(p) = NBin(1, p)$,
  - $Expo(lambda) = Gam(1, lambda) = Wei(lambda, 1)$,
  - $Unif(0, 1) = BetaR(1, 1)$,
  - $chi_n^2 = Gam(n \/ 2, 1 \/ 2)$,
  - Cauchyho rozdělení je $t_1$.
]

#karticka(id: "vztah-bin-pois", druh: "tvrzeni")[
  Vztahy binomického a Poissonova rozdělení
][
  - *Limita*: $Bin(n, p) -> Pois(lambda)$ pro $n -> oo$, $p -> 0$, $n p -> lambda$,
    kde $lambda > 0$.
  - *Podmínění*: pro nezávislé $X sim Pois(lambda_1)$, $Y sim Pois(lambda_2)$,
    $lambda_1, lambda_2 > 0$, je
    #box($X|X + Y = n sim Bin(n, lambda_1 \/ (lambda_1 + lambda_2))$).
  - *Slepice a vejce*: je-li $N sim Pois(lambda)$ a $X|N sim Bin(N, p)$,
    $p in (0, 1)$, pak $X sim Pois(lambda p)$ a je nezávislá na
    #box($N - X sim Pois(lambda q)$), kde $q = 1 - p$.
]

#karticka(id: "vztah-hgeom-bin", druh: "tvrzeni")[
  Vztahy hypergeometrického a binomického rozdělení
][
  - *Limita*: $HGeom(w, b, n) -> Bin(n, p)$ pro $w + b -> oo$ při pevném $n$ a
    pevném #box($p = w \/ (w + b) in (0, 1)$).
  - *Podmínění*: pro nezávislé $X sim Bin(n, p)$, $Y sim Bin(m, p)$,
    $p in (0, 1)$, je #box($X|X + Y = r sim HGeom(n, m, r)$).
]

#karticka(id: "vztah-geom-expo", druh: "tvrzeni")[
  Vztahy geometrického a exponenciálního rozdělení a negativně binomického a
  gama rozdělení
][
  - Exponenciální je spojitou limitou geometrického: jsou-li pokusy každých
    $1\/n$ jednotky času s $p = lambda \/ n$, $lambda > 0$, konverguje doba do
    prvního úspěchu pro $n -> oo$ k $Expo(lambda)$.
  - Gama je spojitou obdobou negativně binomického (součet i.i.d.
    exponenciálních místo geometrických).
  - Směsi: je-li $Y|lambda sim Pois(lambda)$ a $lambda sim Expo(b)$, je
    #box($Y sim Geom(b \/ (b + 1))$), a je-li $lambda sim Gam(r, b)$, je
    #box($Y sim NBin(r, b \/ (b + 1))$) (zde $b > 0$, $r in NN$).
]

#karticka(id: "vztah-pois-expo-gama", druh: "tvrzeni")[
  Jak spojuje Poissonův proces pojmenovaná rozdělení?
][
  V Poissonově procesu s intenzitou $lambda > 0$, kde $N(t)$ je počet příchodů
  v $(0, t]$ a $T_j$ čas #box[$j$-tého] příchodu:
  - $N(t) sim Pois(lambda t)$, doby mezi příchody jsou i.i.d. $Expo(lambda)$,
    $T_n sim Gam(n, lambda)$,
  - pro $0 < s < t$ je #box($N(s) | N(t) = n sim Bin(n, s \/ t)$),
  - za podmínky $N(t) = n$ mají $T_1, ..., T_n$ rozdělení pořadových statistik
    $n$ i.i.d. $Unif(0, t)$, tedy $T_j \/ t sim BetaR(j, n - j + 1)$,
  - pro nezávislé procesy s intenzitami $lambda_1, lambda_2$ má počet příchodů
    typu 1 před prvním (resp. #box[$r$-tým]) příchodem typu 2 rozdělení
    #box($Geom(lambda_2 \/ (lambda_1 + lambda_2))$)
    (resp. #box($NBin(r, lambda_2 \/ (lambda_1 + lambda_2))$)).
]

#karticka(id: "vztah-beta-gama", druh: "tvrzeni")[
  Vztahy beta a gama rozdělení
][
  Pro nezávislé $X sim Gam(a, lambda)$ a $Y sim Gam(b, lambda)$, $a, b, lambda > 0$,
  je #box($X + Y sim Gam(a + b, lambda)$), #box($X \/ (X + Y) sim BetaR(a, b)$)
  a tyto dvě veličiny jsou nezávislé (banka a pošta). Odtud pro beta funkci
  $ beta(a, b) = integral_0^1 x^(a - 1) (1 - x)^(b - 1) dif x
    = (Gamma(a) Gamma(b)) / Gamma(a + b), $
  kde $Gamma$ je gama funkce, a pro $W sim BetaR(a, b)$ je
  $Ev(W) = a \/ (a + b)$.
]

#karticka(id: "konjugovana-rozdeleni", druh: "tvrzeni")[
  Konjugovaná apriorní rozdělení v knize
][
  - *Beta–binomické*: $p sim BetaR(a, b)$, $X|p sim Bin(n, p)$
    $=> p|X = k sim BetaR(a + k, b + n - k)$.
  - *Gama–Poissonovo*: $lambda sim Gam(r_0, b_0)$, $Y|lambda sim Pois(lambda t)$
    $=> lambda|Y = y sim Gam(r_0 + y, b_0 + t)$.
  - *Normální–normální*: $theta sim N(mu, tau^2)$, $Y|theta sim N(theta, sigma^2)$
    se známými $mu$, $tau^2 > 0$, $sigma^2 > 0$
    $ => quad theta|Y = y sim N((y \/ sigma^2 + mu \/ tau^2) / (1 \/ sigma^2 + 1 \/ tau^2),
      1 / (1 \/ sigma^2 + 1 \/ tau^2)). $
  Zde $a, b, r_0, b_0, t > 0$ a $n in NN$.
]

#karticka(id: "diagram-vztahu", druh: "tvrzeni")[
  Jakými operacemi jsou spojena rozdělení v diagramu vztahů z kapitoly 8?
][
  - *Limita*: $HGeom -> Bin$, $Bin -> Pois$, $NBin -> Gam$ (a $Geom -> Expo$).
  - *Podmínění*: $Bin$ za podmínky součtu dává $HGeom$, $Pois$ za podmínky
    součtu dává $Bin$.
  - *Konjugovanost*: $BetaR$ s $Bin$, $Gam$ s $Pois$.
  - *Poissonův proces*: spojuje $Pois$ (počty) s $Gam$ a $Expo$ (časy).
  - *Banka a pošta*: spojuje $Gam$ a $BetaR$.

  Speciální případy: $Bern$ v $Bin$, $Unif$ v $BetaR$, $Expo$ v $Gam$, $Geom$
  v $NBin$.
]

#karticka(id: "ktere-rozdeleni", druh: "postup")[
  Jak poznat, které pojmenované rozdělení má počet nebo doba v úloze?
][
  Hledat příběh:
  - počet úspěchů v pevném počtu pokusů: binomické (s vracením),
    hypergeometrické (bez vracení),
  - počet neúspěchů do #box[$r$-tého] úspěchu: geometrické ($r = 1$), negativně
    binomické, negativně hypergeometrické (bez vracení),
  - počet vzácných jevů: Poissonovo,
  - doba čekání ve spojitém čase: exponenciální (první příchod), gama
    (#box[$n$-tý] příchod),
  - pravděpodobnost nebo podíl v $(0, 1)$: beta,
  - součet nebo průměr mnoha i.i.d. veličin: přibližně normální.
]
