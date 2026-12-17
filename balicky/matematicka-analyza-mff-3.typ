#import "karticky.typ": balicek, karticka

#balicek(nazev: [Matematická analýza 3 (MFF)])[
  Definice, věty, lemmata a důsledky podle přednášky L. Picka
  _Matematická analýza 3_, zimní semestr 2025–2026, MFF UK.
  Kapitoly 11–13: diferenciální rovnice, funkce více proměnných II,
  metrické prostory III.
]

// Zkratky platné pro všechny kartičky v souboru
#let tg = math.op("tg")
#let arctg = math.op("arctg")
#let sign = math.op("sign")
#let Int = math.op("Int")
#let Ker = math.op("Ker")
#let Lin = math.op("Lin")
#let st = math.op("st")
#let diam = math.op("diam")
#let pd(f, x) = $(partial #f) / (partial #x)$

// ===== 11. Diferenciální rovnice =====

#karticka(id: "diferencialni-rovnice", druh: "definice")[
  Definice diferenciální rovnice
][
  Diferenciální rovnicí rozumíme rovnici tvaru
  $ F(y^((n)), y^((n-1)), ..., y', y, x) = 0, $
  kde $F$ je reálná funkce $n + 2$ proměnných.
]

#karticka(id: "reseni-diferencialni-rovnice", druh: "definice")[
  Definice řešení a maximálního řešení diferenciální rovnice
][
  Řešením rovnice $F(y^((n)), ..., y', y, x) = 0$ rozumíme reálnou funkci $y$
  definovanou na neprázdném otevřeném intervalu $I$, která má v každém bodě $I$
  vlastní $n$-tou derivaci a pro každé $x in I$ platí
  $ F(y^((n)) (x), ..., y'(x), y(x), x) = 0. $

  Řešení $y$ je maximální, pokud neexistuje řešení $z$ s
  $D(y) subset.neq D(z)$, které se na $D(y)$ shoduje s $y$.
]

#karticka(id: "rovnice-se-separovanymi-promennymi", druh: "definice")[
  Definice rovnice se separovanými proměnnými
][
  Rovnice se separovanými proměnnými je rovnice tvaru
  $ y' = g(y) h(x). $
  Je-li $g(c) = 0$, je konstantní funkce $y(x) = c$ jejím řešením (singulární
  neboli stacionární řešení).
]

#karticka(id: "lepeni-reseni", druh: "veta")[
  Věta o lepení řešení (Věta 11.1)
][
  Nechť $G subset RR^2$, $a, A in RR$, $[a, A] in G$, $delta, eta > 0$,
  $(a - delta, a + eta) times {A} subset G$ a $F: G -> RR$ je spojitá. Nechť
  $y_l$ je řešením rovnice $y' = F(x, y)$ na $(a - delta, a)$, $y_r$ jejím
  řešením na $(a, a + eta)$ a
  $ lim_(x -> a-) y_l (x) = lim_(x -> a+) y_r (x) = A. $
  Pak funkce $y$ definovaná předpisem $y = y_l$ na $(a - delta, a)$,
  $y(a) = A$ a $y = y_r$ na $(a, a + eta)$ je řešením rovnice $y' = F(x, y)$
  na $(a - delta, a + eta)$.
]

#karticka(id: "algoritmus-separace-promennych", druh: "tvrzeni")[
  Algoritmus pro hledání maximálních řešení rovnice $y' = g(y) h(x)$ se
  spojitými $g$, $h$
][
  + Určíme všechny maximální otevřené intervaly obsažené v $D(h)$.
  + Najdeme všechny nulové body $g$. Je-li $g(c) = 0$, je $y(x) = c$ řešením
    na každém intervalu z kroku 1 (singulární neboli stacionární řešení).
  + Určíme všechny maximální otevřené intervaly, na kterých je $g$ nenulová.
  + Vezmeme interval $I$ z kroku 1 a interval $J$ z kroku 3 a hledáme řešení
    definovaná v $I$ s hodnotami v $J$. Pro ně platí
    $(y'(x)) / (g(y(x))) = h(x)$. Je-li $H$ primitivní funkce k $h$ na $I$ a $G$
    primitivní funkce k $1 / g$ na $J$, existuje $c in RR$ s
    $G(y(x)) = H(x) + c$.
  + Pro zvolené $c in RR$ najdeme všechny maximální neprázdné otevřené
    intervaly obsažené v ${x in I; H(x) + c in G(J)}$. Na každém z nich je
    $ y(x) = G^(-1) (H(x) + c). $
    ($G^(-1): G(J) -> RR$ existuje, protože $g$ je na $J$ spojitá a nenulová,
    tedy nemění znaménko a $G$ je na $J$ ryze monotónní.)
  + Z řešení z kroku 5 a singulárních řešení z kroku 2 slepíme všechna
    maximální řešení pomocí věty o lepení řešení (Věta 11.1).
]

#karticka(id: "reseni-rovnice-se-separovanymi-promennymi", druh: "veta")[
  Věta o řešení rovnice se separovanými proměnnými (Věta 11.2)
][
  Nechť $a, b, c, d in RR^*$, $a < b$, $c < d$, $[x_0, y_0] in (a, b) times (c, d)$,
  $h: (a, b) -> RR$ je spojitá a $g: (c, d) -> RR$ je spojitá a nenulová.
  Označme
  $ H(x) = integral_(x_0)^x h(t) dif t, quad
    G(y) = integral_(y_0)^y 1 / g(t) dif t. $
  Potom existuje právě jedno maximální řešení $y$ rovnice $y' = g(y) h(x)$
  splňující $y(x_0) = y_0$. Jeho definičním intervalem $I$ je maximální interval
  tvaru $(x_0 - delta, x_0 + eta) subset (a, b)$, pro který
  $H(x) in G((c, d))$ pro $x in I$, a na něm platí $y = G^(-1) compose H$.
]

#karticka(id: "reseni-homogenni-linearni-rovnice-prvniho-radu", druh: "tvrzeni")[
  Maximální řešení rovnice $y' + p y = 0$
][
  Nechť $a, b in RR^*$, $a < b$, $p: (a, b) -> RR$ je spojitá a $P$ je
  primitivní funkce k $p$ na $(a, b)$. Pak maximální řešení rovnice
  $y' + p y = 0$ jsou právě funkce
  $ y(x) = k e^(-P(x)), quad x in (a, b), quad k in RR. $
]

#karticka(id: "linearni-rovnice-prvniho-radu", druh: "definice")[
  Definice lineární diferenciální rovnice prvního řádu
][
  Nechť $a, b in RR^*$, $a < b$, a $p, q: (a, b) -> RR$ jsou spojité. Rovnici
  $ y' + p y = q $
  nazýváme lineární diferenciální rovnicí prvního řádu. Homogenní rovnicí k ní
  příslušející nazýváme rovnici $y' + p y = 0$.
]

#karticka(id: "reseni-linearni-rovnice-prvniho-radu", druh: "veta")[
  Věta o řešení lineární diferenciální rovnice prvního řádu (Věta 11.3)
][
  Nechť $a, b in RR^*$, $a < b$, $p, q: (a, b) -> RR$ jsou spojité,
  $x_0 in (a, b)$ a $y_0 in RR$. Potom existuje právě jedno maximální řešení $y$
  rovnice $y' + p y = q$ splňující $y(x_0) = y_0$. Je dáno vztahem
  $ y(x) = (integral_(x_0)^x q(t) e^(P(t)) dif t) e^(-P(x))
    + y_0 e^(-P(x)), quad x in (a, b), $
  kde $P$ je primitivní funkce k $p$ na $(a, b)$ splňující $P(x_0) = 0$.

  (Tvar lze odvodit metodou variace konstant: hledáme řešení ve tvaru
  $y(x) = k(x) e^(-P(x))$.)
]

#karticka(id: "linearni-rovnice-s-konstantnimi-koeficienty", druh: "definice")[
  Definice lineární diferenciální rovnice $n$-tého řádu s konstantními koeficienty
][
  Je to rovnice tvaru
  $ y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_1 y' + a_0 y = f, $
  kde $n in NN$, $a, b in RR^*$, $a < b$, $a_0, ..., a_(n-1) in RR$ a
  $f: (a, b) -> RR$ je spojitá. Homogenní rovnicí k ní příslušející rozumíme
  rovnici
  $ y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_1 y' + a_0 y = 0. $
]

#karticka(id: "existence-jednoznacnost-konstantni-koeficienty", druh: "veta")[
  Existence a jednoznačnost řešení lineární rovnice s konstantními koeficienty
  (Věta 11.4)
][
  Nechť $n in NN$, $a, b in RR^*$, $a < b$, $f: (a, b) -> RR$ je spojitá,
  $x_0 in (a, b)$ a $a_0, ..., a_(n-1), y_0, ..., y_(n-1) in RR$. Pak existuje
  právě jedno maximální řešení $y$ rovnice
  $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_0 y = f$ splňující
  $ y(x_0) = y_0, quad y'(x_0) = y_1, quad ..., quad
    y^((n-1)) (x_0) = y_(n-1). $
  Toto řešení je definováno na celém intervalu $(a, b)$.
]

