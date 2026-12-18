#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 6: Stochastické procesy (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 11–13: Markovovy řetězce, Monte Carlo pomocí Markovových řetězců
  (MCMC), Poissonovy procesy. Markovovy řetězce mají jako v knize konečný
  stavový prostor ${1, ..., M}$ a jsou homogenní v čase.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op
#let Ev = math.op("E")
#let Bern = math.op("Bern")
#let Bin = math.op("Bin")
#let Geom = math.op("Geom")
#let NBin = math.op("NBin")
#let Pois = math.op("Pois")
#let Unif = math.op("Unif")
#let Expo = math.op("Expo")
#let Gam = math.op("Gamma")
#let BetaR = math.op("Beta")
#let area = math.op("area")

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
  startující v $i$ do $i$ už nikdy nevrátí. Pak počet návratů do $i$ má
  rozdělení $Geom(p)$.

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
]

#karticka(id: "perioda", druh: "definice")[
  Definice periody stavu, periodického a aperiodického řetězce
][
  Perioda stavu $i$ je největší společný dělitel všech $n$, pro něž je prvek
  $(i, i)$ matice $Q^n$ kladný (možné délky návratu do $i$). Stav je
  *aperiodický*, má-li periodu 1, jinak *periodický*. Řetězec je aperiodický,
  jsou-li aperiodické všechny jeho stavy.

  V ireducibilním řetězci mají všechny stavy stejnou periodu.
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

#karticka(id: "existence-stacionarniho-rozdeleni", druh: "veta")[
  Existence a jednoznačnost stacionárního rozdělení
][
  Každý ireducibilní Markovův řetězec (s konečným stavovým prostorem) má
  jediné stacionární rozdělení. V něm má každý stav kladnou pravděpodobnost.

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
  Je-li řetězec reverzibilní vzhledem k $bold(s)$, pak $bold(s)$ je jeho
  stacionární rozdělení.

  Důkaz: $sum_i s_i q_(i j) = sum_i s_j q_(j i) = s_j sum_i q_(j i) = s_j$.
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
  Náhodná procházka po neorientovaném grafu (z vrcholu jde rovnoměrně náhodně
  do jednoho ze sousedů) má stacionární rozdělení úměrné stupňům vrcholů:
  $ s_j = d_j / (sum_i d_i). $
  Řetězec je reverzibilní: $s_i q_(i j) = d_i dot 1 / d_i = d_j dot 1 / d_j$
  pro sousední $i$, $j$.
]

#karticka(id: "retezec-zrozeni-a-zaniku", druh: "tvrzeni")[
  Stacionární rozdělení řetězce zrození a zániku
][
  V řetězci zrození a zániku (birth-death chain) se lze z každého stavu $i$
  pohnout jen do $i - 1$, $i$ nebo $i + 1$. Je reverzibilní a stacionární
  rozdělení splňuje
  $ s_j = (s_1 q_(12) q_(23) dots.c q_(j - 1, j)) / (q_(j, j - 1) q_(j - 1, j - 2) dots.c q_(21))
    quad "pro" j > 1, $
  kde $s_1$ se dopočítá z podmínky $s_1 + dots.c + s_M = 1$.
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
  (přibližné, závislé) výběry z cílového rozdělení. Počáteční hodnoty se
  obvykle zahodí (burn-in).
]

