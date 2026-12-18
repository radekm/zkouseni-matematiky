#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 6: Stochastické procesy (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 11–13: Markovovy řetězce, Monte Carlo pomocí Markovových řetězců
  (MCMC), Poissonovy procesy. Markovovy řetězce mají jako v knize konečný
  stavový prostor ${1, ..., M}$ (v některých příkladech ${0, ..., M}$) a jsou
  homogenní v čase.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN = {1, 2, ...}$ označuje kladná celá čísla a $NN_0 = {0, 1, 2, ...}$
  přirozená čísla včetně nuly.
  Definice Poissonova procesu, doby mezi příchody a dualita počtu a času jsou
  v balíčku 3.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Bern = math.op("Bern")
#let Bin = math.op("Bin")
#let Geom = math.op("Geom")
#let FS = math.op("FS")
#let NBin = math.op("NBin")
#let Pois = math.op("Pois")
#let Unif = math.op("Unif")
#let Expo = math.op("Expo")
#let Gam = math.op("Gamma")
#let BetaR = math.op("Beta")
#let Wei = math.op("Wei")
#let area = math.op("area")
#let vol = math.op("volume")

// ===== 11. Markovovy řetězce =====

#karticka(id: "markovuv-retezec", druh: "definice")[
  Definice Markovova řetězce
][
  Posloupnost náhodných veličin $X_0, X_1, X_2, ...$ s hodnotami ve stavovém
  prostoru ${1, 2, ..., M}$ je Markovův řetězec (Markov chain), jestliže pro
  všechna $n >= 0$
  $ P(X_(n + 1) = j|X_n = i, X_(n - 1) = i_(n - 1), ..., X_0 = i_0)
    = P(X_(n + 1) = j|X_n = i). $
  Markovova vlastnost: za podmínky přítomnosti jsou minulost a budoucnost
  podmíněně nezávislé.
]

#karticka(id: "rozsireni-stavoveho-prostoru", druh: "postup")[
  Jak udělat Markovův řetězec z procesu $X_0, X_1, ...$, ve kterém
  $X_(n + 1)$ závisí na $X_n$ i na $X_(n - 1)$?
][
  Rozšířit stavový prostor: stavem bude dvojice posledních dvou hodnot,
  $ Y_n = (X_(n - 1), X_n), quad n >= 1. $
  Pak $Y_1, Y_2, ...$ je Markovův řetězec na množině dvojic stavů (například
  počasí, které závisí na dnešku i včerejšku). Závislost na posledních $k$
  hodnotách se řeší stejně $k$-ticemi.
]

#karticka(id: "matice-prechodu", druh: "definice")[
  Definice matice přechodu
][
  Nechť $X_0, X_1, ...$ je Markovův řetězec se stavy ${1, ..., M}$ a
  $q_(i j) = P(X_(n + 1) = j|X_n = i)$ je pravděpodobnost přechodu ze stavu $i$
  do stavu $j$. Matice $Q = (q_(i j))$ typu $M times M$ je matice přechodu
  (transition matrix) řetězce.

  Je nezáporná a součet každého řádku je 1; $i$-tý řádek je podmíněná
  pravděpodobnostní funkce $X_(n + 1)$ za podmínky $X_n = i$.
]

#karticka(id: "n-krokove-pravdepodobnosti", druh: "tvrzeni")[
  Pravděpodobnosti přechodu za $n$ kroků a rozdělení $X_n$
][
  - Pravděpodobnost přechodu z $i$ do $j$ za $n$ kroků
    $q_(i j)^((n)) = P(X_n = j|X_0 = i)$ je prvek $(i, j)$ matice $Q^n$.
  - Je-li $bold(t) = (t_1, ..., t_M)$, $t_i = P(X_0 = i)$, řádkový vektor
    počátečního rozdělení, pak marginální rozdělení $X_n$ je $bold(t) Q^n$.
]

#karticka(id: "rekurentni-a-tranzientni-stav", druh: "definice")[
  Definice rekurentního a tranzientního stavu
][
  Stav $i$ Markovova řetězce je *rekurentní* (recurrent), jestliže řetězec
  startující v $i$ se do $i$ s pravděpodobností 1 někdy vrátí. Jinak je stav
  *tranzientní* (transient), tj. s kladnou pravděpodobností se do $i$ už nikdy
  nevrátí.
]

#karticka(id: "navraty-do-tranzientniho-stavu", druh: "tvrzeni")[
  Rozdělení počtu návratů do tranzientního stavu
][
  Nechť $i$ je tranzientní stav a $p > 0$ je pravděpodobnost, že se řetězec
  startující v $i$ do $i$ už nikdy nevrátí. Pak počet návratů do $i$ při
  startu z $i$ má rozdělení $Geom(p)$.

  Důsledek: řetězec po konečném počtu návštěv tranzientní stav navždy opustí.
]