#karticka(id: "mnozina-reseni-konstantni-koeficienty", druh: "veta")[
  Množina řešení lineární rovnice s konstantními koeficienty (Věta 11.5)
][
  + Maximální řešení homogenní rovnice
    $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_0 y = 0$ jsou definována na celém
    $RR$ a tvoří vektorový podprostor dimenze $n$ prostoru $C^n (RR)$.
  + Nechť $y_p$ je maximální řešení rovnice
    $y^((n)) + dots.c + a_0 y = f$. Pak $y$ je jejím maximálním řešením právě
    tehdy, když $y = y_p + y_h$, kde $y_h$ je vhodné řešení homogenní rovnice.
]

#karticka(id: "fundamentalni-system-rovnice", druh: "definice")[
  Definice fundamentálního systému lineární rovnice s konstantními koeficienty
][
  Fundamentálním systémem rovnice
  $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_1 y' + a_0 y = 0$ rozumíme
  jakoukoli bázi prostoru všech maximálních řešení této rovnice.
]

#karticka(id: "charakteristicky-polynom", druh: "definice")[
  Definice charakteristického polynomu lineární rovnice s konstantními koeficienty
][
  Charakteristickým polynomem rovnice
  $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_1 y' + a_0 y = 0$ rozumíme polynom
  $ chi(lambda) = lambda^n + a_(n-1) lambda^(n-1) + dots.c + a_1 lambda + a_0,
    quad lambda in CC. $
]

#karticka(id: "fundamentalni-system-konstantni-koeficienty", druh: "veta")[
  Fundamentální systém lineární rovnice s konstantními koeficienty (Věta 11.6)
][
  Nechť $lambda_1, ..., lambda_s$ jsou všechny různé reálné kořeny
  charakteristického polynomu $chi$ s násobnostmi $r_1, ..., r_s$ a
  $alpha_1 + i beta_1, ..., alpha_l + i beta_l$ ($alpha_j, beta_j in RR$) jsou
  všechny navzájem různé kořeny $chi$ s kladnou imaginární částí s násobnostmi
  $q_1, ..., q_l$. Pak funkce
  $ x^k e^(lambda_j x), quad k = 0, ..., r_j - 1, quad j = 1, ..., s, $
  $ x^k e^(alpha_j x) cos beta_j x, quad x^k e^(alpha_j x) sin beta_j x,
    quad k = 0, ..., q_j - 1, quad j = 1, ..., l, $
  tvoří fundamentální systém homogenní rovnice.
]

#karticka(id: "specialni-prava-strana", druh: "veta")[
  Partikulární řešení rovnice se speciální pravou stranou (Věta 11.7)
][
  Nechť $a, b in RR^*$, $a < b$, $mu, nu in RR$, $P, Q$ jsou polynomy a
  $ f(x) = e^(mu x) (P(x) cos nu x + Q(x) sin nu x), quad x in (a, b). $
  Nechť $m in NN union {0}$ je násobnost čísla $mu + i nu$ jakožto kořene
  charakteristického polynomu. Potom existuje řešení rovnice
  $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_0 y = f$ ve tvaru
  $ y(x) = x^m e^(mu x) (R(x) cos nu x + S(x) sin nu x), quad x in (a, b), $
  kde $R, S$ jsou polynomy stupně nejvýše $max{st P, st Q}$.
]

#karticka(id: "regularita-fundamentalniho-systemu-rovnice", druh: "veta")[
  Regularita fundamentálního systému lineární rovnice s konstantními koeficienty
  (Věta 11.8)
][
  Nechť ${y_1, ..., y_n}$ je fundamentální systém rovnice
  $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_0 y = 0$. Potom je matice
  $ A(x) = mat(
      y_1 (x), dots.c, y_n (x);
      dots.v, , dots.v;
      y_1^((n-1)) (x), dots.c, y_n^((n-1)) (x)
    ) $
  regulární pro každé $x in RR$.
]

#karticka(id: "variace-konstant-rovnice-vyssiho-radu", druh: "tvrzeni")[
  Metoda variace konstant pro lineární rovnici $n$-tého řádu
][
  Nechť ${y_1, ..., y_n}$ je fundamentální systém homogenní rovnice a $A(x)$
  matice z Věty 11.8. Řešení rovnice
  $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_0 y = f$ hledáme ve tvaru
  $y = c_1 y_1 + dots.c + c_n y_n$, kde $c_i in C^1 ((a, b))$ splňují
  $ A(x) c'(x) = (0, ..., 0, f(x))^T, quad x in (a, b). $
  Podle Cramerova pravidla je $c'_i (x) = (det A_i (x)) / (det A(x))$, kde $A_i$
  vznikne z $A$ nahrazením $i$-tého sloupce vektorem $(0, ..., 0, f)^T$; funkce
  $c_i$ dostaneme integrací.
]

#karticka(id: "soustava-diferencialnich-rovnic", druh: "definice")[
  Definice soustavy diferenciálních rovnic, jejího řešení, počáteční úlohy a
  maximálního řešení
][
  Nechť $n in NN$, $G subset RR^(n+1)$ je neprázdná otevřená a $f: G -> RR^n$.
  Soustava $y' = f(x, y)$ znamená $y'_i = f_i (x, y_1, ..., y_n)$,
  $i = 1, ..., n$.

  Řešením je vektorová funkce $y = (y_1, ..., y_n)$ na otevřeném neprázdném
  intervalu $J$, pro kterou pro každé $x in J$ a $i$ existuje vlastní $y'_i (x)$
  a platí $y'(x) = f(x, y(x))$.

  Počáteční úloha: hledáme řešení splňující $y(x_0) = y^0$, kde
  $[x_0, y^0] in G$.

  Řešení $y$ na $J$ je maximální, jestliže pro každé řešení $z$ na intervalu
  $I supset J$ s $z = y$ na $J$ platí $I = J$.
]

#karticka(id: "prevod-rovnice-na-soustavu", druh: "tvrzeni")[
  Převod rovnice $n$-tého řádu na soustavu rovnic prvního řádu
][
  Uvažujme rovnici $y^((n)) = f(x, y, y', ..., y^((n-1)))$ a soustavu
  $ y'_1 = y_2, quad y'_2 = y_3, quad ..., quad y'_(n-1) = y_n, quad
    y'_n = f(x, y_1, ..., y_n). $
  Řeší-li $y$ soustavu, pak $y_1$ řeší rovnici. Obráceně, řeší-li $z$ rovnici,
  pak $(z, z', ..., z^((n-1)))$ řeší soustavu.
]

#karticka(id: "peanova-veta", druh: "veta")[
  Peanova věta (Věta 11.9)
][
  Nechť $G subset RR times RR^n$ je otevřená neprázdná množina a
  $f: G -> RR^n$ je spojitá na $G$. Pak pro každé $[x_0, y^0] in G$ existuje
  maximální řešení soustavy $y' = f(x, y)$ splňující $y(x_0) = y^0$.
]

#karticka(id: "picardova-veta", druh: "veta")[
  Picardova věta (Věta 11.10)
][
  Nechť $G subset RR times RR^n$ je otevřená neprázdná množina, $f: G -> RR^n$
  je spojité a lokálně lipschitzovské v $y$, tj. pro každé $[x, y] in G$
  existují $epsilon > 0$ a $K > 0$ taková, že pro všechny body
  $[s, y^1], [s, y^2] in B([x, y], epsilon)$ platí
  $ norm(f(s, y^1) - f(s, y^2)) <= K norm(y^1 - y^2). $
  Pak pro každé $[x_0, y^0] in G$ existuje právě jedno maximální řešení $y$
  soustavy $y' = f(x, y)$ splňující $y(x_0) = y^0$.

  (Je-li $f in C^1 (G)$, je $f$ lokálně lipschitzovské v $y$.)
]

#karticka(id: "soustava-linearnich-rovnic", druh: "definice")[
  Definice soustavy lineárních diferenciálních rovnic a homogenní soustavy
][
  Nechť $n in NN$, $alpha, beta in RR^*$, $alpha < beta$ a
  $a_(i j), b_i: (alpha, beta) -> RR$ jsou spojité. Soustava lineárních
  diferenciálních rovnic je soustava
  $ y'_i = a_(i 1) y_1 + dots.c + a_(i n) y_n + b_i, quad i = 1, ..., n, $
  ve vektorovém tvaru $y' = A y + b$, kde $A = (a_(i j))$ a
  $b = (b_1, ..., b_n)^T$. Homogenní soustavou k ní příslušející rozumíme
  soustavu $y' = A y$.
]

#karticka(id: "existence-jednoznacnost-linearni-soustavy", druh: "veta")[
  Existence a jednoznačnost řešení soustavy lineárních diferenciálních rovnic
  (Věta 11.11)
][
  Nechť $n in NN$, $alpha, beta in RR^*$, $alpha < beta$, $x_0 in (alpha, beta)$
  a $y^0 in RR^n$. Nechť $A: (alpha, beta) -> M(n times n)$ a
  $b: (alpha, beta) -> RR^n$ jsou spojitá. Potom existuje právě jedno maximální
  řešení $y$ soustavy $y' = A y + b$ splňující $y(x_0) = y^0$ a toto řešení je
  definováno na celém intervalu $(alpha, beta)$.
]

