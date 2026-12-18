#import "karticky.typ": balicek, karticka

#balicek(nazev: [Pravděpodobnost 1: Základy (Blitzstein–Hwang)])[
  Definice, věty a postupy podle knihy J. K. Blitzstein, J. Hwang:
  _Introduction to Probability_, 2. vydání, CRC Press 2019.
  Kapitoly 1–2: pravděpodobnost a kombinatorika, podmíněná pravděpodobnost.
  Kartičky jsou přeložené do češtiny, anglické termíny jsou v závorkách.
  $NN_0 = {0, 1, 2, ...}$ označuje přirozená čísla včetně nuly.
]

// Zkratky platné pro všechny kartičky v souboru
#let sim = sym.tilde.op

// ===== 1. Pravděpodobnost a kombinatorika =====

#karticka(id: "vyberovy-prostor-a-jev", druh: "definice")[
  Definice prostoru elementárních jevů a jevu
][
  *Prostor elementárních jevů* (sample space) $S$ pokusu je množina všech možných
  výsledků pokusu. *Jev* (event) $A$ je podmnožina prostoru elementárních jevů
  $S$. Říkáme, že jev $A$ nastal, jestliže skutečný výsledek pokusu leží v $A$.
]

#karticka(id: "de-morganovy-zakony", druh: "tvrzeni")[
  De Morganovy zákony
][
  Pro jevy $A_1, ..., A_n$ platí
  $ (A_1 union dots.c union A_n)^c = A_1^c inter dots.c inter A_n^c,
    quad (A_1 inter dots.c inter A_n)^c = A_1^c union dots.c union A_n^c. $
  Slovy: „nenastal ani jeden“ je totéž co „nenastal první a nenastal druhý a …“;
  „nenastaly všechny“ je totéž co „alespoň jeden nenastal“.
]

#karticka(id: "naivni-definice", druh: "definice")[
  Naivní definice pravděpodobnosti
][
  Nechť $A$ je jev pokusu s konečným prostorem elementárních jevů $S$. Naivní
  pravděpodobnost (naive definition of probability) jevu $A$ je
  $ P_"naive" (A) = (|A|)/(|S|)
    = ("počet výsledků příznivých jevu" A) / ("počet všech výsledků v" S). $
  Použít ji lze jen tehdy, když jsou všechny výsledky stejně pravděpodobné.
]

#karticka(id: "chyba-naivni-definice", druh: "postup")[
  Nejčastější chyba při použití naivní definice pravděpodobnosti a jak se jí
  vyhnout
][
  Použít naivní definici, aniž je zdůvodněno, že jsou všechny výsledky stejně
  pravděpodobné. Například Leibniz považoval součty 11 a 12 na dvou kostkách za
  stejně pravděpodobné (Leibniz's mistake).

  Pomůže objekty *očíslovat* (label objects), tj. považovat je za rozlišitelné,
  i když vypadají stejně. Pak bývají výsledky skutečně stejně pravděpodobné.
]

#karticka(id: "pravidlo-nasobeni", druh: "veta")[
  Pravidlo násobení
][
  Pravidlo násobení (multiplication rule): uvažujme složený pokus ze dvou dílčích
  pokusů A a B. Má-li pokus A $a$ možných výsledků a pro každý z nich má pokus B
  $b$ možných výsledků, má složený pokus $a b$ možných výsledků.

  Pořadí, v jakém si pokusy představíme, nehraje roli; pokusy nemusí probíhat
  v čase za sebou.
]

#karticka(id: "pocet-podmnozin-a-permutaci", druh: "tvrzeni")[
  Počet podmnožin a permutací $n$-prvkové množiny
][
  - $n$-prvková množina má $2^n$ podmnožin (u každého prvku volíme, zda v
    podmnožině je, nebo ne).
  - Čísla $1, 2, ..., n$ lze uspořádat $n!$ způsoby (permutace).
]