#karticka(id: "ireducibilni-retezec", druh: "definice")[
  Definice ireducibilního řetězce
][
  Markovův řetězec s maticí přechodu $Q$ je ireducibilní (irreducible), jestliže
  se z každého stavu $i$ lze dostat do každého stavu $j$ v konečném počtu kroků
  s kladnou pravděpodobností, tj. pro všechna $i$, $j$ existuje $n in NN$, pro
  něž je prvek $(i, j)$ matice $Q^n$ kladný. Jinak je řetězec reducibilní.
]

#karticka(id: "ireducibilni-rekurentni", druh: "tvrzeni")[
  Rekurence stavů ireducibilního řetězce
][
  V ireducibilním Markovově řetězci s konečným stavovým prostorem jsou všechny
  stavy rekurentní.

  Opak neplatí: reducibilní řetězec může mít všechny stavy rekurentní, například
  když se skládá ze dvou „ostrůvků“ stavů, mezi kterými se nelze pohybovat.
]

#karticka(id: "perioda", druh: "definice")[
  Definice periody stavu, periodického a aperiodického řetězce
][
  Perioda stavu $i$ je největší společný dělitel všech $n$, pro něž je prvek
  $(i, i)$ matice $Q^n$ kladný (možné délky návratu do $i$). Nelze-li se do $i$
  vrátit, je perioda $oo$. Stav je *aperiodický*, má-li periodu 1, jinak
  *periodický*. Řetězec je aperiodický, jsou-li aperiodické všechny jeho stavy.
]

#karticka(id: "perioda-ireducibilni", druh: "tvrzeni")[
  Periody stavů ireducibilního řetězce
][
  V ireducibilním Markovově řetězci mají všechny stavy stejnou periodu.

  Ke kontrole aperiodicity ireducibilního řetězce proto stačí určit periodu
  jednoho stavu.
]

#karticka(id: "ruinovani-a-kupony-jako-retezec", druh: "tvrzeni")[
  Klasifikace stavů ruinování hráče a sběratele kupónů jako Markovových řetězců
][
  - *Ruinování hráče*: $X_n$ je jmění hráče A ve stavovém prostoru
    ${0, 1, ..., N}$, kde $N$ je celkové jmění obou hráčů; v každém kole
    vyhraje 1 s pravděpodobností $p in (0, 1)$, jinak 1 prohraje; ve stavech 0 a $N$ zůstane navždy.
    Stavy 0 a $N$ jsou rekurentní, ostatní tranzientní; řetězec je
    reducibilní. Stavy 0 a $N$ mají periodu 1, ostatní periodu 2.
  - *Sběratel kupónů* s $C$ druhy kupónů: $X_n$ je počet různých druhů po
    $n$ pokusech, stavový prostor ${0, 1, ..., C}$. Stav $C$ je rekurentní,
    ostatní tranzientní; řetězec je reducibilní. Stav 0 má periodu $oo$,
    ostatní periodu 1.
]

#karticka(id: "stacionarni-rozdeleni", druh: "definice")[
  Definice stacionárního rozdělení
][
  Řádkový vektor $bold(s) = (s_1, ..., s_M)$ s $s_i >= 0$ a $sum_i s_i = 1$ je
  stacionární rozdělení (stationary distribution) řetězce s maticí přechodu $Q$,
  jestliže
  $ sum_i s_i q_(i j) = s_j quad "pro všechna" j, quad "tj." quad bold(s) Q = bold(s). $
  Startuje-li řetězec ze stacionárního rozdělení, má ho i v každém dalším kroku.
]

#karticka(id: "stacionarni-marginalni-ne-podminene", druh: "postup")[
  Startuje-li Markovův řetězec $X_0, X_1, ...$ ze stacionárního rozdělení,
  jsou veličiny $X_n$ nezávislé, nebo dokonce stejné? Jaká je častá chyba?
][
  Ani jedno. Je-li $bold(s)$ stacionární rozdělení řetězce s maticí přechodu
  $Q$ a $X_0$ má rozdělení $bold(s)$, mají všechny $X_n$ stejné *marginální*
  rozdělení $bold(s)$. Podmíněné rozdělení $X_n$ za podmínky #box[$X_(n - 1) = i$] je
  ale dál $i$-tý řádek $Q$, který se od $bold(s)$ obecně liší, takže $X_n$
  nejsou nezávislé.

  Častá chyba: ze stejného rozdělení usuzovat, že jsou stejné samotné veličiny
  $X_n$ (záměna veličiny s jejím rozdělením, sympathetic magic).
]