#karticka(id: "mnozina-reseni-homogenni-soustavy", druh: "veta")[
  Množina řešení homogenní soustavy lineárních diferenciálních rovnic
  (Věta 11.12)
][
  Nechť $n in NN$, $alpha, beta in RR^*$, $alpha < beta$ a
  $A: (alpha, beta) -> M(n times n)$ je spojité. Potom množina všech
  maximálních řešení soustavy $y' = A y$ tvoří vektorový podprostor prostoru
  $C^1 ((alpha, beta), RR^n)$ dimenze $n$.
]

#karticka(id: "tvar-reseni-linearni-soustavy", druh: "veta")[
  Tvar řešení soustavy lineárních diferenciálních rovnic (Věta 11.13)
][
  Nechť $n in NN$, $alpha, beta in RR^*$, $alpha < beta$,
  $A: (alpha, beta) -> M(n times n)$ a $b: (alpha, beta) -> RR^n$ jsou spojitá a
  $y_p$ je řešení soustavy $y' = A y + b$ na $(alpha, beta)$. Potom každé
  řešení $y$ této soustavy na $(alpha, beta)$ má tvar $y = y_p + y_h$, kde $y_h$
  je nějaké řešení soustavy $y' = A y$ na $(alpha, beta)$ (a každá taková funkce
  je řešením).
]

#karticka(id: "fundamentalni-system-soustavy", druh: "definice")[
  Definice fundamentálního systému a fundamentální matice homogenní lineární
  soustavy
][
  Jakoukoli bázi $(y^1, ..., y^n)$ prostoru řešení soustavy $y' = A y$ na
  $(alpha, beta)$ nazýváme fundamentálním systémem této soustavy a matici
  $ Phi(x) = mat(
      y^1_1 (x), dots.c, y^n_1 (x);
      dots.v, dots.down, dots.v;
      y^1_n (x), dots.c, y^n_n (x)
    ), $
  jejíž sloupce jsou $y^1 (x), ..., y^n (x)$, nazýváme fundamentální maticí.
]

#karticka(id: "regularita-fundamentalni-matice", druh: "veta")[
  Regularita fundamentálního systému homogenní lineární soustavy (Věta 11.14)
][
  Nechť $n in NN$, $alpha, beta in RR^*$, $alpha < beta$,
  $A: (alpha, beta) -> M(n times n)$ je spojité, $(y^1, ..., y^n)$ je
  fundamentální systém soustavy $y' = A y$ a $Phi$ příslušná fundamentální
  matice. Potom je $Phi(x)$ regulární pro každé $x in (alpha, beta)$.
]

#karticka(id: "variace-konstant-soustava", druh: "veta")[
  Variace konstant pro soustavu lineárních diferenciálních rovnic (Věta 11.15)
][
  Nechť $n in NN$, $alpha, beta in RR^*$, $alpha < beta$,
  $A: (alpha, beta) -> M(n times n)$ a $b: (alpha, beta) -> RR^n$ jsou spojitá,
  $x_0 in (alpha, beta)$ a $y^0 in RR^n$. Potom maximální řešení soustavy
  $y' = A y + b$ s počáteční podmínkou $y(x_0) = y^0$ má tvar
  $ y(x) = Phi(x) Phi^(-1) (x_0) y^0
    + Phi(x) integral_(x_0)^x Phi^(-1) (t) b(t) dif t, quad x in (alpha, beta), $
  kde $Phi$ je fundamentální matice soustavy $y' = A y$.
]

#karticka(id: "derivace-reseni-soustavy-s-konstantnimi-koeficienty", druh: "veta")[
  Řešení soustavy lineárních rovnic s konstantními koeficienty (Věta 11.16)
][
  Nechť $A in M(n times n)$ a $y: RR -> RR^n$ je řešením soustavy $y' = A y$.
  Pak $y in C^oo (RR)$ a pro každé $k in NN$ platí
  $ y^((k)) (x) = A^k y(x), quad x in RR. $
]

#karticka(id: "lambda-matice", druh: "definice")[
  Definice $lambda$-matice a jejích řádkových úprav
][
  $lambda$-matice je matice, jejíž prvky jsou polynomy v proměnné $lambda$.
  Řádkovými úpravami $lambda$-matice rozumíme
  - záměnu dvou řádků,
  - vynásobení řádku nenulovou konstantou,
  - přičtení $P(lambda)$-násobku jednoho řádku k jinému řádku, kde $P$ je
    polynom.
]

#karticka(id: "uprava-sloupce-lambda-matice", druh: "veta")[
  Úprava sloupce $lambda$-matice (Věta 11.17)
][
  Nechť $Lambda = (P_1, ..., P_n)^T$ je $lambda$-matice o rozměrech $n times 1$.
  Potom ji lze konečnou posloupností řádkových úprav převést na $lambda$-matici
  $tilde(Lambda) = (tilde(P)_1, ..., tilde(P)_n)^T$, kde nejvýše jeden
  z polynomů $tilde(P)_1, ..., tilde(P)_n$ je nenulový.
]

#karticka(id: "uprava-matice-lambda-i-minus-a", druh: "veta")[
  Úprava matice $lambda I - A$ (Věta 11.18)
][
  Nechť $A in M(n times n)$. Pak lze $lambda$-matici $lambda I - A$ převést
  konečnou posloupností řádkových úprav na horní trojúhelníkovou $lambda$-matici.
  Výsledná $lambda$-matice má na diagonále nenulové polynomy, součet jejichž
  stupňů je $n$.
]

#karticka(id: "soustava-odpovidajici-lambda-matici", druh: "definice")[
  Definice $P(dif / (dif x)) y$ a soustavy odpovídající $lambda$-matici
][
  Pro polynom $P(lambda) = a_n lambda^n + dots.c + a_1 lambda + a_0$ a funkci
  $y$ s vlastní $n$-tou derivací na $RR$ značí $P(dif / (dif x)) y$ funkci
  $a_n y^((n)) + dots.c + a_1 y' + a_0 y$.

  Soustavou diferenciálních rovnic odpovídající $lambda$-matici
  $P = (P_(i j))$ typu $n times n$ rozumíme soustavu
  $ P_(i 1) (dif / (dif x)) y_1 + dots.c + P_(i n) (dif / (dif x)) y_n = 0,
    quad i = 1, ..., n. $
]

#karticka(id: "reseni-soustavy-po-radkovych-upravach", druh: "veta")[
  Řešení soustavy vzniklé pomocí řádkových úprav (Věta 11.19)
][
  Nechť $lambda$-matice $tilde(P)$ vznikla konečnou posloupností řádkových úprav
  $lambda$-matice $P$. Potom vektorová funkce $y: RR -> RR^n$ třídy $C^oo$ je
  řešením soustavy odpovídající $P$ právě tehdy, když je řešením soustavy
  odpovídající $tilde(P)$.
]

// ===== 12. Funkce více proměnných II =====

#karticka(id: "parcialni-derivace-vyssich-radu", druh: "definice")[
  Definice a značení parciálních derivací vyšších řádů
][
  Nechť $f$ je funkce z $RR^n$ do $RR$, $i, j in {1, ..., n}$ a $a in RR^n$.
  Parciální derivaci funkce $pd(f, x_i)$ podle $j$-té proměnné v bodě $a$
  značíme
  $ (partial^2 f) / (partial x_j partial x_i) (a)
    = (partial (pd(f, x_i))) / (partial x_j) (a), $
  pro $i = j$ též $(partial^2 f) / (partial x_i^2) (a)$. Obdobně značíme
  parciální derivace vyšších řádů.
]

#karticka(id: "trida-ck", druh: "definice")[
  Definice funkcí a zobrazení třídy $C^k$
][
  Nechť $G subset RR^n$ je otevřená a $k in NN$. Funkce $f: G -> RR$ je třídy
  $C^k$, pokud jsou všechny parciální derivace $f$ až do řádu $k$ včetně spojité
  na $G$; množinu takových funkcí značíme $C^k (G)$ a
  $C^oo (G) = inter.big_(k=1)^oo C^k (G)$. $C^0 (G)$ jsou spojité funkce na $G$.

  Zobrazení $f: G -> RR^m$ je třídy $C^k (G)$, jestliže jeho složky
  $f_1, ..., f_m$ jsou třídy $C^k (G)$.
]

#karticka(id: "vlastnosti-trid-ck", druh: "tvrzeni")[
  Vlastnosti tříd $C^k$
][
  Nechť $G subset RR^n$ je otevřená.
  + Je-li $f in C^1 (G)$, má $f$ derivaci v každém bodě $G$.
  + $C^0 (G) supset C^1 (G) supset C^2 (G) supset dots.c$
  + Je-li $k in NN union {oo}$ a $f, g in C^k (G)$, pak $f + g$, $f g$ a $c f$
    ($c in RR$) leží v $C^k (G)$; je-li navíc $g$ nenulová na $G$, je
    $f / g in C^k (G)$.
]

#karticka(id: "skladani-zobrazeni-tridy-ck", druh: "veta")[
  Skládání zobrazení třídy $C^k$ (Věta 12.1)
][
  Nechť $k in NN union {oo}$, $m, n, s in NN$, $G subset RR^n$ a $H subset RR^m$
  jsou otevřené, $f: G -> RR^m$ je třídy $C^k (G)$, $g: H -> RR^s$ je třídy
  $C^k (H)$ a $f(G) subset H$. Pak $g compose f$ je třídy $C^k (G)$.
]