#karticka(id: "vyber-s-vracenim", druh: "veta")[
  Počet výběrů s vracením (záleží na pořadí)
][
  Vybíráme postupně $k$-krát z $n$ objektů s vracením (sampling with replacement),
  tj. vybraný objekt lze vybrat znovu. Pak existuje $n^k$ možných výsledků,
  přičemž záleží na pořadí.
]

#karticka(id: "vyber-bez-vraceni", druh: "veta")[
  Počet výběrů bez vracení (záleží na pořadí)
][
  Vybíráme postupně $k$ objektů z $n$ bez vracení (sampling without replacement).
  Pak existuje
  $ n(n - 1) dots.c (n - k + 1) $
  možných výsledků pro $1 <= k <= n$ a 0 možností pro $k > n$ (záleží na pořadí).
]

#karticka(id: "narozeninovy-problem", druh: "tvrzeni")[
  Narozeninový problém
][
  V místnosti je $k$ lidí, každý má narozeniny nezávisle a se stejnou
  pravděpodobností v jednom z 365 dnů (birthday problem). Pak
  $ P("žádní dva nemají narozeniny ve stejný den")
    = (365 dot 364 dots.c (365 - k + 1)) / 365^k $
  pro $k <= 365$ (pro $k > 365$ je to 0). Pravděpodobnost shody přesáhne $1/2$
  už pro $k = 23$.

  Intuice: počet _dvojic_ lidí $binom(k, 2)$ roste kvadraticky, pro $k = 23$ je
  to 253 dvojic.
]

#karticka(id: "binomicky-koeficient", druh: "definice")[
  Definice binomického koeficientu
][
  Pro $k, n in NN_0$ je binomický koeficient (binomial coefficient) $binom(n, k)$,
  čteno „$n$ nad $k$“ (n choose k), počet $k$-prvkových podmnožin $n$-prvkové
  množiny.
]

#karticka(id: "vzorec-binomickeho-koeficientu", druh: "veta")[
  Vzorec pro binomický koeficient
][
  Pro $k <= n$ platí
  $ binom(n, k) = (n(n - 1) dots.c (n - k + 1)) / k! = n! / ((n - k)! k!). $
  Pro $k > n$ je $binom(n, k) = 0$.

  Zdůvodnění: uspořádaných výběrů bez vracení je $n(n-1) dots.c (n-k+1)$ a každá
  podmnožina je mezi nimi započítána právě $k!$-krát.
]

#karticka(id: "deleni-pri-nadpocitani", druh: "postup")[
  Jak spočítat možnosti, když nejde přímo použít pravidlo násobení?
][
  Započítat každou možnost přesně $c$-krát (například přes uspořádané výběry) a
  výsledek vydělit $c$ (adjust for overcounting).

  Příklady: $binom(n, k) = n(n-1) dots.c (n-k+1) \/ k!$; počet permutací slova
  LALALAAA je $8! \/ (5! thin 3!)$; počet rozdělení $2n$ lidí do $n$ dvojic je
  $(2n)! \/ (2^n dot n!)$.
]

#karticka(id: "binomicka-veta", druh: "veta")[
  Binomická věta
][
  Pro každé $n in NN_0$ platí
  $ (x + y)^n = sum_(k = 0)^n binom(n, k) x^k y^(n - k). $
  Důkaz příběhem: roznásobíme $n$ závorek a člen $x^k y^(n-k)$ vznikne tolikrát,
  kolika způsoby lze vybrat $k$ závorek, ze kterých vezmeme $x$.
]

#karticka(id: "bose-einstein", druh: "tvrzeni")[
  Bose–Einsteinův výsledek: výběr s vracením, nezáleží na pořadí
][
  Počet způsobů, jak vybrat $k$-krát z $n$ objektů s vracením, když nezáleží na
  pořadí (ekvivalentně rozmístit $k$ nerozlišitelných částic do $n$ rozlišitelných
  přihrádek), je
  $ binom(n + k - 1, k). $
  Zdůvodnění: posloupnost $k$ teček a $n - 1$ přepážek. Stejný je i počet řešení
  rovnice $x_1 + dots.c + x_n = k$ v nezáporných celých číslech.

  Pozor: tyto možnosti _nejsou_ obecně stejně pravděpodobné, nelze je dosadit do
  naivní definice.
]