#karticka(id: "dvoustavovy-retezec", druh: "tvrzeni")[
  Stacionární rozdělení Markovova řetězce se dvěma stavy
][
  Nechť řetězec se stavy ${1, 2}$ má matici přechodu
  $ Q = mat(1 - a, a; b, 1 - b), quad 0 < a < 1, quad 0 < b < 1. $
  Pak má jediné stacionární rozdělení
  $ bold(s) = (b / (a + b), a / (a + b)), $
  tj. $bold(s)$ je úměrné $(b, a)$. Obě rovnice soustavy $bold(s) Q = bold(s)$
  se zjednoduší na $a s_1 = b s_2$.
]

#karticka(id: "existence-stacionarniho-rozdeleni", druh: "veta")[
  Existence a jednoznačnost stacionárního rozdělení
][
  Markovův řetězec s konečným stavovým prostorem má vždy aspoň jedno
  stacionární rozdělení. Je-li ireducibilní, má jediné stacionární rozdělení
  a v něm má každý stav kladnou pravděpodobnost.

  Plyne z Perronovy–Frobeniovy věty. Reducibilní řetězec (například ruinování
  hráče) může mít stacionárních rozdělení nekonečně mnoho.
]

#karticka(id: "konvergence-ke-stacionarnimu", druh: "veta")[
  Konvergence ke stacionárnímu rozdělení
][
  Nechť $X_0, X_1, ...$ je ireducibilní a aperiodický Markovův řetězec se
  stacionárním rozdělením $bold(s)$ a maticí přechodu $Q$. Pak
  $P(X_n = i) -> s_i$ pro $n -> oo$ nezávisle na počátečním rozdělení. Maticově:
  $Q^n$ konverguje k matici, jejíž každý řádek je $bold(s)$.

  Řetězec je ireducibilní a aperiodický, právě když má nějaká mocnina $Q^m$
  všechny prvky kladné.
]

#karticka(id: "stredni-doba-navratu", druh: "veta")[
  Střední doba návratu do stavu
][
  Nechť $X_0, X_1, ...$ je ireducibilní Markovův řetězec se stacionárním
  rozdělením $bold(s)$ a $r_i$ je střední doba návratu do stavu $i$ při startu
  z $i$. Pak
  $ s_i = 1 / r_i. $
]

#karticka(id: "pagerank", druh: "definice")[
  Google PageRank
][
  Web s $M$ stránkami: náhodný surfař klikne na rovnoměrně náhodný odkaz
  aktuální stránky, ze stránky bez odkazů jde na rovnoměrně náhodnou stránku;
  $Q$ je matice přechodu tohoto řetězce. Googlova matice je
  $ G = alpha Q + (1 - alpha) J / M, quad 0 < alpha < 1, $
  kde $J$ je matice $M times M$ ze samých jedniček (s pravděpodobností
  $1 - alpha$ se surfař přenese na rovnoměrně náhodnou stránku). $G$ má kladné
  prvky a součty řádků 1, takže řetězec je ireducibilní a aperiodický a má
  jediné stacionární rozdělení $bold(s)$, PageRank; $s_j$ měří důležitost
  stránky $j$.

  Počítá se iterací $bold(t) G^n -> bold(s)$ z libovolného počátečního
  rozdělení $bold(t)$. Brin a Page volili $alpha = 0.85$; menší $alpha$
  zrychluje konvergenci, ale méně respektuje strukturu webu.
]

#karticka(id: "reverzibilita", druh: "definice")[
  Definice reverzibility (podmínka detailní rovnováhy)
][
  Nechť $Q = (q_(i j))$ je matice přechodu a $bold(s) = (s_1, ..., s_M)$,
  $s_i >= 0$, $sum_i s_i = 1$, splňuje
  $ s_i q_(i j) = s_j q_(j i) quad "pro všechny stavy" i, j. $
  To je podmínka reverzibility neboli detailní rovnováhy (detailed balance) a
  řetězec je reverzibilní vzhledem k $bold(s)$. Spuštěný ze $bold(s)$ vypadá
  stejně v přímém i obráceném čase.
]

#karticka(id: "reverzibilni-je-stacionarni", druh: "tvrzeni")[
  Vztah reverzibility a stacionárního rozdělení
][
  Je-li řetězec s maticí přechodu $Q = (q_(i j))$ reverzibilní vzhledem
  k $bold(s) = (s_1, ..., s_M)$, pak $bold(s)$ je jeho stacionární rozdělení.

  Důkaz: ze součtu řádků $Q$ rovného 1 plyne
  $ sum_i s_i q_(i j) = sum_i s_j q_(j i) = s_j sum_i q_(j i) = s_j. $
]