#karticka(id: "zamennost-parcialnich-derivaci", druh: "veta")[
  Záměnnost parciálních derivací (Věta 12.2)
][
  Nechť $f$ je funkce z $RR^n$ do $RR$, $a in RR^n$ a $i, j in {1, ..., n}$.
  Jestliže obě funkce $pd(f, x_i)$ a $pd(f, x_j)$ mají totální diferenciál
  v $a$, potom
  $ (partial^2 f) / (partial x_i partial x_j) (a)
    = (partial^2 f) / (partial x_j partial x_i) (a). $
]

#karticka(id: "nezamennost-parcialnich-derivaci", druh: "tvrzeni")[
  Příklad funkce s nezáměnnými druhými parciálními derivacemi
][
  Funkce $f(x, y) = x y (x^2 - y^2) / (x^2 + y^2)$ pro $[x, y] != [0, 0]$ a
  $f(0, 0) = 0$ je třídy $C^1 (RR^2)$, ale
  $ (partial^2 f) / (partial x partial y) (0, 0) = 1 != -1
    = (partial^2 f) / (partial y partial x) (0, 0). $
]

#karticka(id: "zamennost-pro-c2", druh: "dusledek")[
  Záměnnost druhých parciálních derivací funkce třídy $C^2$
][
  Nechť $n in NN$, $G subset RR^n$ je otevřená, $f in C^2 (G)$, $a in G$ a
  $i, j in {1, ..., n}$. Potom
  $ (partial^2 f) / (partial x_i partial x_j) (a)
    = (partial^2 f) / (partial x_j partial x_i) (a). $
]

#karticka(id: "zamennost-pro-ck", druh: "dusledek")[
  Záměnnost parciálních derivací $k$-tého řádu funkce třídy $C^k$
][
  Nechť $k, n in NN$, $G subset RR^n$ je otevřená, $f in C^k (G)$, $a in G$,
  $pi$ je permutace množiny ${1, ..., k}$ a $i_1, ..., i_k in {1, ..., n}$.
  Potom
  $ (partial^k f) / (partial x_(i_k) dots.c partial x_(i_1)) (a)
    = (partial^k f) / (partial x_(i_(pi(k))) dots.c partial x_(i_(pi(1)))) (a). $
]

#karticka(id: "k-linearni-zobrazeni", druh: "definice")[
  Definice $k$-lineárního zobrazení
][
  Nechť $m, n, k in NN$. Zobrazení $L: (RR^n)^k -> RR^m$ je $k$-lineární,
  jestliže
  $ u |-> L(v^1, ..., v^(i-1), u, v^(i+1), ..., v^k) $
  je lineární zobrazení z $RR^n$ do $RR^m$ pro každé $i in {1, ..., k}$ a
  všechna $v^1, ..., v^(i-1), v^(i+1), ..., v^k in RR^n$. Množinu všech
  $k$-lineárních zobrazení z $(RR^n)^k$ do $RR^m$ značíme
  $cal(L)^k (RR^n, RR^m)$.
]

#karticka(id: "norma-obrazu-k-linearniho-zobrazeni", druh: "lemma")[
  Norma obrazu při $k$-lineárním zobrazení
][
  Nechť $m, n, k in NN$ a $L in cal(L)^k (RR^n, RR^m)$. Potom existuje
  $C in RR$ takové, že pro každé $u^1, ..., u^k in RR^n$ platí
  $ norm(L(u^1, ..., u^k))_(RR^m) <= C norm(u^1)_(RR^n) dots.c norm(u^k)_(RR^n). $
]

#karticka(id: "norma-k-linearniho-zobrazeni", druh: "definice")[
  Definice normy $k$-lineárního zobrazení
][
  Nechť $m, n, k in NN$ a $L in cal(L)^k (RR^n, RR^m)$. Normou zobrazení $L$
  rozumíme číslo
  $ norm(L)_(cal(L)^k (RR^n, RR^m)) = sup{norm(L(u^1, ..., u^k))_(RR^m);
    norm(u^1) <= 1, ..., norm(u^k) <= 1}. $
  S touto normou je $cal(L)^k (RR^n, RR^m)$ normovaný lineární prostor.
]

#karticka(id: "derivace-k-teho-radu", druh: "definice")[
  Definice derivace $k$-tého řádu zobrazení z $RR^n$ do $RR^m$
][
  Nechť $m, n, k in NN$, $k >= 2$, $f$ je zobrazení z $RR^n$ do $RR^m$ a
  $a in RR^n$. Derivací $k$-tého řádu zobrazení $f$ v bodě $a$ nazýváme
  $k$-lineární zobrazení $L: (RR^n)^k -> RR^m$ splňující
  $ lim_(h -> o) norm(f^((k-1)) (a + h) - f^((k-1)) (a)
      - L(h, dot, ..., dot))_(cal(L)^(k-1) (RR^n, RR^m)) / norm(h)_(RR^n) = 0, $
  značíme $L = f^((k)) (a)$.
]

#karticka(id: "derivace-vyssiho-radu-a-totalni-diferencial", druh: "veta")[
  Derivace vyššího řádu a totální diferenciál (Věta 12.3)
][
  Nechť $n, k in NN$, $f$ je zobrazení z $RR^n$ do $RR$, $a in RR^n$ a
  $L in cal(L)^k (RR^n, RR)$ je $k$-tá derivace $f$ v $a$. Potom mají všechny
  parciální derivace $f$ řádu $k - 1$ totální diferenciál v $a$ a pro každé
  $i_1, ..., i_k in {1, ..., n}$ platí
  $ L(e^(i_1), e^(i_2), ..., e^(i_k))
    = (partial^k f) / (partial x_(i_1) partial x_(i_2) dots.c partial x_(i_k)) (a). $
  Speciálně je $f^((k)) (a)$ určena jednoznačně.
]

#karticka(id: "symetrie-derivace", druh: "veta")[
  Symetrie derivace (Věta 12.4)
][
  Nechť $m, n, k in NN$, $f$ je zobrazení z $RR^n$ do $RR^m$, $a in RR^n$ a
  $f^((k)) (a)$ existuje. Potom je $f^((k)) (a)$ symetrické zobrazení, tj. pro
  každou permutaci $pi$ množiny ${1, ..., k}$ a každá $u^1, ..., u^k in RR^n$
  platí
  $ f^((k)) (a) (u^1, ..., u^k) = f^((k)) (a) (u^(pi(1)), ..., u^(pi(k))). $
]

#karticka(id: "postacujici-podminka-derivace-vyssiho-radu", druh: "veta")[
  Postačující podmínka pro existenci derivace vyššího řádu (Věta 12.5)
][
  Nechť $m, n, k in NN$, $f$ je zobrazení z $RR^n$ do $RR^m$, $G subset RR^n$
  je otevřená, $f in C^k (G)$ a $a in G$. Potom $f^((k)) (a)$ existuje.
]

#karticka(id: "hessova-matice", druh: "definice")[
  Definice Hessovy matice
][
  Nechť $f$ je funkce z $RR^n$ do $RR$, $a in RR^n$ a $f''(a)$ existuje. Hessova
  matice je symetrická matice
  $ H = ((partial^2 f) / (partial x_i partial x_j) (a))_(i, j = 1)^n. $
  Bilineární zobrazení $f''(a)$ je jí reprezentováno ve smyslu
  $f''(a)(u, v) = u^T H v$ pro všechna $u, v in RR^n$.
]

#karticka(id: "diferencial-k-teho-radu", druh: "definice")[
  Definice druhého diferenciálu a diferenciálu $k$-tého řádu
][
  Nechť $n in NN$, $f$ je funkce z $RR^n$ do $RR$, $a in RR^n$ a $f''(a)$
  existuje. Druhým diferenciálem funkce $f$ v bodě $a$ nazýváme kvadratickou
  formu $h |-> f''(a)(h, h)$. Podobně diferenciálem $k$-tého řádu funkce $f$
  v bodě $a$ rozumíme zobrazení $h |-> f^((k)) (a)(h, ..., h)$.
]

#karticka(id: "tayloruv-polynom-vice-promennych", druh: "definice")[
  Definice Taylorova polynomu funkce více proměnných
][
  Nechť $k, n in NN$, $f$ je funkce z $RR^n$ do $RR$, $a in RR^n$ a
  $f^((k)) (a)$ existuje. Taylorovým polynomem $k$-tého řádu funkce $f$ v bodě
  $a$ rozumíme polynom $n$ proměnných
  $ T_k^(f, a) (x) = f(a) + sum_(j=1)^k 1 / j! f^((j)) (a)(x - a, ..., x - a),
    quad x in RR^n, $
  kde vektor $(x - a, ..., x - a)$ má $j$ složek.
]

#karticka(id: "lagrangeuv-tvar-zbytku-vice-promennych", druh: "veta")[
  Lagrangeův tvar zbytku pro funkce více proměnných (Věta 12.6)
][
  Nechť $n in NN$, $k in NN union {0}$, $f$ je zobrazení z $RR^n$ do $RR$,
  $G subset RR^n$ je otevřená konvexní množina, $f in C^(k+1) (G)$ a
  $a, x in G$. Potom existuje $xi$ ležící na úsečce spojující $a$ a $x$
  takové, že
  $ f(x) = T_k^(f, a) (x) + 1 / (k + 1)! f^((k+1)) (xi)(x - a, ..., x - a). $
]