#karticka(id: "tabulka-vyberu", druh: "tvrzeni")[
  Počty výběrů $k$ objektů z $n$ podle vracení a pořadí
][
  #table(
    columns: 3,
    align: horizon,
    inset: 8pt,
    [], [záleží na pořadí], [nezáleží na pořadí],
    [s vracením], [$n^k$], [$ binom(n + k - 1, k) $],
    [bez vracení ($k <= n$)], [$n(n - 1) dots.c (n - k + 1)$], [$ binom(n, k) $],
  )
]

#karticka(id: "dukaz-pribehem", druh: "definice")[
  Co je důkaz příběhem (story proof)?
][
  Důkaz pomocí interpretace (obvykle počítáním téže množiny dvěma způsoby) místo
  algebraických úprav. Je to plnohodnotný matematický důkaz. Příklady:
  - $binom(n, k) = binom(n, n - k)$: vybrat $k$ lidí je totéž co vybrat $n - k$,
    kteří vybráni nebudou.
  - $n binom(n - 1, k - 1) = k binom(n, k)$ pro $1 <= k <= n$ (kapitán týmu, team
    captain): vybrat nejdřív kapitána a pak zbytek týmu, nebo nejdřív tým a pak
    z něj kapitána.
]

#karticka(id: "vandermondova-identita", druh: "tvrzeni")[
  Vandermondova identita
][
  $ binom(m + n, k) = sum_(j = 0)^k binom(m, j) binom(n, k - j). $
  Důkaz příběhem: komise o $k$ členech z $m$ mužů a $n$ žen; rozdělíme podle
  počtu $j$ mužů v komisi.
]

#karticka(id: "rozdeleni-do-dvojic", druh: "tvrzeni")[
  Počet rozdělení $2n$ lidí do $n$ dvojic a jeho důkaz příběhem
][
  $ (2n)! / (2^n dot n!) = (2n - 1)(2n - 3) dots.c 3 dot 1. $
  Obě strany počítají rozdělení $2n$ lidí do $n$ dvojic (partnerships):
  - Lidi seřadíme a dvojice tvoří první dva, další dva atd. Každé rozdělení je
    započítáno $n! dot 2^n$-krát (pořadí dvojic a pořadí uvnitř dvojic).
  - Osoba 1 má $2n - 1$ možností partnera, nejmenší dosud nespárovaná osoba má
    $2n - 3$ možností atd.
]

#karticka(id: "obecna-definice-pravdepodobnosti", druh: "definice")[
  Obecná definice pravděpodobnosti (axiomy)
][
  *Pravděpodobnostní prostor* (probability space) tvoří prostor elementárních
  jevů $S$ a pravděpodobnost $P$ (probability function), která každému jevu
  $A subset.eq S$ přiřadí reálné číslo $P(A) in [0, 1]$ tak, že
  + $P(emptyset) = 0$, $P(S) = 1$,
  + jsou-li $A_1, A_2, ...$ po dvou disjunktní jevy ($A_i inter A_j = emptyset$
    pro $i != j$), pak
    $ P(union.big_(j = 1)^oo A_j) = sum_(j = 1)^oo P(A_j). $
]

#karticka(id: "frekventisticka-a-bayesovska-interpretace", druh: "definice")[
  Frekventistická a bayesovská interpretace pravděpodobnosti
][
  - *Frekventistická* (frequentist): pravděpodobnost je limitní relativní četnost
    při velkém počtu opakování pokusu.
  - *Bayesovská* (Bayesian): pravděpodobnost je míra přesvědčení (degree of
    belief) o jevu; lze ji přiřadit i jevům, které nejde opakovat.

  Axiomy pravděpodobnosti platí pro obě interpretace.
]