#karticka(id: "dvojite-stochasticka-matice", druh: "tvrzeni")[
  Stacionární rozdělení řetězce s dvojitě stochastickou maticí přechodu
][
  Je-li součet každého sloupce matice přechodu $Q$ roven 1 (dvojitě
  stochastická matice, doubly stochastic), je rovnoměrné rozdělení
  $(1\/M, ..., 1\/M)$ stacionární. Speciálně to platí pro symetrickou matici
  přechodu.
]

#karticka(id: "nahodna-prochazka-na-grafu", druh: "tvrzeni")[
  Stacionární rozdělení náhodné procházky na neorientovaném grafu
][
  Náhodná procházka po neorientovaném grafu s vrcholy $1, ..., M$ jde z vrcholu
  po rovnoměrně náhodně zvolené hraně, která v něm začíná. Nechť $d_j$ je
  stupeň vrcholu $j$ (počet hran u $j$, smyčka se počítá jednou). Pak má
  procházka stacionární rozdělení úměrné stupňům:
  $ s_j = d_j / (sum_i d_i). $
  Řetězec je reverzibilní: pro sousední $i != j$ je $q_(i j) = 1 \/ d_i$, takže
  $ d_i q_(i j) = 1 = d_j q_(j i), $
  a pro nesousední $i != j$ je $q_(i j) = q_(j i) = 0$.
]

#karticka(id: "retezec-zrozeni-a-zaniku", druh: "tvrzeni")[
  Stacionární rozdělení řetězce zrození a zániku
][
  Řetězec zrození a zániku (birth-death chain) se stavy ${1, ..., M}$ má matici
  přechodu s $q_(i j) > 0$ pro $abs(i - j) = 1$ a $q_(i j) = 0$ pro
  $abs(i - j) >= 2$ (pohyb jen o jeden stav, $q_(i i)$ může být 0). Je
  reverzibilní a stacionární rozdělení splňuje
  $ s_j = (s_1 q_(12) q_(23) dots.c q_(j - 1, j)) / (q_(j, j - 1) q_(j - 1, j - 2) dots.c q_(21))
    quad "pro" j > 1, $
  kde $s_1$ se dopočítá z podmínky $s_1 + dots.c + s_M = 1$.
]

#karticka(id: "ehrenfestuv-model", druh: "tvrzeni")[
  Ehrenfestův model: stacionární rozdělení a chování v dlouhém čase
][
  Ve dvou nádobách je celkem $M$ rozlišitelných částic. V každém kroku se
  vybere rovnoměrně náhodná částice a přesune se do druhé nádoby. Nechť $X_n$
  je počet částic v první nádobě (stavy ${0, 1, ..., M}$). Jde o řetězec
  zrození a zániku a jeho stacionární rozdělení je $Bin(M, 1\/2)$:
  $ s_i = binom(M, i) (1 / 2)^M. $
  Řetězec má periodu 2, takže $P(X_n = i)$ k $s_i$ nekonverguje. Podíl času ve
  stavu $i$ ale konverguje: je-li $I_k$ indikátor jevu $X_k = i$, pak
  s pravděpodobností 1
  $ 1 / n sum_(k = 0)^(n - 1) I_k -> s_i quad "pro" n -> oo. $
]

#karticka(id: "jak-najit-stacionarni", druh: "postup")[
  Jak najít stacionární rozdělení Markovova řetězce?
][
  + Zkusit uhodnout $bold(s)$ a ověřit podmínku reverzibility
    $s_i q_(i j) = s_j q_(j i)$ (symetrická matice $=>$ rovnoměrné, náhodná
    procházka na grafu $=>$ úměrné stupňům, řetězec zrození a zániku
    $=>$ součinový vzorec).
  + Jinak vyřešit soustavu $bold(s) Q = bold(s)$, $sum_i s_i = 1$ (ekvivalentně
    najít levý vlastní vektor $Q$ pro vlastní číslo 1).
]

// ===== 12. Monte Carlo pomocí Markovových řetězců =====

#karticka(id: "myslenka-mcmc", druh: "definice")[
  Hlavní myšlenka MCMC
][
  Monte Carlo pomocí Markovových řetězců (Markov chain Monte Carlo, MCMC):
  sestrojit Markovův řetězec, jehož stacionární rozdělení je rozdělení, ze
  kterého chceme vybírat. Po dlouhém běhu lze hodnoty řetězce použít jako
  přibližné výběry z cílového rozdělení; nejsou ale nezávislé, po sobě jdoucí
  hodnoty jsou obecně korelované.
]

