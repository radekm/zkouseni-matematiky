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
  Definice výběrového prostoru a jevu
][
  *Výběrový prostor* (sample space) $S$ pokusu je množina všech možných výsledků
  pokusu. *Jev* (event) $A$ je podmnožina výběrového prostoru $S$. Říkáme, že jev
  $A$ nastal, jestliže skutečný výsledek pokusu leží v $A$.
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
  Nechť $A$ je jev pokusu s konečným výběrovým prostorem $S$. Naivní
  pravděpodobnost (naive definition of probability) jevu $A$ je
  $ P_"naive" (A) = (|A|)/(|S|)
    = "počet výsledků příznivých jevu" A / "počet všech výsledků v" S. $
  Předpokládá, že všechny výsledky jsou stejně pravděpodobné a že je jich konečně
  mnoho.
]

#karticka(id: "chyba-naivni-definice", druh: "postup")[
  Nejčastější chyba při použití naivní definice pravděpodobnosti a jak se jí
  vyhnout
][
  Použít naivní definici, aniž je zdůvodněno, že jsou všechny výsledky stejně
  pravděpodobné (například považovat součty 11 a 12 na dvou kostkách za stejně
  pravděpodobné jako v Leibnizově omylu).

  Pomůže objekty *očíslovat* (label objects), tj. považovat je za rozlišitelné,
  i když vypadají stejně. Pak bývají výsledky skutečně stejně pravděpodobné.
]

#karticka(id: "pravidlo-nasobeni", druh: "veta")[
  Pravidlo násobení
][
  Uvažujme složený pokus ze dvou dílčích pokusů A a B. Má-li pokus A $a$ možných
  výsledků a pro každý z nich má pokus B $b$ možných výsledků, má složený pokus
  $a b$ možných výsledků (multiplication rule).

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
  Zdůvodnění: posloupnost $k$ teček a $n - 1$ přepážek.

  Pozor: tyto možnosti _nejsou_ obecně stejně pravděpodobné, nelze je dosadit do
  naivní definice.
]

#karticka(id: "tabulka-vyberu", druh: "tvrzeni")[
  Počty výběrů $k$ objektů z $n$ podle vracení a pořadí
][
  #table(
    columns: 3,
    [], [záleží na pořadí], [nezáleží na pořadí],
    [s vracením], [$n^k$], [$binom(n + k - 1, k)$],
    [bez vracení], [$n(n - 1) dots.c (n - k + 1)$], [$binom(n, k)$],
  )
]

#karticka(id: "dukaz-pribehem", druh: "definice")[
  Co je důkaz příběhem (story proof)?
][
  Důkaz identity tím, že se interpretuje (obvykle jako počítání téže množiny
  dvěma způsoby) místo algebraické úpravy. Příklady:
  - $binom(n, k) = binom(n, n - k)$: vybrat $k$ lidí je totéž co vybrat $n - k$,
    kteří vybráni nebudou.
  - $n binom(n - 1, k - 1) = k binom(n, k)$ (kapitán týmu, team captain):
    vybrat nejdřív kapitána a pak zbytek týmu, nebo nejdřív tým a pak z něj
    kapitána.
]

#karticka(id: "vandermondova-identita", druh: "tvrzeni")[
  Vandermondova identita
][
  $ binom(m + n, k) = sum_(j = 0)^k binom(m, j) binom(n, k - j). $
  Důkaz příběhem: komise o $k$ členech z $m$ mužů a $n$ žen; rozdělíme podle
  počtu $j$ mužů v komisi.
]

#karticka(id: "obecna-definice-pravdepodobnosti", druh: "definice")[
  Obecná definice pravděpodobnosti (axiomy)
][
  *Pravděpodobnostní prostor* (probability space) tvoří výběrový prostor $S$ a
  pravděpodobnostní funkce $P$, která jevu $A subset.eq S$ přiřadí reálné číslo
  $P(A) in [0, 1]$ tak, že
  + $P(emptyset) = 0$, $P(S) = 1$,
  + jsou-li $A_1, A_2, ...$ disjunktní jevy, pak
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
]

#karticka(id: "de-montmortova-uloha", druh: "tvrzeni")[
  De Montmortova úloha (úloha o shodách)
][
  Zamíchaný balíček karet očíslovaných $1, ..., n$; shoda nastane, když $i$-tá
  karta v pořadí má číslo $i$ (de Montmort's matching problem). Z principu
  inkluze a exkluze
  $ P("alespoň jedna shoda") = 1 - 1/2! + 1/3! - dots.c + (-1)^(n + 1) 1/n!
    approx 1 - 1/e approx 0.63. $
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
    pravděpodobnost mimo $[0, 1]$ nebo náhodná veličina místo čísla.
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
  Pro jevy $A$, $B$ s kladnými pravděpodobnostmi platí
  $ P(A|B) / P(A^c|B) = P(B|A) / P(B|A^c) dot P(A) / P(A^c). $
  Aposteriorní šance = věrohodnostní poměr (likelihood ratio) × apriorní šance.
]

#karticka(id: "veta-o-uplne-pravdepodobnosti", druh: "veta")[
  Věta o úplné pravděpodobnosti
][
  Nechť $A_1, ..., A_n$ je rozklad výběrového prostoru $S$ (disjunktní jevy se
  sjednocením $S$) a $P(A_i) > 0$ pro všechna $i$. Pak (law of total probability,
  LOTP)
  $ P(B) = sum_(i = 1)^n P(B|A_i) P(A_i). $
]