#karticka(id: "vlastnosti-pravdepodobnosti", druh: "veta")[
  Základní vlastnosti pravděpodobnosti
][
  Pro libovolné jevy $A$ a $B$ platí
  + $P(A^c) = 1 - P(A)$,
  + je-li $A subset.eq B$, pak $P(A) <= P(B)$,
  + $P(A union B) = P(A) + P(B) - P(A inter B)$.
]

#karticka(id: "inkluze-exkluze", druh: "veta")[
  Princip inkluze a exkluze
][
  Pro libovolné jevy $A_1, ..., A_n$ platí (inclusion-exclusion)
  $ P(union.big_(i = 1)^n A_i) = sum_i P(A_i) - sum_(i < j) P(A_i inter A_j)
    + sum_(i < j < k) P(A_i inter A_j inter A_k) - dots.c
    + (-1)^(n + 1) P(A_1 inter dots.c inter A_n). $
  Nejvíc pomůže, když jsou jevy symetrické (všechny průniky stejného počtu jevů
  mají stejnou pravděpodobnost). Bez symetrie je to spíš poslední možnost.
]

#karticka(id: "de-montmortova-uloha", druh: "tvrzeni")[
  De Montmortova úloha (úloha o shodách)
][
  Zamíchaný balíček karet očíslovaných $1, ..., n$; shoda nastane, když $i$-tá
  karta v pořadí má číslo $i$ (de Montmort's matching problem). Z principu
  inkluze a exkluze
  $ P("alespoň jedna shoda") = 1 - 1/2! + 1/3! - dots.c + (-1)^(n + 1) 1/n!, $
  což pro velké $n$ je přibližně $1 - 1/e approx 0.63$ (limita pro
  $n -> oo$). Pořadí bez shody je permutace bez pevného bodu (derangement).
]

#karticka(id: "doplnek", druh: "postup")[
  Kdy počítat pravděpodobnost přes doplněk?
][
  Když jev zní „alespoň jeden …“ nebo je jinak složitý, kdežto opačný jev
  („žádný …“) se počítá snadno. Pak $P(A) = 1 - P(A^c)$.
  Typicky narozeninový problém nebo „alespoň jedna šestka v $n$ hodech“.
]

#karticka(id: "kontrola-odpovedi", druh: "postup")[
  Jak zkontrolovat výsledek v pravděpodobnosti?
][
  - Ověřit, zda dává smysl intuitivně.
  - Zkontrolovat, že nejde o kategoriální chybu (category error), například
    pravděpodobnost mimo $[0, 1]$ nebo jev místo pravděpodobnosti (jevy jsou
    množiny, pravděpodobnosti čísla).
  - Ověřit, že se řešení nedopouští typických chyb (biohazards).
  - Vyzkoušet jednoduché a extrémní případy (například $n = 1$, $p = 0$, $p = 1$).
  - Vyřešit úlohu jinou metodou nebo odhadnout výsledek simulací.
]

// ===== 2. Podmíněná pravděpodobnost =====

#karticka(id: "podminena-pravdepodobnost", druh: "definice")[
  Definice podmíněné pravděpodobnosti
][
  Jsou-li $A$ a $B$ jevy, $P(B) > 0$, pak podmíněná pravděpodobnost (conditional
  probability) jevu $A$ za podmínky $B$ je
  $ P(A|B) = P(A inter B) / P(B). $
  $P(A)$ se nazývá *apriorní* (prior) a $P(A|B)$ *aposteriorní* (posterior)
  pravděpodobnost jevu $A$.
]

#karticka(id: "dve-deti", druh: "tvrzeni")[
  Úloha o dvou dětech (Martin Gardner): $P("obě dívky"|"starší je dívka")$ a
  $P("obě dívky"|"alespoň jedno je dívka")$
][
  Předpoklady: každé dítě je chlapec, nebo dívka, obojí s pravděpodobností $1/2$,
  a pohlaví obou dětí jsou nezávislá. Pak
  $ P("obě dívky"|"starší je dívka") = 1/2,
    quad P("obě dívky"|"alespoň jedno je dívka") = 1/3. $
  Zdůvodnění: z výsledků ${D D, D C, C D, C C}$ ($D$ = dívka, $C$ = chlapec,
  první písmeno je starší dítě)
  podmínka „starší je dívka“ vyřadí dva, kdežto „alespoň jedno je dívka“ jen
  $C C$. „Starší“ určuje konkrétní dítě, „alespoň jedno“ ne.
]