#karticka(id: "metropolis-hastings", druh: "definice")[
  Algoritmus Metropolis–Hastings
][
  Cílové rozdělení $bold(s)$ na ${1, ..., M}$, $s_i > 0$, a matice přechodu
  $P = (p_(i j))$ ireducibilního řetězce, který umíme simulovat. Je-li
  $X_n = i$:
  + navrhnout stav $j$ podle $i$-tého řádku $P$,
  + spočítat pravděpodobnost přijetí
    $ a_(i j) = min((s_j p_(j i)) / (s_i p_(i j)), 1), $
  + s pravděpodobností $a_(i j)$ návrh přijmout ($X_(n + 1) = j$), jinak zůstat
    ($X_(n + 1) = i$).

  Ve jmenovateli nula nevznikne: je-li $p_(i j) = 0$, stav $j$ se z $i$ nikdy
  nenavrhne.
]

#karticka(id: "metropolis-hastings-vlastnosti", druh: "tvrzeni")[
  Proč má řetězec Metropolis–Hastings správné stacionární rozdělení?
][
  Řetězec Metropolis–Hastings je reverzibilní vzhledem k $bold(s)$, proto je
  $bold(s)$ jeho stacionární rozdělení. Pro $i != j$ je
  $s_i q_(i j) = s_i p_(i j) a_(i j) = min(s_i p_(i j), s_j p_(j i))$, což je
  symetrické v $i$, $j$.

  Normalizační konstantu $bold(s)$ není třeba znát, protože se v $s_j \/ s_i$
  zkrátí. Volba návrhového rozdělení silně ovlivňuje rychlost konvergence.
]

#karticka(id: "metropolis-spojity-nahodna-prochazka", druh: "postup")[
  Jak použít algoritmus Metropolis–Hastings ve spojitém stavovém prostoru
  s normálním návrhem a jak zvolit směrodatnou odchylku návrhu?
][
  Cílová hustota $f$ stačí známá až na konstantu. Je-li řetězec v $x$:
  + navrhnout $x' = x + epsilon$, kde $epsilon sim N(0, d^2)$ nezávisle na
    řetězci,
  + hustota návrhu je symetrická, $p(x, x') = p(x', x)$, proto se zkrátí a
    pravděpodobnost přijetí je
    $ a(x, x') = min(f(x') / f(x), 1), $
  + s pravděpodobností $a(x, x')$ přejít do $x'$, jinak zůstat v $x$.

  Volba $d$: při příliš velkém $d$ se návrhy často odmítají (na trace plotu,
  grafu hodnot řetězce v závislosti na kroku, jsou dlouhé rovné úseky), při
  příliš malém dělá řetězec malé kroky a drží se blízko startu. Volí se
  střední hodnota.
]

#karticka(id: "mcmc-korelovane-vzorky", druh: "postup")[
  Jsou hodnoty řetězce z MCMC nezávislé výběry z cílového rozdělení? Na co je
  třeba při výpočtu dát pozor?
][
  Nejsou. Rozdělení $X_n$ se stacionárnímu jen blíží a hodnoty
  $X_0, X_1, ...$ jsou obecně korelované; řetězec může uvíznout v části
  stavového prostoru. Autokorelace se zpožděním $k$ je limita korelace $X_n$
  a $X_(n + k)$ pro $n -> oo$; má rychle klesat k 0, vysoká autokorelace
  znamená velký rozptyl odhadů Monte Carlo.

  Kolik kroků stačí, se obecně těžko pozná. Doporučuje se pouštět řetězec
  velmi dlouho a z různých počátečních stavů a porovnat stabilitu výsledků.
]

#karticka(id: "normalni-normalni-konjugovanost", druh: "veta")[
  Konjugovanost normálního apriorního rozdělení pro střední hodnotu normálního
  rozdělení
][
  Nechť $theta sim N(mu, tau^2)$ a $Y|theta sim N(theta, sigma^2)$, kde
  $mu$, $tau^2 > 0$ a $sigma^2 > 0$ jsou známé konstanty. Pak
  $ theta|Y = y quad sim quad N((y \/ sigma^2 + mu \/ tau^2) / (1 \/ sigma^2 + 1 \/ tau^2),
    1 / (1 \/ sigma^2 + 1 \/ tau^2)). $
  Aposteriorní střední hodnota je vážený průměr pozorování $y$ a apriorní
  střední hodnoty $mu$ s vahami úměrnými přesnostem (precision, převrácený
  rozptyl); aposteriorní přesnost je součet $1 \/ sigma^2 + 1 \/ tau^2$.
]