#karticka(id: "metropolis-hastings", druh: "definice")[
  Algoritmus Metropolis–Hastings
][
  Cílové rozdělení $bold(s)$ na ${1, ..., M}$, $s_i > 0$, a matice přechodu
  $P = (p_(i j))$ řetězce, který umíme simulovat. Je-li $X_n = i$:
  + navrhnout stav $j$ podle $i$-tého řádku $P$,
  + spočítat pravděpodobnost přijetí
    $ a_(i j) = min((s_j p_(j i)) / (s_i p_(i j)), 1), $
  + s pravděpodobností $a_(i j)$ návrh přijmout ($X_(n + 1) = j$), jinak zůstat
    ($X_(n + 1) = i$).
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

#karticka(id: "gibbsuv-vzorkovac", druh: "definice")[
  Gibbsův vzorkovač (systematický a náhodný průchod)
][
  Cíl: dvourozměrný řetězec $(X_n, Y_n)$ se stacionárním rozdělením
  $p_(X, Y)$ (Gibbs sampler).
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

// ===== 13. Poissonovy procesy =====

#karticka(id: "poissonuv-proces-1d", druh: "definice")[
  Definice jednorozměrného Poissonova procesu
][
  Posloupnost příchodů ve spojitém čase je Poissonův proces s intenzitou
  $lambda$ (rate), jestliže
  + počet příchodů v intervalu délky $t$ má rozdělení $Pois(lambda t)$,
  + počty příchodů v disjunktních intervalech jsou nezávislé.

  $N(t)$ značí počet příchodů v $(0, t]$, $T_j$ čas $j$-tého příchodu.
]

#karticka(id: "generovani-poissonova-procesu", druh: "tvrzeni")[
  Jak vygenerovat Poissonův proces (dva generativní příběhy)?
][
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
  Nechť $N(t)$ je Poissonův proces s intenzitou $lambda$ a $t_1 < t_2$. Pak
  $ N(t_1)|N(t_2) = n quad sim quad Bin(n, t_1 / t_2). $
  Výsledek nezávisí na $lambda$.
]

#karticka(id: "podminene-casy", druh: "veta")[
  Podmíněné časy příchodů v Poissonově procesu
][
  V Poissonově procesu s intenzitou $lambda$ je za podmínky $N(t) = n$ sdružené
  rozdělení časů příchodů $T_1, ..., T_n$ stejné jako sdružené rozdělení
  pořadových statistik $n$ i.i.d. $Unif(0, t)$. Proto
  $ T_j \/ t|N(t) = n quad sim quad BetaR(j, n - j + 1). $
  Speciálně za podmínky $N(t) = 1$ je $T_1 sim Unif(0, t)$.
]

#karticka(id: "superpozice", druh: "veta")[
  Superpozice Poissonových procesů
][
  Jsou-li $N_1(t)$ a $N_2(t)$ nezávislé Poissonovy procesy s intenzitami
  $lambda_1$ a $lambda_2$, pak $N(t) = N_1(t) + N_2(t)$ je Poissonův proces
  s intenzitou $lambda_1 + lambda_2$ (superposition).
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

#karticka(id: "smesi-poissonova-rozdeleni", druh: "veta")[
  Exponenciální a gama směs Poissonových rozdělení
][
  Nechť $Y|X = x sim Pois(x)$.
  - Je-li $X sim Expo(lambda)$, pak $Y sim Geom(lambda \/ (lambda + 1))$.
  - Je-li $X sim Gam(r, lambda)$, pak $Y sim NBin(r, lambda \/ (lambda + 1))$.

  Důkaz příběhem: neúspěchy přicházejí s intenzitou 1, úspěchy s intenzitou
  $lambda$; $X$ je čas $r$-tého úspěchu a $Y$ počet neúspěchů do té doby.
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

#karticka(id: "obarveni", druh: "veta")[
  Obarvení Poissonova procesu
][
  Nechť $N(t)$ je Poissonův proces s intenzitou $lambda$ a každý příchod
  nezávisle dostane jednu z $c$ barev, barvu $i$ s pravděpodobností $p_i$
  (coloring). Pak příchody barvy $i$ tvoří Poissonův proces s intenzitou
  $lambda p_i$, $i = 1, ..., c$, a těchto $c$ procesů je nezávislých.
]

#karticka(id: "poissonuv-proces-2d", druh: "definice")[
  Definice dvourozměrného Poissonova procesu
][
  Události v rovině $RR^2$ tvoří dvourozměrný Poissonův proces s intenzitou
  $lambda$, jestliže
  + počet událostí v oblasti $A$ má rozdělení $Pois(lambda dot area(A))$,
  + počty událostí v disjunktních oblastech jsou nezávislé.

  Platí obdoba podmínění, superpozice i zředění; například pro $B subset.eq A$ je
  $N(B)|N(A) = n sim Bin(n, area(B) \/ area(A))$.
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