#karticka(id: "pravdepodobnost-pruniku", druh: "veta")[
  Pravděpodobnost průniku dvou a $n$ jevů
][
  Pro jevy s kladnými pravděpodobnostmi platí
  $ P(A inter B) = P(B) P(A|B) = P(A) P(B|A). $
  Obecně, je-li $P(A_1 inter dots.c inter A_(n - 1)) > 0$, pak
  $ P(A_1, ..., A_n) = P(A_1) P(A_2|A_1) P(A_3|A_1, A_2) dots.c
    P(A_n|A_1, ..., A_(n - 1)), $
  kde čárky značí průniky. Jevy lze očíslovat v libovolném pořadí ($n!$ vět
  v jedné).
]

#karticka(id: "bayesova-veta", druh: "veta")[
  Bayesova věta
][
  Pro jevy $A$, $B$ s kladnými pravděpodobnostmi platí (Bayes' rule)
  $ P(A|B) = (P(B|A) P(A)) / P(B). $
]

#karticka(id: "sance", druh: "definice")[
  Definice šance (odds)
][
  Šance (odds) jevu $A$ je
  $ "odds"(A) = P(A) / P(A^c). $
  Zpětně $P(A) = "odds"(A) \/ (1 + "odds"(A))$. Například $P(A) = 2/3$ odpovídá
  šanci 2 : 1 ve prospěch $A$.
]

#karticka(id: "bayesova-veta-sance", druh: "veta")[
  Bayesova věta ve tvaru šancí
][
  Pro jevy $A$, $B$, kde $0 < P(A) < 1$ a $P(B) > 0$, platí
  $ P(A|B) / P(A^c|B) = P(B|A) / P(B|A^c) dot P(A) / P(A^c). $
  Aposteriorní šance = věrohodnostní poměr (likelihood ratio) × apriorní šance.
]

#karticka(id: "veta-o-uplne-pravdepodobnosti", druh: "veta")[
  Věta o úplné pravděpodobnosti
][
  Nechť $A_1, ..., A_n$ je rozklad prostoru elementárních jevů $S$ (disjunktní
  jevy se sjednocením $S$) a $P(A_i) > 0$ pro všechna $i$. Pak (law of total
  probability, LOTP)
  $ P(B) = sum_(i = 1)^n P(B|A_i) P(A_i). $
]

#karticka(id: "senzitivita-a-specificita", druh: "definice")[
  Definice senzitivity a specificity testu
][
  Nechť $D$ je jev, že pacient má nemoc, a $T$ jev, že je test pozitivní.
  - *Senzitivita* (sensitivity, true positive rate) je $P(T|D)$.
  - *Specificita* (specificity, true negative rate) je $P(T^c|D^c)$.

  Příklad: při výskytu nemoci 1 % a senzitivitě i specificitě 95 % je
  $P(D|T) approx 0.16$, protože falešně pozitivních výsledků je mnohem víc než
  skutečně pozitivních.
]

#karticka(id: "podminena-pravdepodobnost-je-pravdepodobnost", druh: "tvrzeni")[
  Je podmíněná pravděpodobnost pravděpodobností?
][
  Ano. Pro pevný jev $E$, $P(E) > 0$, splňuje funkce $tilde(P)(A) = P(A|E)$ oba
  axiomy pravděpodobnosti. Proto pro ni platí všechny věty o pravděpodobnosti
  (doplněk, inkluze a exkluze, Bayesova věta, LOTP, …), jen se ke všemu přidá
  podmínka $E$.

  Naopak všechny pravděpodobnosti jsou podmíněné: vždy v nich je skrytá
  podmínka v podobě znalostí, ze kterých vycházíme.
]