#karticka(id: "gibbsuv-vzorkovac", druh: "definice")[
  Gibbsův vzorkovač (systematický a náhodný průchod)
][
  Cíl: pro diskrétní $X$, $Y$ se sdruženou pravděpodobnostní funkcí
  $p_(X, Y)(x, y) = P(X = x, Y = y)$ sestrojit dvourozměrný řetězec
  $(X_n, Y_n)$ se stacionárním rozdělením $p_(X, Y)$ (Gibbs sampler).
  - *Systematický průchod* (systematic scan): střídavě vybrat
    $x_(n + 1)$ z podmíněného rozdělení $X|Y = y_n$ a pak $y_(n + 1)$ z $Y|X = x_(n + 1)$.
  - *Náhodný průchod* (random scan): se stejnými pravděpodobnostmi zvolit
    složku a aktualizovat jen ji podle podmíněného rozdělení za podmínky druhé
    složky.

  Ve vyšších dimenzích se aktualizuje vždy jedna složka za podmínky všech
  ostatních.
]

#karticka(id: "gibbs-jako-mh", druh: "veta")[
  Vztah Gibbsova vzorkovače a algoritmu Metropolis–Hastings
][
  Gibbsův vzorkovač s náhodným průchodem je speciální případ algoritmu
  Metropolis–Hastings, ve kterém se návrh přijme vždy. Proto má správné
  stacionární rozdělení.
]

#karticka(id: "gibbs-doplneni-nepozorovane-veliciny", druh: "postup")[
  Jak Gibbsovým vzorkovačem spočítat $Ev(p|X = x)$ v příběhu slepice a vajec
  s neznámým #box[$p sim BetaR(a, b)$], když pozorujeme jen počet vylíhnutých vajec
  $X$? Jaká je obecná strategie?
][
  Slepice snese $N sim Pois(lambda)$ vajec, každé se vylíhne s pravděpodobností
  $p$; $lambda$, $a$, $b$ jsou známé. Aposteriorní hustota
  $f(p|X = x) prop e^(-lambda p) p^(x + a - 1) (1 - p)^(b - 1)$ není pojmenovaná.

  Strategie: přidat nepozorovanou veličinu $N$, za jejíž podmínky jsou
  podmíněná rozdělení příjemná. Střídavě:
  + za podmínky $N = n$, $X = x$ vybrat $p sim BetaR(x + a, n - x + b)$,
  + za podmínky $p$, $X = x$ vybrat počet nevylíhnutých
    $Y sim Pois(lambda(1 - p))$ a položit $N = x + Y$.
  Průměr vybraných hodnot $p$ odhaduje $Ev(p|X = x)$.
]

// ===== 13. Poissonovy procesy =====

#karticka(id: "generovani-poissonova-procesu", druh: "tvrzeni")[
  Jak vygenerovat Poissonův proces (dva generativní příběhy)?
][
  Poissonův proces s intenzitou $lambda$; $N(t)$ je počet příchodů v $(0, t]$,
  $T_j$ čas $j$-tého příchodu.
  - *Pevný počet příchodů*: vygenerovat i.i.d. $X_1, ..., X_n sim Expo(lambda)$ a
    položit $T_j = X_1 + dots.c + X_j$.
  - *Pevný interval* $(0, L]$: vygenerovat $N(L) sim Pois(lambda L)$ a za
    podmínky $N(L) = n$ vzít jako časy příchodů pořadové statistiky $n$ i.i.d.
    $Unif(0, L)$.

  Příchody nejsou rovnoměrně rozprostřené, tvoří shluky (Poisson clumping).
]

#karticka(id: "podminene-pocty", druh: "veta")[
  Podmíněné počty příchodů v Poissonově procesu
][
  Nechť $N(t)$ je počet příchodů v $(0, t]$ v Poissonově procesu s intenzitou
  $lambda$ a $t_1 < t_2$. Pak
  $ N(t_1)|N(t_2) = n quad sim quad Bin(n, t_1 / t_2). $
  Výsledek nezávisí na $lambda$.
]

#karticka(id: "podminene-casy", druh: "veta")[
  Podmíněné časy příchodů v Poissonově procesu
][
  Nechť $N(t)$ je počet příchodů v $(0, t]$ a $T_j$ čas $j$-tého příchodu
  v Poissonově procesu s intenzitou $lambda$. Za podmínky $N(t) = n$ je
  sdružené rozdělení $T_1, ..., T_n$ stejné jako sdružené rozdělení
  pořadových statistik $n$ i.i.d. $Unif(0, t)$. Proto pro $j = 1, ..., n$
  $ T_j \/ t|N(t) = n quad sim quad BetaR(j, n - j + 1). $
  Speciálně za podmínky $N(t) = 1$ je $T_1 sim Unif(0, t)$.
]