#karticka(id: "peanuv-tvar-zbytku-vice-promennych", druh: "veta")[
  Peanův tvar zbytku pro funkce více proměnných (Věta 12.7)
][
  Nechť $n in NN$, $k in NN union {0}$, $f$ je zobrazení z $RR^n$ do $RR$,
  $a in RR^n$ a $f$ je třídy $C^k$ na jistém okolí $a$. Potom
  $ lim_(x -> a) (f(x) - T_k^(f, a) (x)) / norm(x - a)^k = 0, $
  tj. $f(x) = T_k^(f, a) (x) + o(norm(x - a)^k)$ pro $x -> a$.
]

#karticka(id: "veta-o-implicitni-funkci", druh: "veta")[
  Věta o implicitně zadané funkci (Věta 12.8)
][
  Nechť $n in NN$, $k in NN union {oo}$, $G subset RR^(n+1)$ je otevřená,
  $F: G -> RR$, $tilde(x) in RR^n$, $tilde(y) in RR$, $[tilde(x), tilde(y)] in G$
  a platí
  + $F in C^k (G)$,
  + $F(tilde(x), tilde(y)) = 0$,
  + $pd(F, y) (tilde(x), tilde(y)) != 0$.
  Potom existují okolí $U subset RR^n$ bodu $tilde(x)$ a $V subset RR$ bodu
  $tilde(y)$ taková, že $U times V subset G$ a pro každé $x in U$ existuje právě
  jedno $y in V$ s $F(x, y) = 0$. Označíme-li ho $phi(x)$, pak
  $phi in C^k (U)$ a
  $ pd(phi, x_i) (x) = - (pd(F, x_i) (x, phi(x))) / (pd(F, y) (x, phi(x))),
    quad i in {1, ..., n}, space x in U. $
]

#karticka(id: "veta-o-implicitnich-funkcich", druh: "veta")[
  Věta o implicitně zadaných funkcích (Věta 12.9)
][
  Nechť $m, n in NN$, $k in NN union {oo}$, $G subset RR^(n+m)$ je otevřená,
  $F: G -> RR^m$, $tilde(x) in RR^n$, $tilde(y) in RR^m$,
  $[tilde(x), tilde(y)] in G$ a platí
  + $F in C^k (G)$,
  + $F(tilde(x), tilde(y)) = o$,
  + $det (pd(F_i, y_j) (tilde(x), tilde(y)))_(i, j = 1)^m != 0$.
  Potom existují okolí $U subset RR^n$ bodu $tilde(x)$ a $V subset RR^m$ bodu
  $tilde(y)$ taková, že $U times V subset G$ a pro každé $x in U$ existuje právě
  jedno $y in V$ s $F(x, y) = o$. Označíme-li ho $phi(x)$, pak
  $phi in C^k (U)$.
]

#karticka(id: "parcialni-derivace-implicitnich-funkci", druh: "tvrzeni")[
  Výpočet parciálních derivací implicitně zadaných funkcí
][
  Za předpokladů Věty 12.9 derivujeme rovnosti $F_j (x, phi(x)) = 0$ podle
  $x_i$ a dosadíme $x = tilde(x)$. Dostaneme soustavu
  $ sum_(k=1)^m pd(F_j, y_k) (tilde(x), tilde(y)) pd(phi_k, x_i) (tilde(x))
    = - pd(F_j, x_i) (tilde(x), tilde(y)), quad j = 1, ..., m, $
  s regulární maticí $(pd(F_j, y_k) (tilde(x), tilde(y)))_(j, k)$. Podle Cramerova
  pravidla je $pd(phi_k, x_i) (tilde(x))$ podíl determinantu matice, v níž je
  $k$-tý sloupec nahrazen vektorem $(-pd(F_j, x_i) (tilde(x), tilde(y)))_j$,
  a determinantu matice soustavy.
]

#karticka(id: "extremy-na-mnozine", druh: "definice")[
  Definice (lokálního, ostrého lokálního) maxima a minima funkce na množině
][
  Nechť $(P, rho)$ je metrický prostor, $M subset P$, $a in M$ a $f$ je funkce
  z $P$ do $RR$ s $M subset D(f)$. Funkce $f$ nabývá v $a$
  - maxima (minima) na $M$, jestliže $forall x in M: f(x) <= f(a)$
    ($f(x) >= f(a)$),
  - lokálního maxima (minima) na $M$, jestliže existuje $delta > 0$, že
    $forall x in B(a, delta) inter M: f(x) <= f(a)$ ($f(x) >= f(a)$),
  - ostrého lokálního maxima (minima) na $M$, jestliže existuje $delta > 0$, že
    $forall x in (B(a, delta) inter M) without {a}: f(x) < f(a)$
    ($f(x) > f(a)$).
]

#karticka(id: "nutna-podminka-lokalniho-extremu", druh: "veta")[
  Nutná podmínka existence lokálního extrému (Věta 12.10)
][
  Nechť $n in NN$, $G subset RR^n$ je otevřená, $a in G$ a $i in {1, ..., n}$.
  Má-li funkce $f: G -> RR$ v bodě $a$ lokální extrém, potom buď $pd(f, x_i) (a)$
  neexistuje, nebo $pd(f, x_i) (a) = 0$.
]

#karticka(id: "elipticita-pozitivne-definitni-formy", druh: "veta")[
  Elipticita pozitivně definitní kvadratické formy (Věta 12.11)
][
  Nechť $n in NN$ a $Q: RR^n -> RR$ je pozitivně definitní kvadratická forma.
  Potom existuje $epsilon > 0$ takové, že
  $ forall h in RR^n: Q(h) >= epsilon norm(h)^2. $
]

#karticka(id: "podminky-druheho-radu-lokalni-extrem", druh: "veta")[
  Podmínky druhého řádu pro existenci lokálního extrému (Věta 12.12)
][
  Nechť $n in NN$, $G subset RR^n$ je otevřená, $f in C^2 (G)$, $a in G$ a
  $f'(a) = 0$. Potom:
  + je-li forma $h |-> f''(a)(h, h)$ pozitivně definitní, má $f$ v $a$ ostré
    lokální minimum;
  + je-li negativně definitní, má $f$ v $a$ ostré lokální maximum;
  + je-li indefinitní, nemá $f$ v $a$ lokální extrém.

  Je-li forma pouze semidefinitní, nelze rozhodnout (příklady
  $f(x, y) = plus.minus x^4 plus.minus y^4$).
]

#karticka(id: "lagrangeova-veta-o-multiplikatorech", druh: "veta")[
  Lagrangeova věta o multiplikátorech (Věta 12.13)
][
  Nechť $m, n in NN$, $m < n$, $G subset RR^n$ je otevřená,
  $f, g_1, ..., g_m in C^1 (G)$,
  $ M = {z in G; g_1 (z) = 0, ..., g_m (z) = 0} $
  a $tilde(z)$ je bodem lokálního extrému $f$ vzhledem k $M$. Potom platí
  alespoň jedna z podmínek:
  + vektory $nabla g_1 (tilde(z)), ..., nabla g_m (tilde(z))$ jsou lineárně
    závislé;
  + existují $lambda_1, ..., lambda_m in RR$ splňující
    $ nabla f(tilde(z)) + lambda_1 nabla g_1 (tilde(z)) + dots.c
      + lambda_m nabla g_m (tilde(z)) = o. $
]

#karticka(id: "difeomorfismus", druh: "definice")[
  Definice difeomorfismu
][
  Nechť $n in NN$, $G subset RR^n$ a $f$ je zobrazení z $RR^n$ do $RR^n$.
  Zobrazení $f$ je difeomorfismus na $G$, jestliže je prosté na $G$, $f(G)$ je
  otevřená množina v $RR^n$, $f in C^1 (G)$ a $f^(-1) in C^1 (f(G))$.
]

#karticka(id: "veta-o-lokalnim-difeomorfismu", druh: "veta")[
  Věta o lokálním difeomorfismu (Věta 12.14)
][
  Nechť $n in NN$, $a in RR^n$ a $f$ je zobrazení z $RR^n$ do $RR^n$, které je
  třídy $C^1$ na jistém okolí bodu $a$. Jestliže $J_f (a) != 0$, pak existuje
  okolí $U subset RR^n$ bodu $a$ takové, že $f|_U$ je difeomorfismus na $U$.
]

#karticka(id: "regularni-zobrazeni", druh: "definice")[
  Definice regulárního zobrazení
][
  Nechť $n in NN$ a $G subset RR^n$ je otevřená. Zobrazení $f: G -> RR^n$ je
  regulární, jestliže $f in C^1 (G)$ a pro každé $a in G$ platí $J_f (a) != 0$.
]

#karticka(id: "difeomorfismus-a-regularni-zobrazeni", druh: "veta")[
  Vztah difeomorfismu a regulárního zobrazení (Věta 12.15)
][
  Nechť $n in NN$, $G subset RR^n$ je otevřená a $f: G -> RR^n$. Pak $f$ je
  difeomorfismus na $G$ právě tehdy, když je regulární a prosté.
]