#karticka(id: "podminena-pravdepodobnost-je-pravdepodobnost", druh: "tvrzeni")[
  Je podmíněná pravděpodobnost pravděpodobností?
][
  Ano. Pro pevný jev $E$, $P(E) > 0$, splňuje funkce $tilde(P)(A) = P(A|E)$ oba
  axiomy pravděpodobnosti. Proto pro ni platí všechny věty o pravděpodobnosti
  (doplněk, inkluze a exkluze, Bayesova věta, LOTP, …), jen se ke všemu přidá
  podmínka $E$.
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
  Aktualizace pravděpodobnosti po dvou pozorováních najednou a postupně
][
  Je jedno, zda $P(A|B, C)$ spočítáme najednou, nebo nejdřív podmíníme $B$ a
  vzniklou aposteriorní pravděpodobnost použijeme jako novou apriorní
  pravděpodobnost při podmínění $C$ (Bayesova věta s dodatečnou podmínkou),
  nebo v opačném pořadí. Výsledek je vždy stejný.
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
  což nezávislost neimplikuje.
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
    jevu se stanou závislými, když víme, že jev nastal.
  - Podmíněná nezávislost za podmínky $E$ nedává podmíněnou nezávislost za
    podmínky $E^c$.
]

#karticka(id: "podminit-tim-co-bychom-chteli-vedet", druh: "postup")[
  Čím podmínit, když chceme úlohu rozložit pomocí věty o úplné pravděpodobnosti?
][
  „Podmiň tím, co bys chtěl vědět“ (condition on what you wish you knew):
  zvolit rozklad podle informace, jejíž znalost by úlohu zjednodušila. V každém
  případě spočítat podmíněnou pravděpodobnost a výsledky sečíst podle LOTP.
]

#karticka(id: "analyza-prvniho-kroku", druh: "postup")[
  Jak řešit úlohy, které probíhají v několika krocích (například hra do
  vyřazení)?
][
  Analýzou prvního kroku (first-step analysis): podmínit výsledkem prvního kroku.
  Po něm je situace často stejná jako na začátku (s jinými parametry), takže
  vznikne rekurentní vztah (diferenční rovnice) pro hledanou pravděpodobnost.
  Příklady: ruinování hráče, větvící proces (améba).
]

#karticka(id: "bayes-a-lotp-spolu", druh: "postup")[
  Jak spočítat $P(A|B)$, když známe $P(B|A)$, $P(B|A^c)$ a $P(A)$ (například
  pozitivní test na vzácnou nemoc)?
][
  Bayesova věta, kde jmenovatel spočítáme z věty o úplné pravděpodobnosti:
  $ P(A|B) = (P(B|A) P(A)) / (P(B|A) P(A) + P(B|A^c) P(A^c)). $
  U vzácné nemoci je výsledek často překvapivě malý, protože $P(A)$ je malé.
]

#karticka(id: "montyho-problem", druh: "tvrzeni")[
  Problém Montyho Halla
][
  Za jedněmi ze tří dveří je auto. Soutěžící zvolí dveře, Monty (který ví, kde
  je auto) otevře jiné dveře s kozou, vždy když může, a při volbě mezi dvěma
  kozami volí náhodně. Strategie „vždy změnit volbu“ vyhraje auto
  s pravděpodobností $2/3$, strategie „neměnit“ s pravděpodobností $1/3$.

  Zdůvodnění: podmínit tím, kde je auto. Změna volby vyhraje, právě když
  původní volba byla špatná.
]

#karticka(id: "ruinovani-hrace", druh: "tvrzeni")[
  Ruinování hráče
][
  Hráči A a B sázejí po 1 dolaru, A vyhraje každou sázku nezávisle
  s pravděpodobností $p$, $q = 1 - p$. Celkem mají $N$ dolarů a A začíná s $i$
  dolary (gambler's ruin). Pravděpodobnost, že A vyhraje vše, je
  $ p_i = cases(
      (1 - (q\/p)^i) / (1 - (q\/p)^N) & "pro" p != 1/2,
      i / N & "pro" p = 1/2.
    ) $
  Odvození: analýza prvního kroku dá $p_i = p dot p_(i + 1) + q dot p_(i - 1)$,
  $p_0 = 0$, $p_N = 1$.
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
  sloučení skupin vychází lépe (Simpson's paradox). Vzniká, když $C$ souvisí
  s $A$ i s $B$; agregovat data je třeba s rozmyslem.
]