#karticka(id: "uzivatele-webu", druh: "tvrzeni")[
  Uživatelé přicházejí na web jako Poissonův proces s intenzitou $lambda_1$ a
  každý zůstane nezávisle dobu $Expo(lambda_2)$. Jaké rozdělení má počet
  uživatelů na webu v čase $t$ a jak to souvisí s Littleovým zákonem?
][
  V čase 0 je web prázdný. Za podmínky $N_t = n$ příchodů v $(0, t]$ jsou časy
  příchodů i.i.d. $Unif(0, t)$ a uživatel s rovnoměrným časem příchodu je na
  webu v čase $t$ s pravděpodobností
  $ p_t = (1 - e^(-lambda_2 t)) / (lambda_2 t). $
  Počet uživatelů na webu $C_t$ splňuje $C_t|N_t sim Bin(N_t, p_t)$
  s $N_t sim Pois(lambda_1 t)$, takže podle příběhu slepice a vajec
  $ C_t sim Pois((lambda_1 (1 - e^(-lambda_2 t))) / lambda_2). $
  Pro $t -> oo$ je $Ev(C_t) -> lambda_1 \/ lambda_2$, v souladu s Littleovým
  zákonem: průměrný počet v systému = intenzita příchodů $times$ střední doba
  v systému.
]

#karticka(id: "superpozice", druh: "veta")[
  Superpozice Poissonových procesů
][
  Jsou-li $N_1(t)$ a $N_2(t)$ nezávislé Poissonovy procesy s intenzitami
  $lambda_1$ a $lambda_2$, pak #box[$N(t) = N_1(t) + N_2(t)$] je Poissonův
  proces s intenzitou $lambda_1 + lambda_2$ (superposition).
]

#karticka(id: "prvni-prichod-typu-1", druh: "veta")[
  Pravděpodobnost, že v superpozici přijde dřív událost typu 1
][
  V superpozici nezávislých Poissonových procesů událostí typu 1 (intenzita
  $lambda_1$) a typu 2 (intenzita $lambda_2$) je první příchod typu 1
  s pravděpodobností
  $ lambda_1 / (lambda_1 + lambda_2). $
  Ekvivalentně pro nezávislé $T sim Expo(lambda_1)$, $V sim Expo(lambda_2)$:
  $P(T < V) = lambda_1 \/ (lambda_1 + lambda_2)$.
]

#karticka(id: "projekce-do-diskretniho-casu", druh: "veta")[
  Typy po sobě jdoucích příchodů v superpozici (projekce do diskrétního času)
][
  Uvažujme superpozici nezávislých Poissonových procesů s intenzitami
  $lambda_1$ a $lambda_2$ a nechť $I_j$ je indikátor, že $j$-tý příchod je
  z prvního procesu. Pak $I_1, I_2, ...$ jsou i.i.d.
  $Bern(lambda_1 \/ (lambda_1 + lambda_2))$.
]

#karticka(id: "konkurujici-rizika", druh: "veta")[
  Jsou pro nezávislé $Y_1 sim Expo(lambda_1)$ a $Y_2 sim Expo(lambda_2)$
  veličiny $min(Y_1, Y_2)$ a $I(Y_1 < Y_2)$ nezávislé? Jaké mají rozdělení?
][
  Ano (konkurující rizika, competing risks):
  $ min(Y_1, Y_2) sim Expo(lambda_1 + lambda_2), quad
    I(Y_1 < Y_2) sim Bern(lambda_1 / (lambda_1 + lambda_2)) $
  a tyto veličiny jsou nezávislé. Čas prvního selhání tedy nic neříká o tom,
  co selhalo první.

  Důkaz vnořením: $Y_1$, $Y_2$ jsou časy prvních příchodů ve dvou nezávislých
  Poissonových procesech. V jejich superpozici se časy příchodů a typy
  příchodů generují nezávisle (doby $Expo(lambda_1 + lambda_2)$, typy i.i.d.
  Bernoulliho).
]

#karticka(id: "smesi-poissonova-rozdeleni", druh: "veta")[
  Exponenciální a gama směs Poissonových rozdělení
][
  Nechť $lambda > 0$ a $Y|X = x sim Pois(x)$.
  - Je-li $X sim Expo(lambda)$, pak $Y sim Geom(lambda \/ (lambda + 1))$.
  - Je-li $X sim Gam(r, lambda)$, $r in NN$, pak
    $Y sim NBin(r, lambda \/ (lambda + 1))$.

  Důkaz příběhem: neúspěchy přicházejí s intenzitou 1, úspěchy s intenzitou
  $lambda$; $X$ je čas #box[$r$-tého] úspěchu a $Y$ počet neúspěchů do té doby.
]

#karticka(id: "zredeni", druh: "veta")[
  Zředění Poissonova procesu
][
  Nechť $N(t)$ je Poissonův proces s intenzitou $lambda$ a každý příchod
  nezávisle (na ostatních i na časech) označíme jako typ 1
  s pravděpodobností $p$ a jako typ 2 s pravděpodobností $1 - p$ (thinning).
  Pak příchody typu 1 tvoří Poissonův proces s intenzitou $lambda p$, příchody
  typu 2 Poissonův proces s intenzitou $lambda(1 - p)$ a tyto procesy jsou
  *nezávislé*.
]