// ===== 13. Metrické prostory III =====

#karticka(id: "cauchyovska-posloupnost", druh: "definice")[
  Definice cauchyovské posloupnosti v metrickém prostoru
][
  Nechť $(P, rho)$ je metrický prostor a $\{x_n\}$ je posloupnost prvků $P$.
  Posloupnost $\{x_n\}$ splňuje Bolzanovu–Cauchyovu podmínku (je
  cauchyovská), jestliže
  $ forall epsilon > 0 space exists n_0 space forall m, n >= n_0:
    rho(x_m, x_n) < epsilon. $
]

#karticka(id: "konvergentni-posloupnost-je-cauchyovska", druh: "veta")[
  Konvergence a Bolzanova–Cauchyova podmínka (Věta 13.1)
][
  Nechť $(P, rho)$ je metrický prostor a $\{x_n\}$ je konvergentní posloupnost
  prvků $P$. Potom je $\{x_n\}$ cauchyovská.
]

#karticka(id: "cauchyovska-posloupnost-v-diskretnim-prostoru", druh: "veta")[
  Bolzanova–Cauchyova podmínka pro diskrétní prostory (Věta 13.2)
][
  Nechť $P$ je množina a $\{x_n\}$ je posloupnost prvků $P$. Potom je
  $\{x_n\}$ cauchyovská v $(P, rho_"diskr")$ právě tehdy, když existují
  $x in P$ a $n_0 in NN$ taková, že $x_n = x$ pro každé $n >= n_0$.
]

#karticka(id: "uplny-prostor", druh: "definice")[
  Definice úplného metrického prostoru
][
  Metrický prostor $(P, rho)$ je úplný, jestliže každá cauchyovská posloupnost
  prvků $P$ je konvergentní (v $P$).
]

#karticka(id: "priklady-uplnych-prostoru", druh: "tvrzeni")[
  Příklady úplných a neúplných metrických prostorů
][
  - $RR$ a $RR^n$ jsou úplné.
  - Diskrétní metrický prostor $(P, rho_"diskr")$ je úplný.
  - $(0, 1)$ není úplný (posloupnost $\{1 / (n + 1)\}$ je cauchyovská, ale
    v $(0, 1)$ nekonverguje).
]

#karticka(id: "uplnost-c-se-supremovou-metrikou", druh: "veta")[
  Prostor spojitých funkcí se supremovou metrikou a úplnost (Věta 13.3)
][
  Nechť $a, b in RR$, $a < b$. Potom je metrický prostor
  $(C([a, b]), rho_sup)$ úplný.
]

#karticka(id: "neuplnost-c-s-integralni-metrikou", druh: "veta")[
  Prostor spojitých funkcí s integrální metrikou a úplnost (Věta 13.4)
][
  Nechť $a, b in RR$, $a < b$. Potom metrický prostor $(C([a, b]), rho_"int")$
  není úplný.

  (Pro $[a, b] = [-1, 1]$ je protipříkladem posloupnost
  $f_n (x) = sign(x) root(n, abs(x))$.)
]

#karticka(id: "omezene-linearni-zobrazeni", druh: "definice")[
  Definice omezeného lineárního zobrazení a jeho normy
][
  Nechť $X, Y$ jsou normované lineární prostory a $L: X -> Y$ je lineární.
  Zobrazení $L$ je omezené, jestliže existuje $C > 0$ takové, že
  $norm(L(x))_Y <= C norm(x)_X$ pro každé $x in X$. Prostor všech omezených
  lineárních zobrazení z $X$ do $Y$ značíme $cal(L)(X, Y)$ a normou
  $L in cal(L)(X, Y)$ nazýváme
  $ norm(L)_(cal(L)(X, Y)) = sup{norm(L(x))_Y; x in X, norm(x)_X <= 1}. $
  Platí $norm(L(x))_Y <= norm(L)_(cal(L)(X, Y)) norm(x)_X$.
]

#karticka(id: "prostor-omezenych-linearnich-zobrazeni", druh: "tvrzeni")[
  Prostor omezených lineárních zobrazení a duální prostor
][
  Nechť $X, Y$ jsou normované lineární prostory. Potom
  $(cal(L)(X, Y), norm(dot)_(cal(L)(X, Y)))$ je normovaný lineární prostor,
  který je úplný, je-li $Y$ úplný. Pro $Y = RR$ se $cal(L)(X, RR)$ nazývá
  duálním prostorem k $X$ a značí se $X^*$.
]

#karticka(id: "charakterizace-omezeneho-linearniho-zobrazeni", druh: "veta")[
  Charakterizace omezeného lineárního zobrazení (Věta 13.5)
][
  Nechť $X, Y$ jsou normované lineární prostory a $L: X -> Y$ je lineární.
  Potom jsou následující výroky ekvivalentní:
  + $L$ je omezené,
  + $L$ je lipschitzovské,
  + $L$ je stejnoměrně spojité,
  + $L$ je spojité,
  + $L$ je spojité v bodě $o$.
]

#karticka(id: "normy-na-prostoru-konecne-dimenze", druh: "veta")[
  Normy na prostoru konečné dimenze (Věta 13.6)
][
  Nechť $n in NN$, $X$ je vektorový prostor dimenze $n$ s bází
  ${x_1, ..., x_n}$ a $norm(dot)$ je norma na $X$. Potom existují $c, C > 0$
  taková, že pro každé $x in X$ platí
  $ c norm(x)_2 <= norm(x) <= C norm(x)_2, $
  kde $norm(x)_2 = sqrt(sum_(i=1)^n lambda_i^2)$ pro $x = sum_(i=1)^n lambda_i x_i$.
  Speciálně jsou na prostoru konečné dimenze každé dvě normy ekvivalentní.
]

#karticka(id: "banachuv-prostor", druh: "definice")[
  Definice Banachova prostoru
][
  Banachovým prostorem nazýváme úplný normovaný lineární prostor.
]

#karticka(id: "uplnost-prostoru-konecne-dimenze", druh: "veta")[
  Úplnost prostoru konečné dimenze (Věta 13.7)
][
  Každý normovaný lineární prostor konečné algebraické dimenze je Banachův.
]

#karticka(id: "vnitrek-podprostoru", druh: "veta")[
  Vnitřek podprostoru (Věta 13.8)
][
  Nechť $X$ je normovaný lineární prostor a $Y$ je jeho lineární podprostor.
  Potom $Int Y != emptyset$ právě tehdy, když $X = Y$.
]

#karticka(id: "uplnost-lebesgueovych-prostoru", druh: "veta")[
  Úplnost Lebesgueových prostorů (Věta 13.9)
][
  Nechť $p in [1, oo]$ a $(R, mu)$ je prostor s mírou. Potom je
  $L^p (R, mu)$ Banachův prostor.
]

#karticka(id: "rieszova-fischerova-vlastnost", druh: "definice")[
  Definice Rieszovy–Fischerovy vlastnosti
][
  Normovaný lineární prostor $X$ má Rieszovu–Fischerovu vlastnost, jestliže
  pro každou posloupnost $\{x_n\}$ prvků $X$ splňující
  $sum_(n=1)^oo norm(x_n)_X < oo$ existuje $x in X$ takové, že
  $sum_(n=1)^oo x_n = x$, tj.
  $ lim_(n -> oo) norm(sum_(j=1)^n x_j - x)_X = 0. $
]

#karticka(id: "rieszova-fischerova-veta", druh: "veta")[
  Rieszova–Fischerova věta (Věta 13.10)
][
  Normovaný lineární prostor $X$ je Banachův právě tehdy, když má
  Rieszovu–Fischerovu vlastnost.
]

#karticka(id: "priklady-banachovych-prostoru", druh: "tvrzeni")[
  Příklady Banachových prostorů
][
  - $(C([a, b]), norm(dot)_sup)$ je Banachův prostor.
  - $(C([a, b]), norm(dot)_"int")$ není Banachův prostor.
  - $ell^oo$ je Banachův prostor.
  - $c$ a $c_0$ jsou Banachovy prostory (jsou to uzavřené podprostory
    $ell^oo$).
]

#karticka(id: "kompaktnost-a-uplnost", druh: "veta")[
  Kompaktnost a úplnost (Věta 13.11)
][
  Nechť $(P, rho)$ je kompaktní metrický prostor. Potom je $P$ úplný.

  (Opačná implikace neplatí: $RR$, $RR^n$, $(C([a, b]), rho_sup)$ či nekonečný
  diskrétní prostor jsou úplné, ale nejsou kompaktní.)
]

#karticka(id: "cauchyovska-s-konvergentni-podposloupnosti", druh: "tvrzeni")[
  Cauchyovská posloupnost s konvergentní podposloupností
][
  V libovolném metrickém prostoru je každá cauchyovská posloupnost, která má
  konvergentní podposloupnost, sama konvergentní (ke stejné limitě).
]

#karticka(id: "uplnost-a-uzavrenost", druh: "veta")[
  Úplnost a uzavřenost (Věta 13.12)
][
  Nechť $(P, rho)$ je úplný metrický prostor a $M subset P$. Potom je
  $(M, rho)$ úplný právě tehdy, když $M$ je uzavřená.
]