#karticka(id: "apriorni-vs-aposteriorni-chyba", druh: "postup")[
  Časté chyby při práci s $P(A|B)$: co je $A|B$ a jak se liší $P(A)$ od $P(A|B)$?
][
  - $A|B$ není jev. $P(dot|B)$ je jiná pravděpodobnost než $P$; jevu $A$
    přiřadí číslo $P(A|B)$.
  - Nezaměňovat apriorní pravděpodobnost $P(A)$ s aposteriorní $P(A|B)$. Když
    pozorujeme, že $A$ nastalo, je $P(A|A) = 1$, ale $P(A)$ ve vzorcích (například
    ve jmenovateli Bayesovy věty) zůstává pravděpodobností před pozorováním.
]

#karticka(id: "bayes-a-lotp-s-podminkou", druh: "veta")[
  Bayesova věta a věta o úplné pravděpodobnosti s dodatečnou podmínkou
][
  Je-li $P(A inter E) > 0$ a $P(B inter E) > 0$, pak
  $ P(A|B, E) = (P(B|A, E) P(A|E)) / P(B|E). $
  Je-li $A_1, ..., A_n$ rozklad $S$ a $P(A_i inter E) > 0$ pro všechna $i$, pak
  $ P(B|E) = sum_(i = 1)^n P(B|A_i, E) P(A_i|E). $
]

#karticka(id: "postupna-aktualizace", druh: "tvrzeni")[
  Koherence Bayesovy věty: záleží na tom, zda pozorování zpracujeme najednou,
  nebo postupně?
][
  Nezáleží (coherency of Bayes' rule). Je-li $P(B inter C) > 0$, vyjde $P(A|B, C)$
  stejně, ať podmíníme oběma pozorováními najednou, nebo nejdřív podmíníme $B$ a
  vzniklou aposteriorní pravděpodobnost použijeme jako novou apriorní při
  podmínění $C$ (Bayesova věta s dodatečnou podmínkou $B$), nebo v opačném pořadí.
]

#karticka(id: "nezavislost-dvou-jevu", druh: "definice")[
  Definice nezávislosti dvou jevů
][
  Jevy $A$ a $B$ jsou nezávislé (independent), jestliže
  $ P(A inter B) = P(A) P(B). $
  Je-li $P(A) > 0$ a $P(B) > 0$, je to ekvivalentní s $P(A|B) = P(A)$ i s
  $P(B|A) = P(B)$.

  Pozor: nezávislost není totéž co disjunktnost. Disjunktní jevy s kladnými
  pravděpodobnostmi jsou závislé.
]

#karticka(id: "nezavislost-doplnku", druh: "tvrzeni")[
  Nezávislost doplňků
][
  Jsou-li $A$ a $B$ nezávislé, pak jsou nezávislé i $A$ a $B^c$, $A^c$ a $B$,
  $A^c$ a $B^c$.
]

#karticka(id: "nezavislost-tri-jevu", druh: "definice")[
  Definice nezávislosti tří jevů
][
  Jevy $A$, $B$, $C$ jsou nezávislé, jestliže platí všechny čtyři rovnosti
  $ P(A inter B) = P(A) P(B), quad P(A inter C) = P(A) P(C),
    quad P(B inter C) = P(B) P(C), $
  $ P(A inter B inter C) = P(A) P(B) P(C). $
  Platí-li jen první tři, jsou jevy *po dvou nezávislé* (pairwise independent),
  což nezávislost neimplikuje. Ani samotná čtvrtá rovnost nezávislost po dvou
  neimplikuje (například pro $P(A) = 0$ platí vždy).
]