#karticka(id: "fs-soucet-exponencialnich", druh: "tvrzeni")[
  Rozdělení součtu $FS(p)$ i.i.d. exponenciálních veličin
][
  Nechť $X_1, X_2, ...$ jsou i.i.d. $Expo(lambda)$ a $N sim FS(p)$,
  $0 < p <= 1$ (počet pokusů do prvního úspěchu včetně), nezávislá na $X_j$.
  Pak
  $ Y = sum_(j = 1)^N X_j quad sim quad Expo(lambda p). $
  Důkaz zředěním: $X_j$ jsou doby mezi příchody Poissonova procesu
  s intenzitou $lambda$, každý příchod je nezávisle „zvláštní“
  s pravděpodobností $p$. $Y$ je čas prvního zvláštního příchodu a zvláštní
  příchody tvoří Poissonův proces s intenzitou $lambda p$.
]

#karticka(id: "obarveni", druh: "veta")[
  Obarvení Poissonova procesu
][
  Nechť $N(t)$ je Poissonův proces s intenzitou $lambda$ a každý příchod
  nezávisle (na ostatních i na časech) dostane jednu z $c$ barev, barvu $i$
  s pravděpodobností $p_i$, kde $p_1 + dots.c + p_c = 1$ (coloring). Pak
  příchody barvy $i$ tvoří Poissonův proces s intenzitou $lambda p_i$,
  $i = 1, ..., c$, a těchto $c$ procesů je nezávislých.
]

#karticka(id: "proces-vs-rozdeleni", druh: "tvrzeni")[
  Které vlastnosti Poissonova rozdělení odpovídají podmínění, superpozici a
  zředění Poissonova procesu?
][
  Pro nezávislé $Y_1 sim Pois(lambda_1)$ a $Y_2 sim Pois(lambda_2)$:
  - podmínění: $Y_1|Y_1 + Y_2 = n sim Bin(n, lambda_1 \/ (lambda_1 + lambda_2))$,
  - superpozice: $Y_1 + Y_2 sim Pois(lambda_1 + lambda_2)$,
  - zředění: příběh slepice a vajec (vylíhnutá a nevylíhnutá vejce jsou
    nezávislé Poissonovy veličiny).
]

#karticka(id: "poissonuv-proces-2d", druh: "definice")[
  Definice dvourozměrného Poissonova procesu
][
  Události v rovině $RR^2$ tvoří dvourozměrný Poissonův proces s intenzitou
  $lambda$, jestliže
  + počet událostí $N(A)$ v oblasti $A$ má rozdělení $Pois(lambda dot area(A))$,
  + počty událostí v disjunktních oblastech jsou nezávislé.

  Platí obdoba podmínění, superpozice i zředění; například pro $B subset.eq A$ je
  $ N(B)|N(A) = n quad sim quad Bin(n, (area(B)) / (area(A))). $
]

#karticka(id: "nejblizsi-hvezda", druh: "tvrzeni")[
  Hvězdy tvoří trojrozměrný Poissonův proces s intenzitou $lambda$. Jaké
  rozdělení má vzdálenost $R$ k nejbližší hvězdě?
][
  Ve 3D Poissonově procesu má počet událostí v oblasti $V$ rozdělení
  $Pois(lambda dot vol(V))$ a počty v disjunktních oblastech jsou nezávislé.
  Nechť $N_r$ je počet hvězd do vzdálenosti $r$. Dualita počtu a vzdálenosti:
  jev $R > r$ je totéž co $N_r = 0$, a #box[$N_r sim Pois(4 lambda pi r^3 \/ 3)$], takže
  $ P(R > r) = exp(-4 / 3 lambda pi r^3), quad r > 0. $
  Tedy $R sim Wei(4 pi lambda \/ 3, 3)$, tj. $R^3 sim Expo(4 pi lambda \/ 3)$.
]

#karticka(id: "vnoreni-do-poissonova-procesu", druh: "postup")[
  Jak najít důkaz příběhem pro úlohu s exponenciálními, gama nebo Poissonovými
  veličinami?
][
  Vnořit veličiny do Poissonova procesu (i když úloha s ním zdánlivě nesouvisí):
  exponenciální veličiny jako doby čekání, gama jako časy příchodů, Poissonovy
  jako počty. Pak využít superpozici, zředění, podmínění nebo projekci do
  diskrétního času. Tak se dokazuje například vztah gama a beta rozdělení nebo
  rozdělení směsí Poissonových rozdělení.
]