#karticka(id: "cantorova-veta", druh: "veta")[
  Cantorova věta (Věta 13.13)
][
  Metrický prostor $(P, rho)$ je úplný právě tehdy, když pro každou
  posloupnost $\{F_n\}$ neprázdných uzavřených podmnožin $P$ splňující
  $F_(n+1) subset F_n$ pro každé $n in NN$ a $lim_(n -> oo) diam F_n = 0$ je
  $inter.big_(n=1)^oo F_n$ jednobodová množina.

  (Bez podmínky $diam F_n -> 0$ tvrzení neplatí: $F_n = [n, oo)$ v $RR$.)
]

#karticka(id: "kompaktnost-totalni-omezenost-uplnost", druh: "veta")[
  Kompaktnost, totální omezenost a úplnost (Věta 13.14)
][
  Metrický prostor je kompaktní právě tehdy, když je úplný a totálně omezený.
]

#karticka(id: "kontrakce", druh: "definice")[
  Definice kontrakce a neexpanzivního zobrazení
][
  Nechť $(P, rho)$ je metrický prostor a $f: P -> P$.
  - $f$ je kontrakce, jestliže existuje $gamma in [0, 1)$ takové, že
    $rho(f(x), f(y)) <= gamma rho(x, y)$ pro každé $x, y in P$.
  - $f$ je neexpanzivní, jestliže $rho(f(x), f(y)) < rho(x, y)$ pro každé
    $x, y in P$, $x != y$.

  Každá kontrakce je neexpanzivní; $sin$ na $[0, pi / 2]$ je neexpanzivní, ale
  není kontrakce.
]

#karticka(id: "pevny-bod", druh: "definice")[
  Definice pevného bodu
][
  Nechť $P$ je množina, $f: P -> P$ a $x in P$. Bod $x$ je pevný bod $f$,
  jestliže $f(x) = x$.
]

#karticka(id: "banachova-veta-o-pevnem-bodu", druh: "veta")[
  Banachova věta o pevném bodě (Věta 13.15)
][
  Nechť $(P, rho)$ je úplný neprázdný metrický prostor a $f: P -> P$ je
  kontrakce. Potom $f$ má právě jeden pevný bod.

  (Je limitou posloupnosti $x_(n+1) = f(x_n)$ pro libovolné $x_1 in P$.)
]

#karticka(id: "pevny-bod-neexpanzivniho-zobrazeni", druh: "veta")[
  Věta o pevném bodě neexpanzivního zobrazení (Věta 13.16)
][
  Nechť $(P, rho)$ je kompaktní neprázdný metrický prostor a $f: P -> P$ je
  neexpanzivní. Potom $f$ má právě jeden pevný bod.
]

#karticka(id: "pevny-bod-mocniny-kontrakce", druh: "veta")[
  Věta o pevném bodě zobrazení, jehož mocnina je kontrakce (Věta 13.17)
][
  Nechť $(P, rho)$ je úplný neprázdný metrický prostor, $f: P -> P$ a existuje
  $n in NN$ takové, že $f^n = f compose dots.c compose f$ ($n$-krát) je
  kontrakce na $P$. Potom $f$ má právě jeden pevný bod.
]

#karticka(id: "mnoziny-prvni-a-druhe-kategorie", druh: "definice")[
  Definice množin první a druhé kategorie a reziduální množiny
][
  Nechť $(P, rho)$ je metrický prostor a $A subset P$.
  - $A$ je první kategorie, jestliže existuje posloupnost řídkých množin
    $\{A_n\}$ s $A = union.big_(n=1)^oo A_n$.
  - $A$ je druhé kategorie, jestliže není první kategorie.
  - $A$ je reziduální, jestliže $P without A$ je první kategorie.
]

#karticka(id: "priklady-kategorii", druh: "tvrzeni")[
  Příklady a vlastnosti množin první kategorie
][
  - $QQ$ je první kategorie v $RR$.
  - $RR without QQ$ je druhé kategorie a reziduální v $RR$.
  - $(C([a, b]), rho_"int")$ je první kategorie.
  - Systém všech množin první kategorie v metrickém prostoru tvoří
    $sigma$-ideál.
  - Je-li $G subset P$ otevřená a hustá, je $P without G$ uzavřená a řídká.
]

#karticka(id: "charakterizace-prostoru-druhe-kategorie", druh: "veta")[
  Charakterizace prostorů druhé kategorie (Věta 13.18)
][
  Metrický prostor $(P, rho)$ je druhé kategorie právě tehdy, když pro každou
  posloupnost $\{G_n\}$ otevřených hustých množin platí
  $inter.big_(n=1)^oo G_n != emptyset$.
]

#karticka(id: "baireuv-prostor", druh: "definice")[
  Definice Baireova prostoru
][
  Metrický prostor $(P, rho)$ je Baireův, jestliže je každá jeho neprázdná
  otevřená podmnožina druhé kategorie.
]

#karticka(id: "charakterizace-baireovych-prostoru", druh: "veta")[
  Charakterizace Baireových prostorů (Věta 13.19)
][
  Nechť $(P, rho)$ je metrický prostor. Pak jsou ekvivalentní:
  + $P$ je Baireův,
  + pro každou posloupnost $\{G_n\}$ otevřených hustých množin je
    $inter.big_(n=1)^oo G_n$ hustá,
  + každá reziduální množina je hustá.
]

#karticka(id: "baireova-veta", druh: "veta")[
  Baireova věta (Věta 13.20)
][
  Nechť $(P, rho)$ je úplný metrický prostor. Potom je $P$ Baireův.
]

#karticka(id: "kompaktni-uplny-baireuv", druh: "tvrzeni")[
  Vztah kompaktnosti, úplnosti, Baireovy vlastnosti a druhé kategorie
][
  Pro neprázdný metrický prostor $P$ platí
  $ P "kompaktní" => P "úplný" => P "Baireův" => P "druhé kategorie" $
  a žádnou implikaci nelze obrátit. Například $(0, 1)$ je Baireův, ale není
  úplný; $(0, 1) union (QQ inter (2, 3))$ je druhé kategorie, ale není
  Baireův; $(C([0, 1]), rho_"int")$ není Baireův.
]

#karticka(id: "dimenze-banachova-prostoru", druh: "veta")[
  Dimenze Banachova prostoru (Věta 13.21)
][
  Nechť $X$ je Banachův prostor. Potom je jeho dimenze buď konečná, nebo
  nespočetná.
]

#karticka(id: "metoda-kategorii", druh: "tvrzeni")[
  Metoda kategorií
][
  Chceme najít $x in X$ s vlastností $V(x)$. Stačí na $X$ najít metriku $rho$
  takovou, že $(X, rho)$ je úplný, a dokázat, že množina
  $Z = {y in X; not V(y)}$ je první kategorie. Podle Baireovy věty je pak
  $X != Z$, takže existuje $x$ splňující $V(x)$; množina všech takových $x$ je
  dokonce reziduální v $X$.
]

#karticka(id: "bolzanova-veta-o-nediferencovatelne-funkci", druh: "veta")[
  Bolzanova věta o spojité funkci bez derivace (Věta 13.22)
][
  Existuje spojitá funkce na $[0, 1]$, která nemá v žádném bodě intervalu
  $(0, 1)$ vlastní derivaci.

  (Dokazuje se metodou kategorií v $(C([0, 1]), rho_sup)$; konstruktivně ji
  lze získat jako $f(x) = sum_(n=0)^oo (3 / 4)^n g(4^n x)$, kde $g$ je
  2-periodická a $g(x) = abs(x)$ na $[-1, 1]$.)
]

#karticka(id: "separabilni-prostor", druh: "definice")[
  Definice separabilního metrického prostoru
][
  Metrický prostor $(P, rho)$ je separabilní, jestliže obsahuje spočetnou
  hustou podmnožinu.
]

#karticka(id: "priklady-separabilnich-prostoru", druh: "tvrzeni")[
  Příklady separabilních prostorů
][
  - $RR^n$ je separabilní ($QQ^n$ je hustá), obdobně $CC^n$.
  - $(C([0, 1]), rho_sup)$ je separabilní (po částech afinní funkce s
    racionálními hodnotami v bodech $i / n$).
  - Diskrétní metrický prostor je separabilní právě tehdy, když je spočetný.
]

#karticka(id: "separabilita-c0", druh: "veta")[
  Prostor $c_0$ a separabilita (Věta 13.23)
][
  Banachův prostor $c_0$ je separabilní.
]

#karticka(id: "nutna-podminka-separability", druh: "veta")[
  Nutná podmínka separability (Věta 13.24)
][
  Nechť $(P, rho)$ je metrický prostor, $epsilon > 0$ a $A subset P$ je
  nespočetná množina taková, že $rho(x, y) >= epsilon$ pro každé $x, y in A$,
  $x != y$. Potom $P$ není separabilní.
]

#karticka(id: "neseparabilita-l-nekonecno", druh: "veta")[
  Prostor $ell^oo$ a separabilita (Věta 13.25)
][
  Banachův prostor $ell^oo$ není separabilní.

  (Charakteristické funkce $chi_A$, $A subset NN$, tvoří nespočetnou množinu
  se vzájemnými vzdálenostmi $1$.)
]