#karticka(id: "po-dvou-nezavisle-priklad", druh: "tvrzeni")[
  Příklad jevů, které jsou po dvou nezávislé, ale nejsou nezávislé
][
  Dva nezávislé hody férovou mincí; $A$: v prvním hodu padne líc, $B$: ve druhém
  hodu padne líc, $C$: oba hody dopadnou stejně. Každá dvojice jevů je nezávislá,
  ale
  $ P(A inter B inter C) = 1/4 != 1/8 = P(A) P(B) P(C). $
  Samotné $A$ nebo samotné $B$ o $C$ nic neříká, ale $A$ a $B$ dohromady $C$
  určují.
]

#karticka(id: "nezavislost-mnoha-jevu", druh: "definice")[
  Definice nezávislosti $n$ jevů a nekonečně mnoha jevů
][
  Jevy $A_1, ..., A_n$ jsou nezávislé, jestliže pro každou podmnožinu indexů
  $i_1 < dots.c < i_k$, $k >= 2$, platí
  $ P(A_(i_1) inter dots.c inter A_(i_k)) = P(A_(i_1)) dots.c P(A_(i_k)). $
  Nekonečně mnoho jevů je nezávislých, jestliže je nezávislá každá jejich konečná
  podmnožina.
]

#karticka(id: "podminena-nezavislost", druh: "definice")[
  Definice podmíněné nezávislosti
][
  Jevy $A$ a $B$ jsou podmíněně nezávislé za podmínky $E$ (conditionally
  independent given $E$), jestliže
  $ P(A inter B|E) = P(A|E) P(B|E). $
]

#karticka(id: "podminena-nezavislost-vs-nezavislost", druh: "tvrzeni")[
  Vztah nezávislosti a podmíněné nezávislosti
][
  Neplyne jedno z druhého.
  - Podmíněná nezávislost nedává nezávislost: hody mincí, o které nevíme, zda je
    férová, jsou nezávislé za podmínky typu mince, ale nepodmíněně závislé
    (hody prozrazují typ mince).
  - Nezávislost nedává podmíněnou nezávislost: dvě nezávislé příčiny téhož
    jevu se mohou stát závislými, když víme, že jev nastal. Například Alice a Bob
    mi volají nezávisle, ale za podmínky, že přišel právě jeden hovor, volala
    Alice, právě když nevolal Bob.
  - Podmíněná nezávislost za podmínky $E$ nedává podmíněnou nezávislost za
    podmínky $E^c$. Například ve špatném předmětu jsou známky náhodné, takže
    snaha a jednička jsou nezávislé; v dobrém předmětu ne.
]

#karticka(id: "podminit-tim-co-bychom-chteli-vedet", druh: "postup")[
  Čím podmínit, když chceme úlohu rozložit pomocí věty o úplné pravděpodobnosti?
][
  „Podmiň tím, co bys chtěl vědět“ (condition on what you wish you knew):
  zvolit rozklad podle informace, jejíž znalost by úlohu zjednodušila. V každém
  případě spočítat podmíněnou pravděpodobnost a výsledky sečíst podle LOTP.
]

#karticka(id: "analyza-prvniho-kroku", druh: "postup")[
  Jak řešit úlohy s rekurzivní strukturou, kde po prvním kroku nastane stejná
  situace (například ruinování hráče)?
][
  Analýzou prvního kroku (first-step analysis): podmínit výsledkem prvního kroku.
  Po něm je situace často stejná jako na začátku (s jinými parametry), takže
  vznikne rekurentní vztah (diferenční rovnice) pro hledanou pravděpodobnost.
  Příklady: ruinování hráče, větvící proces (améba).
]

#karticka(id: "vetvici-proces", druh: "tvrzeni")[
  Větvící proces (améba): pravděpodobnost vymření populace
][
  Améba po minutě zemře, rozdělí se na dvě, nebo zůstane, každé s pravděpodobností
  $1/3$; všechny další améby se chovají stejně a nezávisle (branching process).
  Analýza prvního kroku dá pro pravděpodobnost vymření $d$
  $ d = 1/3 dot 1 + 1/3 dot d + 1/3 dot d^2, $
  tj. $(d - 1)^2 = 0$, takže populace vymře s pravděpodobností $d = 1$.
]