#karticka(id: "baze-otevrenych-mnozin", druh: "definice")[
  Definice báze otevřených množin
][
  Nechť $(P, rho)$ je metrický prostor a $cal(B)$ je systém otevřených
  podmnožin $P$. Systém $cal(B)$ je báze otevřených množin prostoru $P$,
  jestliže pro každou otevřenou $G subset P$ existuje $cal(B)^* subset cal(B)$
  s $union.big cal(B)^* = G$.
]

#karticka(id: "charakterizace-separabilnich-prostoru", druh: "veta")[
  Charakterizace separabilních prostorů (Věta 13.26)
][
  Metrický prostor $(P, rho)$ je separabilní právě tehdy, když má spočetnou
  bázi otevřených množin.
]

#karticka(id: "separabilita-podprostoru", druh: "veta")[
  Separabilita podprostoru (Věta 13.27)
][
  Nechť $(P, rho)$ je separabilní metrický prostor a $Q subset P$. Potom je
  metrický prostor $(Q, rho)$ separabilní.
]

#karticka(id: "totalni-omezenost-a-separabilita", druh: "veta")[
  Totální omezenost a separabilita (Věta 13.28)
][
  Nechť $(P, rho)$ je totálně omezený metrický prostor. Potom je $P$
  separabilní.
]

#karticka(id: "kompaktni-prostor-je-separabilni", druh: "dusledek")[
  Separabilita kompaktního prostoru
][
  Nechť $(P, rho)$ je kompaktní metrický prostor. Potom je $P$ separabilní.
]

#karticka(id: "souvisly-prostor", druh: "definice")[
  Definice souvislého metrického prostoru a souvislé množiny
][
  Metrický prostor $(P, rho)$ je souvislý, jestliže není sjednocením dvou
  neprázdných disjunktních otevřených množin. Množina $A subset P$ je souvislá,
  jestliže je metrický prostor $(A, rho)$ souvislý.
]

#karticka(id: "priklady-souvislych-prostoru", druh: "tvrzeni")[
  Příklady souvislých a nesouvislých prostorů
][
  - Jednobodová množina je souvislá.
  - $RR$ je souvislý.
  - $[0, 1] union (2, 3)$ není souvislý.
  - $(P, rho_"diskr")$ je souvislý právě tehdy, když je $P$ jednobodová nebo
    prázdná.
]

#karticka(id: "obojetna-mnozina", druh: "definice")[
  Definice obojetné množiny
][
  Nechť $(P, rho)$ je metrický prostor a $H subset P$. Množina $H$ je obojetná,
  jestliže je zároveň otevřená i uzavřená. (V každém prostoru jsou obojetné
  $emptyset$ a $P$.)
]

#karticka(id: "charakterizace-souvislych-prostoru", druh: "veta")[
  Charakterizace souvislých prostorů (Věta 13.29)
][
  Nechť $(P, rho)$ je metrický prostor. Pak jsou ekvivalentní:
  + $P$ není souvislý,
  + existují neprázdné uzavřené disjunktní $F_1, F_2 subset P$ s
    $P = F_1 union F_2$,
  + existuje neprázdná obojetná množina $H != P$,
  + existuje spojité surjektivní zobrazení
    $f: (P, rho) -> ({0, 1}, rho_"diskr")$.
]

#karticka(id: "vlastnosti-souvislych-prostoru", druh: "veta")[
  Vlastnosti souvislých prostorů (Věta 13.30)
][
  Nechť $(P, rho)$ je metrický prostor.
  + Je-li $(Q, sigma)$ metrický prostor, $f: P -> Q$ spojité a $A subset P$
    souvislá, je $f(A)$ souvislá v $Q$.
  + Je-li $A subset P$ souvislá a $A subset B subset overline(A)$, je $B$
    souvislá; speciálně je $overline(A)$ souvislá.
  + Je-li $I != emptyset$, $A_alpha$ souvislá pro každé $alpha in I$ a
    $inter.big_(alpha in I) A_alpha != emptyset$, je
    $union.big_(alpha in I) A_alpha$ souvislá.
]

#karticka(id: "souvisle-podmnoziny-r", druh: "veta")[
  Souvislé podmnožiny $RR$ (Věta 13.31)
][
  Nechť $A subset RR$. Pak $A$ je souvislá v $RR$ právě tehdy, když $A$ je
  interval.
]

#karticka(id: "komponenta", druh: "definice")[
  Definice komponenty
][
  Nechť $(P, rho)$ je metrický prostor. Množina $M subset P$ je komponenta
  prostoru $P$, jestliže je to maximální (vzhledem k inkluzi) souvislá množina,
  tj. $M$ je souvislá a pro každou souvislou $B subset P$ s $M subset B$ platí
  $M = B$. Komponentou množiny $A subset P$ rozumíme komponentu prostoru
  $(A, rho)$.
]

#karticka(id: "mnozina-komponent", druh: "veta")[
  Množina komponent (Věta 13.32)
][
  Nechť $(P, rho)$ je neprázdný metrický prostor a $cal(S)$ je množina všech
  komponent $P$. Potom $cal(S)$ obsahuje pouze neprázdné uzavřené množiny, je
  disjunktní a $union.big cal(S) = P$.
]

#karticka(id: "krivka", druh: "definice")[
  Definice (parametrické) křivky
][
  Nechť $(P, rho)$ je metrický prostor. Zobrazení $gamma: [a, b] -> P$, kde
  $a, b in RR$, $a < b$, je (parametrická) křivka, jestliže je spojité.
]

#karticka(id: "krivkove-souvisly-prostor", druh: "definice")[
  Definice křivkově souvislého prostoru
][
  Metrický prostor $(P, rho)$ je křivkově souvislý, jestliže pro každé
  $x, y in P$ existuje křivka $gamma: [0, 1] -> P$ s $gamma(0) = x$ a
  $gamma(1) = y$. Množina $A subset P$ je křivkově souvislá, jestliže metrický
  prostor $(A, rho)$ je křivkově souvislý.
]

#karticka(id: "krivkova-souvislost-implikuje-souvislost", druh: "veta")[
  Souvislost a křivková souvislost (Věta 13.33)
][
  Nechť $(P, rho)$ je křivkově souvislý metrický prostor. Potom je $P$
  souvislý.
]

#karticka(id: "krivkova-souvislost-konvexni-mnoziny", druh: "veta")[
  Křivková souvislost konvexní množiny v normovaném lineárním prostoru
  (Věta 13.34)
][
  Nechť $(X, norm(dot))$ je normovaný lineární prostor a $A subset X$ je
  konvexní. Potom je $A$ křivkově souvislá.
]

#karticka(id: "souvislost-otevrene-mnoziny-v-nlp", druh: "veta")[
  Souvislost a křivková souvislost otevřené množiny v normovaném lineárním
  prostoru (Věta 13.35)
][
  Nechť $(X, norm(dot))$ je normovaný lineární prostor a $G subset X$ je
  otevřená. Potom je $G$ souvislá právě tehdy, když je křivkově souvislá.
]

#karticka(id: "souvisla-ne-krivkove-souvisla", druh: "tvrzeni")[
  Příklad souvislé množiny, která není křivkově souvislá
][
  Nechť $f(x) = 0$ pro $x <= 0$ a $f(x) = sin(1 / x)$ pro $x > 0$. Množina
  $ A = {[x, f(x)] in RR^2; x in RR} $
  je souvislá v $RR^2$, ale není křivkově souvislá.
]

#karticka(id: "otevrenost-komponent", druh: "veta")[
  Otevřenost komponent (Věta 13.36)
][
  Nechť $X$ je normovaný lineární prostor a $G subset X$ je otevřená. Potom
  komponenty $G$ jsou otevřené v $X$.
]

#karticka(id: "oddelene-mnoziny", druh: "definice")[
  Definice oddělených množin
][
  Nechť $(P, rho)$ je metrický prostor. Množiny $A, B subset P$ jsou oddělené,
  jestliže existují disjunktní otevřené množiny $G_1, G_2$ splňující
  $A subset G_1$ a $B subset G_2$.
]

#karticka(id: "normalita-metrickych-prostoru", druh: "veta")[
  Normalita metrických prostorů (Věta 13.37)
][
  Nechť $(P, rho)$ je metrický prostor a $A, B subset P$ jsou disjunktní
  uzavřené množiny. Potom $A$ a $B$ jsou oddělené.
]

#karticka(id: "charakterizace-nesouvislych-mnozin", druh: "veta")[
  Charakterizace souvislých množin pomocí oddělených množin (Věta 13.38)
][
  Nechť $(P, rho)$ je metrický prostor a $M subset P$. Potom $M$ je nesouvislá
  právě tehdy, když existují disjunktní neprázdné oddělené množiny
  $A, B subset M$ takové, že $A union B = M$.
]

#karticka(id: "nulova-derivace-na-souvisle-mnozine", druh: "veta")[
  Aplikace souvislosti: funkce s nulovou derivací (Věta 13.39)
][
  Nechť $G subset RR^n$ je neprázdná souvislá otevřená množina a $f: G -> RR$
  splňuje $f'(x) = 0$ pro každé $x in G$. Potom je $f$ na $G$ konstantní.
]