#karticka(id: "bayes-a-lotp-spolu", druh: "postup")[
  Jak spočítat $P(A|B)$, když známe $P(B|A)$, $P(B|A^c)$ a $P(A)$ (například
  pozitivní test na vzácnou nemoc)?
][
  Bayesova věta, kde jmenovatel spočítáme z věty o úplné pravděpodobnosti
  (pro $0 < P(A) < 1$ a $P(B) > 0$):
  $ P(A|B) = (P(B|A) P(A)) / (P(B|A) P(A) + P(B|A^c) P(A^c)). $
  U vzácné nemoci je výsledek často překvapivě malý, protože $P(A)$ je malé.
]

#karticka(id: "montyho-problem", druh: "tvrzeni")[
  Problém Montyho Halla: zadání a pravděpodobnost výhry při změně volby
][
  Za jedněmi ze tří dveří je auto, za ostatními kozy. Soutěžící zvolí dveře.
  Monty, který ví, kde je auto, pak vždy otevře jedny ze zbylých dvou dveří, a to
  vždy dveře s kozou; může-li volit mezi dvěma kozami, volí každé dveře
  s pravděpodobností $1/2$. Soutěžící pak může změnit volbu.

  Strategie „změnit“ vyhraje auto s pravděpodobností $2/3$, strategie „neměnit“
  s pravděpodobností $1/3$. Platí to i podmíněně, když víme, které dveře Monty
  otevřel.

  Zdůvodnění: podmínit tím, kde je auto. Změna volby vyhraje, právě když
  původní volba byla špatná. Výsledek závisí na předpokladech o tom, jak Monty
  dveře vybírá.
]

#karticka(id: "ruinovani-hrace", druh: "tvrzeni")[
  Ruinování hráče
][
  Hráči A a B sázejí po 1 dolaru, A vyhraje každou sázku nezávisle
  s pravděpodobností $p$, $q = 1 - p$. Celkem mají $N$ dolarů, A začíná s $i$
  dolary a hra končí, až jeden z nich přijde o vše (gambler's ruin).
  Pravděpodobnost, že A vyhraje vše, je
  $ p_i = cases(
      gap: #0.8em,
      display((1 - (q\/p)^i) / (1 - (q\/p)^N)) & "pro" p != 1/2,
      display(i / N) & "pro" p = 1/2.
    ) $
  Odvození: analýza prvního kroku dá $p_i = p dot p_(i + 1) + q dot p_(i - 1)$
  pro $1 <= i <= N - 1$, $p_0 = 0$, $p_N = 1$.
]

#karticka(id: "omyl-zalobce", druh: "definice")[
  Omyl žalobce a omyl obhájce
][
  - *Omyl žalobce* (prosecutor's fallacy): záměna $P(A|B)$ za $P(B|A)$, například
    $P("důkaz"|"nevina")$ za $P("nevina"|"důkaz")$.
  - *Omyl obhájce* (defense attorney's fallacy): nepodmínit všemi dostupnými
    důkazy (například pracovat s $P(A|B)$, i když víme, že nastalo i $C$).
]

#karticka(id: "simpsonuv-paradox", druh: "definice")[
  Simpsonův paradox
][
  Situace, kdy pro jevy $A$, $B$ a $C$ platí
  $ P(A|B, C) < P(A|B^c, C) quad "a" quad P(A|B, C^c) < P(A|B^c, C^c), $
  ale přesto $P(A|B) > P(A|B^c)$. Tj. v každé skupině je $B$ horší, ale po
  sloučení skupin vychází lépe (Simpson's paradox).

  Vysvětlení z LOTP: $P(A|B) = P(A|B, C) P(C|B) + P(A|B, C^c) P(C^c|B)$ je vážený
  průměr a podobně $P(A|B^c)$ s vahami $P(C|B^c)$, $P(C^c|B^c)$. Když se váhy
  pro $B$ a $B^c$ výrazně liší, může se nerovnost obrátit. Agregovat data je
  proto třeba s rozmyslem.
]
