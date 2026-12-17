#import "karticky.typ": balicek, karticka

#balicek(nazev: [Matematická analýza 4 (MFF)])[
  Definice, věty, lemmata a důsledky podle přednášky L. Picka
  _Matematická analýza 4_, letní semestr 2025–2026, MFF UK.
  Kapitoly 14–17: stejnoměrná konvergence, mocninné řady, absolutně spojité
  funkce a funkce s konečnou variací, Fourierovy řady.
]

// Zkratky platné pro všechny kartičky v souboru
#let arctg = math.op("arctg")
#let loc = $limits(arrow.r.double)^"loc"$
#let AC = math.op("AC")
#let BV = math.op("BV")
#let Lip = math.op("Lip")

// ===== 14. Stejnoměrná konvergence =====

#karticka(id: "bodova-a-stejnomerna-konvergence", druh: "definice")[
  Definice bodové a stejnoměrné konvergence posloupnosti funkcí
][
  Nechť $M$ je množina, $(Q, sigma)$ je metrický prostor a $f, f_n$, $n in NN$,
  jsou zobrazení $M -> Q$.

  Posloupnost ${f_n}$ konverguje bodově k $f$ na $M$ ($f_n -> f$), jestliže
  $ forall x in M space forall epsilon > 0 space exists n_0 in NN space
    forall n >= n_0: sigma(f_n (x), f(x)) < epsilon. $

  Posloupnost ${f_n}$ konverguje stejnoměrně k $f$ na $M$ ($f_n => f$), jestliže
  $ forall epsilon > 0 space exists n_0 in NN space forall x in M space
    forall n >= n_0: sigma(f_n (x), f(x)) < epsilon. $

  Posloupnost konverguje bodově (stejnoměrně) na $M$, jestliže existuje
  $f: M -> Q$ s $f_n -> f$ ($f_n => f$) na $M$.
]

#karticka(id: "negace-stejnomerne-konvergence", druh: "tvrzeni")[
  Negace stejnoměrné konvergence a vztah k bodové konvergenci
][
  Nechť $M$ je množina, $(Q, sigma)$ metrický prostor a $f, f_n: M -> Q$.
  + $f_n arrow.r.double.not f$ na $M$ právě tehdy, když existují $epsilon > 0$,
    rostoucí posloupnost indexů ${n_k}$ a posloupnost ${x_k}$ prvků $M$
    splňující
    $ forall k in NN: sigma(f_(n_k) (x_k), f(x_k)) >= epsilon. $
  + Konverguje-li ${f_n}$ bodově, je limitní funkce určena jednoznačně.
  + Jestliže $f_n => f$ na $M$, potom $f_n -> f$ na $M$.
]

#karticka(id: "charakterizace-stejnomerne-konvergence", druh: "veta")[
  Charakterizace stejnoměrné konvergence pomocí suprema (Věta 14.1)
][
  Nechť $M$ je neprázdná množina, $(Q, sigma)$ je metrický prostor,
  $f_n: M -> Q$, $n in NN$, a $f: M -> Q$. Potom $f_n => f$ na $M$ právě tehdy,
  když
  $ lim_(n -> oo) sup {sigma(f_n (x), f(x)) : x in M} = 0. $

  (Speciálně pro spojité funkce na $[a, b]$ je $f_n => f$ právě tehdy, když
  $f_n -> f$ v metrickém prostoru $(C([a, b]), rho_(sup))$.)
]

#karticka(id: "lokalne-stejnomerna-konvergence", druh: "definice")[
  Definice lokálně stejnoměrné konvergence
][
  Nechť $(P, rho)$ a $(Q, sigma)$ jsou metrické prostory a $f, f_n: P -> Q$,
  $n in NN$. Posloupnost ${f_n}$ konverguje lokálně stejnoměrně k $f$ na $P$
  ($f_n loc f$), jestliže pro každé $x in P$ existuje $r > 0$ takové, že
  $f_n => f$ na $B_rho (x, r)$.

  Posloupnost konverguje lokálně stejnoměrně na $P$, jestliže existuje
  $f: P -> Q$ s $f_n loc f$ na $P$.
]

#karticka(id: "priklad-x-na-n", druh: "tvrzeni")[
  Konvergence posloupnosti $f_n (x) = x^n$ na $[0, 1]$ a nezáměnnost limit
][
  Posloupnost $f_n (x) = x^n$ konverguje bodově na $[0, 1]$ k funkci, která je
  rovna $0$ na $[0, 1)$ a $1$ v bodě $1$, ale nekonverguje na $[0, 1]$
  stejnoměrně (např. $x_n = 2^(-1 slash n)$ dává $|f_n (x_n) - f(x_n)| = 1/2$).
  Na $[0, 1)$ konverguje lokálně stejnoměrně.

  Obecně tedy neplatí
  $lim_(n -> oo) lim_(x -> a) f_n (x) = lim_(x -> a) lim_(n -> oo) f_n (x)$:
  $lim_(n -> oo) lim_(x -> 1-) x^n = 1$, ale
  $lim_(x -> 1-) lim_(n -> oo) x^n = 0$.
]

#karticka(id: "moore-osgood", druh: "veta")[
  Mooreova–Osgoodova věta (Věta 14.2)
][
  Nechť $(P, rho)$ je metrický prostor, $x_0 in P$, $f, f_n$, $n in NN$, jsou
  funkce z $P$ do $RR$ a platí
  + existuje $r > 0$ takové, že $f_n => f$ na $B(x_0, r) without {x_0}$,
  + pro každé $n in NN$ existuje $a_n in RR$ takové, že
    $lim_(x -> x_0) f_n (x) = a_n$.
  Potom existují vlastní limity $lim_(n -> oo) a_n$ a $lim_(x -> x_0) f(x)$ a
  jsou si rovny.
]

#karticka(id: "monotonni-posloupnost-funkci", druh: "definice")[
  Definice monotónní posloupnosti funkcí
][
  Nechť $M$ je množina a $f_n: M -> RR$, $n in NN$. Posloupnost ${f_n}$ je
  neklesající na $M$, jestliže pro každé $n in NN$ platí $f_n <= f_(n+1)$ na $M$
  (tj. $f_n (x) <= f_(n+1) (x)$ pro každé $x in M$). Obdobně definujeme
  posloupnost nerostoucí, klesající, rostoucí, monotónní a ryze monotónní
  na $M$.
]

#karticka(id: "diniova-veta", druh: "veta")[
  Diniova věta (Věta 14.3)
][
  Nechť $(P, rho)$ je kompaktní metrický prostor a ${f_n}$ je monotónní
  posloupnost spojitých zobrazení $P$ do $RR$. Nechť $f: P -> RR$ je spojité a
  $f_n -> f$ na $P$. Potom $f_n => f$ na $P$.
]

#karticka(id: "charakteristicka-funkce", druh: "definice")[
  Definice charakteristické funkce množiny
][
  Nechť $M$ je množina a $A subset M$. Charakteristickou funkcí množiny $A$
  nazýváme funkci $chi_A: M -> RR$,
  $ chi_A (x) = cases(1 & "pro" x in A, 0 & "pro" x in M without A.) $
]

#karticka(id: "predpoklady-diniovy-vety", druh: "tvrzeni")[
  Nutnost předpokladů Diniovy věty
][
  Vynecháme-li kterýkoli předpoklad Diniovy věty, tvrzení neplatí:
  + kompaktnost: $P = [0, 1)$, $f_n (x) = x^n$, $f = 0$;
  + spojitost $f_n$: $P = [0, 1]$, $f_n = chi_((0, 1 slash n))$, $f = 0$;
  + spojitost $f$: $P = [0, 1]$, $f_n (x) = x^n$, $f = chi_({1})$;
  + monotonie: $P = [0, 1]$, $f_n$ je „stříška“ s $f_n (0) = 0$,
    $f_n (1 / (2n)) = 1$ a $f_n = 0$ na $[1 / n, 1]$, lineární mezi těmito
    body, $f = 0$.
  V žádném z případů není konvergence stejnoměrná.
]

#karticka(id: "charakterizace-lokalne-stejnomerne-konvergence", druh: "veta")[
  Charakterizace lokálně stejnoměrné konvergence na intervalu (Věta 14.4)
][
  Nechť $a, b in RR^*$, $a < b$, $f_n: (a, b) -> RR$, $n in NN$. Potom ${f_n}$
  konverguje lokálně stejnoměrně na $(a, b)$ právě tehdy, když pro každá
  $c, d in (a, b)$, $c < d$, konverguje ${f_n}$ stejnoměrně na $[c, d]$.
]

#karticka(id: "stejnomerna-konvergence-a-spojitost", druh: "veta")[
  Stejnoměrná konvergence a spojitost (Věta 14.5)
][
  Nechť $(P, rho)$ a $(Q, sigma)$ jsou metrické prostory, $f_n: P -> Q$ jsou
  spojitá zobrazení, $n in NN$, $f: P -> Q$ a $f_n loc f$ na $P$. Potom $f$ je
  spojité.
]

#karticka(id: "stejnomerne-cauchyovska-posloupnost", druh: "definice")[
  Definice stejnoměrně cauchyovské posloupnosti funkcí
][
  Nechť $M$ je množina, $(Q, sigma)$ je metrický prostor a $f_n: M -> Q$,
  $n in NN$. Posloupnost ${f_n}$ je stejnoměrně cauchyovská na $M$, jestliže
  $ forall epsilon > 0 space exists n_0 in NN space forall m, n >= n_0 space
    forall x in M: sigma(f_n (x), f_m (x)) < epsilon. $
]

#karticka(id: "bolzano-cauchy-stejnomerna-konvergence", druh: "veta")[
  Bolzanova–Cauchyova podmínka pro stejnoměrnou konvergenci (Věta 14.6)
][
  Nechť $M$ je množina, $(Q, sigma)$ je úplný metrický prostor a
  $f_n: M -> Q$, $n in NN$. Potom je posloupnost ${f_n}$ stejnoměrně
  konvergentní na $M$ právě tehdy, když je stejnoměrně cauchyovská na $M$.
]

#karticka(id: "stejnomerna-konvergence-derivaci", druh: "veta")[
  Stejnoměrná konvergence derivací (Věta 14.7)
][
  Nechť $a, b in RR$, $a < b$, a $f_n: (a, b) -> RR$ pro $n in NN$.
  Předpokládejme, že
  + pro každé $n in NN$ má $f_n$ vlastní derivaci na $(a, b)$,
  + existuje $x_0 in (a, b)$ takové, že ${f_n (x_0)}$ konverguje,
  + ${f'_n}$ konverguje stejnoměrně na $(a, b)$.
  Potom existuje $f: (a, b) -> RR$ taková, že $f_n => f$ na $(a, b)$, $f$ má
  vlastní derivaci na $(a, b)$ a platí $f'_n => f'$ na $(a, b)$.
]

#karticka(id: "priklad-derivace-nekonverguji", druh: "tvrzeni")[
  Příklad: stejnoměrná konvergence funkcí nezaručuje konvergenci derivací
][
  Pro $f_n (x) = 1/n arctg(x^n)$, $x in RR$, platí $f_n => 0$ na $RR$, ale
  $ f'_n (x) = x^(n-1) / (1 + x^(2n)) $
  nekonverguje na $RR$ ani bodově (např. v bodě $x = -1$).
]

#karticka(id: "zamena-limity-a-newtonova-integralu", druh: "veta")[
  Záměna limity a Newtonova integrálu (Věta 14.8)
][
  Nechť $a, b in RR$, $a < b$, $f_n: (a, b) -> RR$ pro $n in NN$,
  $f: (a, b) -> RR$, $f_n => f$ na $(a, b)$ a pro každé $n in NN$ platí
  $f_n in cal(N)(a, b)$. Potom $f in cal(N)(a, b)$ a
  $ lim_(n -> oo) integral_a^b f_n (x) dif x = integral_a^b f(x) dif x. $

  (Omezenost intervalu nelze vynechat: pro $f_n = chi_([-n, n]) slash (2n)$ je
  $f_n => 0$ na $RR$, ale $integral_RR f_n = 1$.)
]

#karticka(id: "konvergence-rady-funkci", druh: "definice")[
  Definice bodové, stejnoměrné a lokálně stejnoměrné konvergence řady funkcí
][
  Nechť $M$ je množina, $(Q, norm(dot))$ je normovaný lineární prostor a
  $f_n: M -> Q$, $n in NN$. Řada $sum_(n=1)^oo f_n$ konverguje bodově
  (stejnoměrně, lokálně stejnoměrně) na $M$, jestliže posloupnost částečných
  součtů ${sum_(k=1)^n f_k}_(n=1)^oo$ konverguje bodově (stejnoměrně, lokálně
  stejnoměrně) na $M$. U lokálně stejnoměrné konvergence navíc požadujeme, aby
  $M$ byl metrický prostor.

  Značíme $sum_(n=1)^oo f_n =>$, resp. $sum_(n=1)^oo f_n loc$.
]

#karticka(id: "bolzano-cauchy-pro-rady-funkci", druh: "tvrzeni")[
  Bolzanova–Cauchyova podmínka a nutná podmínka stejnoměrné konvergence řady
  funkcí
][
  Nechť $M$ je množina, $Q$ je Banachův prostor a $f_n: M -> Q$, $n in NN$.
  + Řada $sum_(n=1)^oo f_n$ konverguje stejnoměrně na $M$ právě tehdy, když
    $ forall epsilon > 0 space exists n_0 in NN space forall m >= n >= n_0
      space forall x in M: norm(sum_(j=n)^m f_j (x))_Q < epsilon. $
  + Jestliže $sum_(n=1)^oo f_n =>$ na $M$, potom $f_n => o$ na $M$, kde $o$ je
    identicky nulová funkce.
]

#karticka(id: "weierstrassovo-kriterium", druh: "veta")[
  Weierstrassovo kritérium (Věta 14.9)
][
  Nechť $M$ je neprázdná množina, $Q$ je Banachův prostor a $f_n: M -> Q$,
  $n in NN$. Označme
  $ sigma_n = sup_(x in M) norm(f_n (x))_Q, quad n in NN. $
  Jestliže $sum_(n=1)^oo sigma_n < oo$, potom $sum_(n=1)^oo f_n =>$ na $M$.
]

#karticka(id: "zamena-sumy-a-derivace", druh: "veta")[
  Záměna sumy a derivace (Věta 14.10)
][
  Nechť $a, b in RR$, $a < b$, a $f_n: (a, b) -> RR$ pro $n in NN$.
  Předpokládejme, že
  + pro každé $n in NN$ má $f_n$ vlastní derivaci na $(a, b)$,
  + existuje $x_0 in (a, b)$ takové, že číselná řada $sum_(n=1)^oo f_n (x_0)$
    konverguje,
  + $sum_(n=1)^oo f'_n =>$ na $(a, b)$.
  Potom $sum_(n=1)^oo f_n =>$ na $(a, b)$ a
  $ (sum_(n=1)^oo f_n)' = sum_(n=1)^oo f'_n quad "na" (a, b). $
]

#karticka(id: "zamena-sumy-a-newtonova-integralu", druh: "veta")[
  Záměna sumy a Newtonova integrálu (Věta 14.11)
][
  Nechť $a, b in RR$, $a < b$, $f_n: (a, b) -> RR$ pro $n in NN$,
  $f: (a, b) -> RR$, $sum_(n=1)^oo f_n => f$ na $(a, b)$ a pro každé $n in NN$
  platí $f_n in cal(N)(a, b)$. Potom $f in cal(N)(a, b)$ a
  $ sum_(n=1)^oo integral_a^b f_n = integral_a^b f. $
]

#karticka(id: "abelovo-kriterium", druh: "veta")[
  Abelovo kritérium stejnoměrné konvergence (Věta 14.12)
][
  Nechť $M$ je množina a $f_n, g_n: M -> RR$, $n in NN$. Nechť
  + pro každé $x in M$ je posloupnost ${g_n (x)}$ monotónní,
  + $exists K > 0 space forall n in NN space forall x in M: |g_n (x)| <= K$,
  + $sum_(n=1)^oo f_n =>$ na $M$.
  Potom $sum_(n=1)^oo f_n g_n =>$ na $M$.
]

#karticka(id: "dirichletovo-kriterium", druh: "veta")[
  Dirichletovo kritérium stejnoměrné konvergence (Věta 14.13)
][
  Nechť $M$ je množina a $f_n, g_n: M -> RR$, $n in NN$. Nechť
  + pro každé $x in M$ je posloupnost ${g_n (x)}$ monotónní,
  + $g_n => 0$ na $M$,
  + $exists K > 0 space forall n in NN space forall x in M:
    |sum_(j=1)^n f_j (x)| <= K$.
  Potom $sum_(n=1)^oo f_n g_n =>$ na $M$.
]

#karticka(id: "rady-sin-cos-nx-lomeno-n-na-alfa", druh: "tvrzeni")[
  Stejnoměrná konvergence řad $sum sin(n x) / n^alpha$ a
  $sum cos(n x) / n^alpha$
][
  + Pro $alpha > 1$ jsou obě řady stejnoměrně konvergentní na $RR$
    (Weierstrassovo kritérium, $sigma_n = 1 / n^alpha$).
  + Pro $alpha > 0$ jsou obě řady lokálně stejnoměrně konvergentní na
    $(0, pi)$ (Dirichletovo kritérium; na $[delta, pi - delta]$ je
    $|sum_(k=1)^n sin(k x)| <= 1 / sin(delta / 2)$ díky identitě
    $2 sin(x / 2) sum_(k=1)^n sin(k x) = cos(x / 2) - cos((n + 1/2) x)$).
]

#karticka(id: "pozitivni-linearni-operator", druh: "definice")[
  Definice positivního lineárního operátoru na $C([0, 1])$
][
  Zobrazení $L: C([0, 1]) -> C([0, 1])$ je positivní lineární operátor, jestliže
  je lineární a $L(f) >= 0$ pro každou nezápornou $f in C([0, 1])$.

  (Každý takový operátor zachovává monotonii: je-li $f <= g$ na $[0, 1]$, pak
  $L(f) <= L(g)$ na $[0, 1]$.)
]

#karticka(id: "bohman-korovkin", druh: "veta")[
  Bohmanova–Korovkinova věta (Věta 14.14)
][
  Nechť $a, b in RR$, $a < b$, a ${L_n}$ je posloupnost positivních lineárních
  operátorů z $C([a, b])$ do $C([a, b])$. Potom jsou následující výroky
  ekvivalentní:
  + $L_n f => f$ na $[a, b]$ pro každou $f in C([a, b])$,
  + $L_n g_j => g_j$ na $[a, b]$ pro $j in {0, 1, 2}$, kde $g_j (x) = x^j$,
  + $L_n g_0 => g_0$ na $[a, b]$ a pro $phi_t (x) = (x - t)^2$,
    $t, x in [a, b]$, platí $L_n phi_t (t) => 0$ stejnoměrně vzhledem
    k $t in [a, b]$.
]

#karticka(id: "bernsteinuv-polynom", druh: "definice")[
  Definice Bernsteinova polynomu
][
  Nechť $f in C([0, 1])$ a $n in NN$. Polynom
  $ B_n f(x) = sum_(k=0)^n f(k / n) binom(n, k) x^k (1 - x)^(n-k),
    quad x in RR, $
  nazýváme Bernsteinovým polynomem funkce $f$ stupně $n$. Operátory
  $B_n: f |-> B_n f$ tvoří posloupnost positivních lineárních operátorů na
  $C([0, 1])$.

  (Platí $B_n g_0 = g_0$, $B_n g_1 = g_1$ a
  $B_n g_2 (x) = (n - 1) / n x^2 + x / n$.)
]

#karticka(id: "weierstrassova-veta", druh: "veta")[
  Weierstrassova věta (Věta 14.15)
][
  Nechť $a, b in RR$, $a < b$, $f in C([a, b])$ a $epsilon > 0$. Potom existuje
  polynom $P: RR -> RR$ takový, že
  $ norm(f - P)_((C([a, b]), rho_(sup))) < epsilon. $

  (Na neomezený nebo neuzavřený interval tvrzení rozšířit nelze, např. $e^x$
  na $(0, oo)$ nebo $1 / x$ na $(0, 1)$.)
]

#karticka(id: "separabilita-c-a-b", druh: "dusledek")[
  Separabilita prostoru $C([a, b])$ (důsledek Weierstrassovy věty)
][
  Nechť $a, b in RR$, $a < b$. Potom je normovaný lineární prostor
  $(C([a, b]), rho_(sup))$ separabilní (hustou spočetnou množinou jsou
  polynomy s racionálními koeficienty).

  Separabilní je i $(C([a, b]), rho_("int"))$, neboť
  $norm(f)_("int") <= norm(f)_(sup)$.
]

#karticka(id: "baireovy-tridy", druh: "definice")[
  Definice funkcí $k$-té Baireovy třídy
][
  Nechť $(P, rho)$ je metrický prostor. Funkce $f: P -> RR$ je první Baireovy
  třídy na $P$, jestliže existuje posloupnost spojitých funkcí $f_n: P -> RR$,
  která bodově konverguje k $f$ na $P$.

  Pro $k >= 2$ je $f$ $k$-té Baireovy třídy, jestliže existuje posloupnost
  funkcí $(k - 1)$-ní Baireovy třídy, která k $f$ bodově konverguje na $P$.

  $B_k (P)$ značí množinu funkcí $k$-té Baireovy třídy, $B_0 (P)$ množinu
  spojitých funkcí na $P$.
]

#karticka(id: "vlastnosti-baireovych-trid", druh: "tvrzeni")[
  Vlastnosti a příklady Baireových tříd
][
  + Každá spojitá funkce je první Baireovy třídy. Je-li funkce $k$-té Baireovy
    třídy, je $j$-té Baireovy třídy pro každé $j >= k$.
  + Funkce $chi_({1})$ na $[0, 1]$ je první Baireovy třídy, ale není spojitá.
  + Dirichletova funkce není první Baireovy třídy, je však druhé Baireovy
    třídy.
  + Má-li funkce na otevřeném intervalu $I$ primitivní funkci, je na $I$ první
    Baireovy třídy.
]

// ===== 15. Mocninné řady =====

#karticka(id: "mocninna-rada", druh: "definice")[
  Definice mocninné řady
][
  Nechť $x_0 in RR$ a ${a_n}_(n=0)^oo$ je posloupnost reálných čísel. Mocninnou
  řadou o středu $x_0$ rozumíme řadu
  $ sum_(n=0)^oo a_n (x - x_0)^n, quad x in RR. $
  Každá mocninná řada konverguje pro $x = x_0$.
]

#karticka(id: "polomer-konvergence-veta", druh: "veta")[
  Věta o poloměru konvergence (Věta 15.1)
][
  Nechť $sum_(n=0)^oo a_n (x - x_0)^n$ je mocninná řada. Pak existuje právě
  jeden nezáporný prvek $rho in RR^*$ takový, že
  - pro každé $x in RR$, $|x - x_0| < rho$, je řada absolutně konvergentní,
  - pro každé $x in RR$, $|x - x_0| > rho$, je řada divergentní.
  Platí
  $ rho = 1 / (limsup root(n, |a_n|)), $
  kde $1 / 0 = oo$ a $1 / oo = 0$.
]

#karticka(id: "polomer-konvergence", druh: "definice")[
  Definice poloměru konvergence mocninné řady
][
  Poloměrem konvergence řady $sum_(n=0)^oo a_n (x - x_0)^n$ nazýváme prvek
  $ rho = 1 / (limsup root(n, |a_n|)) in [0, oo] $
  z Věty 15.1.
]

#karticka(id: "moznosti-konvergence-mocninne-rady", druh: "tvrzeni")[
  Možnosti konvergence mocninné řady podle poloměru konvergence
][
  Nechť $rho$ je poloměr konvergence řady $sum_(n=0)^oo a_n (x - x_0)^n$.
  Nastane právě jedna z možností:
  - $rho = 0$ a řada konverguje pouze pro $x = x_0$,
  - $rho = oo$ a řada absolutně konverguje pro každé $x in RR$,
  - $rho in (0, oo)$, řada absolutně konverguje pro $|x - x_0| < rho$,
    diverguje pro $|x - x_0| > rho$ a v bodech $x_0 plus.minus rho$ může i
    nemusí konvergovat.
]

#karticka(id: "derivace-mocninne-rady", druh: "veta")[
  Derivace mocninné řady (Věta 15.2)
][
  Nechť $rho$ je poloměr konvergence řady $sum_(n=0)^oo a_n (x - x_0)^n$.
  Potom poloměr konvergence řady $sum_(n=1)^oo n a_n (x - x_0)^(n-1)$ je také
  $rho$. Označme $f(x) = sum_(n=0)^oo a_n (x - x_0)^n$ pro $|x - x_0| < rho$.
  Potom má $f$ v každém bodě $x$, $|x - x_0| < rho$, vlastní derivaci a
  $ f'(x) = sum_(n=1)^oo n a_n (x - x_0)^(n-1). $
]

#karticka(id: "derivace-mocninne-rady-v-krajnich-bodech", druh: "tvrzeni")[
  Konvergence v krajních bodech při derivování mocninné řady
][
  Derivováním člen po členu se zachovává poloměr konvergence, ale nemusí se
  zachovat konvergence v bodech $x_0 plus.minus rho$. Například řady
  $ sum_(n=2)^oo x^n / (n(n - 1)), quad sum_(n=2)^oo x^(n-1) / (n - 1), quad
    sum_(n=2)^oo x^(n-2) $
  mají poloměr konvergence $1$, ale konvergují po řadě na $[-1, 1]$,
  $[-1, 1)$ a $(-1, 1)$.
]

#karticka(id: "integrace-mocninne-rady", druh: "veta")[
  Integrace mocninné řady (Věta 15.3)
][
  Nechť $sum_(n=0)^oo a_n (x - x_0)^n$ je mocninná řada s poloměrem
  konvergence $rho$. Potom
  $ integral sum_(n=0)^oo a_n (x - x_0)^n dif x
    = sum_(n=0)^oo a_n / (n + 1) (x - x_0)^(n+1) + c
    quad "pro" x in (x_0 - rho, x_0 + rho). $
]

#karticka(id: "mocninna-rada-a-tayloruv-polynom", druh: "veta")[
  Mocninná řada a Taylorův polynom (Věta 15.4)
][
  Nechť $rho$ je poloměr konvergence řady $sum_(n=0)^oo a_n (x - x_0)^n$ a
  $f(x) = sum_(n=0)^oo a_n (x - x_0)^n$ pro $|x - x_0| < rho$. Potom
  + pro každé $k in NN union {0}$ a $|x - x_0| < rho$ existuje vlastní
    $f^((k)) (x)$ a
    $ f^((k)) (x) = sum_(n=k)^oo n(n - 1) dots.c (n - k + 1) a_n
      (x - x_0)^(n-k), $
  + speciálně $f^((k)) (x_0) = k! a_k$, $k in NN union {0}$,
  + pro každé $n in NN$ je $T_n^(f, x_0) (x) = sum_(k=0)^n a_k (x - x_0)^k$.
]

#karticka(id: "jednoznacnost-rozvoje-do-mocninne-rady", druh: "veta")[
  Jednoznačnost rozvoje do mocninné řady (Věta 15.5)
][
  Nechť $sum_(n=0)^oo a_n (x - x_0)^n$ a $sum_(n=0)^oo b_n (x - x_0)^n$ jsou
  mocninné řady. Jestliže existuje $delta > 0$ takové, že pro každé
  $x in (x_0 - delta, x_0 + delta)$ obě řady konvergují ke stejnému součtu,
  potom $a_n = b_n$ pro každé $n in NN union {0}$.
]

#karticka(id: "lokalne-stejnomerna-konvergence-mocninne-rady", druh: "veta")[
  Lokálně stejnoměrná konvergence mocninné řady (Věta 15.6)
][
  Nechť $sum_(n=0)^oo a_n (x - x_0)^n$ je mocninná řada s poloměrem
  konvergence $rho$. Potom tato řada konverguje lokálně stejnoměrně na
  intervalu $(x_0 - rho, x_0 + rho)$.
]

#karticka(id: "abelova-veta", druh: "veta")[
  Abelova věta o mocninných řadách (Věta 15.7)
][
  Nechť $rho in (0, oo)$ je poloměr konvergence řady
  $sum_(n=0)^oo a_n (x - x_0)^n$.
  + Je-li řada $sum_(n=0)^oo a_n rho^n$ konvergentní, potom
    $ lim_(x -> (x_0 + rho)-) sum_(n=0)^oo a_n (x - x_0)^n
      = sum_(n=0)^oo a_n rho^n. $
  + Je-li řada $sum_(n=0)^oo a_n (-rho)^n$ konvergentní, potom
    $ lim_(x -> (x_0 - rho)+) sum_(n=0)^oo a_n (x - x_0)^n
      = sum_(n=0)^oo a_n (-rho)^n. $
]

#karticka(id: "abelova-veta-o-cauchyove-soucinu", druh: "dusledek")[
  Abelova věta o Cauchyově součinu (Věta 6.20, důsledek Abelovy věty)
][
  Nechť řady $sum_(n=1)^oo a_n$, $sum_(n=1)^oo b_n$ a jejich Cauchyův součin
  $sum_(n=1)^oo (sum_(k=1)^n a_(n+1-k) b_k)$ konvergují. Potom
  $ sum_(n=1)^oo (sum_(k=1)^n a_(n+1-k) b_k)
    = (sum_(n=1)^oo a_n) (sum_(n=1)^oo b_n). $
]

#karticka(id: "taylorovy-rady-arctg-log", druh: "dusledek")[
  Taylorovy řady funkcí $arctg$ a $log(1 + x)$ včetně krajních bodů
][
  Z Abelovy věty a Leibnizovy věty plyne
  $ arctg x = sum_(n=0)^oo (-1)^n / (2n + 1) x^(2n+1)
    quad "pro" x in [-1, 1], $
  $ log(1 + x) = sum_(n=0)^oo (-1)^n / (n + 1) x^(n+1)
    quad "pro" x in (-1, 1]. $
]

// ===== 16. Absolutně spojité funkce a funkce s konečnou variací =====

#karticka(id: "derivace-neklesajici-funkce", druh: "veta")[
  Derivace neklesající funkce (Věta 16.1)
][
  Nechť $a, b in RR$, $a < b$, a $f: [a, b] -> RR$ je neklesající. Pak
  + $f$ je měřitelná,
  + $f'(x)$ existuje vlastní pro skoro všechna $x in [a, b]$,
  + $f'$ je měřitelná,
  + $integral_a^b f'(x) dif x <= f(b) - f(a)$ (Lebesgueův integrál).
]

#karticka(id: "variace-funkce", druh: "definice")[
  Definice positivní, negativní a totální variace a prostoru $BV([a, b])$
][
  Nechť $a, b in RR$, $a < b$, a $f: [a, b] -> RR$. Pro dělení
  $D = {x_i}_(i=0)^n$ intervalu $[a, b]$ položme
  $ p_D = sum_(i=1)^n [f(x_i) - f(x_(i-1))]^+, quad
    n_D = sum_(i=1)^n [f(x_i) - f(x_(i-1))]^-, quad
    v_D = sum_(i=1)^n |f(x_i) - f(x_(i-1))|. $
  Positivní, negativní a totální variace $f$ na $[a, b]$ jsou
  $ P(f; a, b) = sup_D p_D, quad N(f; a, b) = sup_D n_D, quad
    V(f; a, b) = sup_D v_D. $
  Je-li $V(f; a, b) < oo$, má $f$ omezenou (konečnou) variaci na $[a, b]$.
  Množinu takových funkcí značíme $BV([a, b])$.
]

#karticka(id: "bv-a-spojitost", druh: "tvrzeni")[
  Vztah tříd $BV([a, b])$ a $C([a, b])$
][
  Mezi $BV([a, b])$ a $C([a, b])$ neplatí inkluze ani v jednom směru:
  - $chi_([0, 1])$ na $[0, 2]$ má konečnou variaci, ale není spojitá,
  - funkce $f(x) = x sin(1 / x)$ pro $x in (0, 1]$, $f(0) = 0$, je spojitá
    na $[0, 1]$, ale nemá konečnou variaci.
]

#karticka(id: "veta-o-variaci-funkce", druh: "veta")[
  Věta o variaci funkce (Věta 16.2)
][
  Nechť $a, b in RR$, $a < b$, a $f in BV([a, b])$. Potom
  + $V(f; a, b) = P(f; a, b) + N(f; a, b)$,
  + $f(b) - f(a) = P(f; a, b) - N(f; a, b)$.
]

#karticka(id: "rozklad-funkce-s-omezenou-variaci", druh: "veta")[
  Jordanův rozklad funkce s omezenou variací (Věta 16.3)
][
  Nechť $a, b in RR$, $a < b$, a $f: [a, b] -> RR$. Pak $f in BV([a, b])$
  právě tehdy, když existují neklesající funkce $g, h: [a, b] -> RR$
  splňující $f = g - h$.

  (Lze vzít $g(x) = P(f; a, x)$ a $h(x) = N(f; a, x) - f(a)$.)
]

#karticka(id: "derivace-funkce-s-omezenou-variaci", druh: "veta")[
  Derivace funkce s omezenou variací (Věta 16.4)
][
  Nechť $a, b in RR$, $a < b$, a $f in BV([a, b])$. Potom ve skoro všech
  bodech $x in [a, b]$ existuje vlastní $f'(x)$ a platí $f' in L^1 (a, b)$.
]

#karticka(id: "vlastnosti-variace", druh: "tvrzeni")[
  Základní vlastnosti variace
][
  Nechť $a, b in RR$, $a < b$, a $f: [a, b] -> RR$.
  + Je-li $f$ monotónní, pak $f in BV([a, b])$ a $V(f; a, b) = |f(b) - f(a)|$.
  + Jsou-li $D subset D'$ dělení $[a, b]$, pak $v_D <= v_(D')$.
  + Pro každé $c in (a, b)$ platí $V(f; a, b) = V(f; a, c) + V(f; c, b)$.
  + Je-li $f$ spojitá na $[a, b]$ a má na $(a, b)$ vlastní omezenou derivaci,
    pak $f in BV([a, b])$.
  + Je-li $f in BV([a, b])$, pak $|f| in BV([a, b])$.
  + Je-li $f in BV([a, b])$, pak je $f$ omezená na $[a, b]$.
]

#karticka(id: "dokonala-mnozina", druh: "definice")[
  Definice dokonalé množiny
][
  Nechť $(P, rho)$ je metrický prostor a $A subset P$. Množina $A$ je dokonalá,
  jestliže $A subset A'$ (každý bod $A$ je jejím hromadným bodem).
]

#karticka(id: "cantorovo-diskontinuum", druh: "definice")[
  Definice Cantorova diskontinua
][
  Cantorovo diskontinuum je množina
  $ C = inter.big_(n=1)^oo F_n, $
  kde $F_1 = [0, 1]$, $F_2 = [0, 1/3] union [2/3, 1]$,
  $F_3 = [0, 1/9] union [2/9, 1/3] union [2/3, 7/9] union [8/9, 1]$, …
  ($F_(n+1)$ vznikne z $F_n$ odstraněním otevřené prostřední třetiny každého
  z $2^(n-1)$ intervalů).
]

#karticka(id: "vlastnosti-cantorova-diskontinua", druh: "tvrzeni")[
  Vlastnosti Cantorova diskontinua
][
  + $C$ obsahuje právě ty body $x in [0, 1]$, jejichž některý ternární zápis
    neobsahuje číslici $1$.
  + $C$ je nespočetná, uzavřená (kompaktní), dokonalá, řídká a má míru $0$.
  + $C$ obsahuje krajní body vybraných intervalů (např. $1/3$, $2/3$), ale i
    jiné body, např. $1/4 = (0.020202...)_3$.
]

#karticka(id: "cantorova-funkce", druh: "definice")[
  Definice Cantorovy funkce
][
  Cantorova funkce $phi: [0, 1] -> [0, 1]$ je definována předpisem
  $ phi(x) = cases(
      sum_(n=1)^oo a_n / 2 dot 1 / 2^n
        & "jestliže" x in C "a" x = sum_(n=1)^oo a_n / 3^n
          ", " a_n in {0, 2},
      sup_(y in C, y < x) phi(y) & "jestliže" x in.not C.
    ) $
  (Ternární zápis bodu z $C$ s číslicemi $0, 2$ převedeme nahrazením číslic
  $2$ číslicemi $1$ na binární zápis $phi(x)$.)
]

#karticka(id: "vlastnosti-cantorovy-funkce", druh: "tvrzeni")[
  Vlastnosti Cantorovy funkce
][
  Cantorova funkce $phi$ je neklesající a (stejnoměrně) spojitá na $[0, 1]$,
  $phi(0) = 0$, $phi(1) = 1$ a pro skoro všechna $x in [0, 1]$ platí
  $phi'(x) = 0$. Tedy $phi in BV([0, 1]) inter C([0, 1])$, ale
  $phi in.not AC([0, 1])$.
]

#karticka(id: "absolutne-spojita-funkce", druh: "definice")[
  Definice absolutně spojité funkce
][
  Nechť $a, b in RR$, $a < b$, a $f: [a, b] -> RR$. Funkce $f$ je absolutně
  spojitá na $[a, b]$, jestliže pro každé $epsilon > 0$ existuje $delta > 0$
  takové, že pro každý soubor ${(x_i, y_i)}_(i=1)^n$ disjunktních intervalů
  v $[a, b]$ splňující
  $ sum_(i=1)^n (y_i - x_i) < delta quad "platí" quad
    sum_(i=1)^n |f(y_i) - f(x_i)| < epsilon. $
  Množinu absolutně spojitých funkcí na $[a, b]$ značíme $AC([a, b])$.
]

#karticka(id: "inkluze-lip-ac-bv", druh: "tvrzeni")[
  Vztah lipschitzovských, absolutně spojitých a spojitých funkcí s konečnou
  variací
][
  Nechť $a, b in RR$, $a < b$. Potom
  $ Lip([a, b]) subset.neq AC([a, b]) subset.neq BV([a, b]) inter C([a, b]). $
  Příklady ostrosti: $sqrt(x) in AC([0, 1]) without Lip([0, 1])$ a Cantorova
  funkce patří do $(BV([0, 1]) inter C([0, 1])) without AC([0, 1])$.
]

#karticka(id: "absolutni-spojitost-primitivni-funkce", druh: "veta")[
  Absolutní spojitost primitivní funkce (Věta 16.5)
][
  Nechť $a, b in RR$, $a < b$, a $f in L^1 (a, b)$. Položme
  $ F(x) = integral_a^x f(t) dif t, quad x in [a, b]. $
  Potom
  + $F in AC([a, b])$,
  + je-li $c in [a, b)$ a $f$ je v $c$ spojitá zprava, pak existuje vlastní
    $F'_+ (c) = f(c)$ (obdobně pro derivaci zleva a oboustrannou derivaci).
]

#karticka(id: "absolutni-spojitost-a-nulova-derivace", druh: "veta")[
  Absolutní spojitost a nulová derivace (Věta 16.6)
][
  Nechť $a, b in RR$, $a < b$, $f in AC([a, b])$ a $f' = 0$ skoro všude na
  $[a, b]$. Potom je $f$ konstantní na $[a, b]$.

  (Bez absolutní spojitosti tvrzení neplatí, viz Cantorova funkce.)
]

#karticka(id: "nulove-integraly-implikuji-nulovou-funkci", druh: "lemma")[
  Lemma o funkci s nulovými integrály $integral_a^c f$
][
  Nechť $a, b in RR$, $a < b$, $f in L^1 (a, b)$ a pro každé $c in [a, b]$
  platí $integral_a^c f(t) dif t = 0$. Potom $f = 0$ skoro všude na $[a, b]$.
]

#karticka(id: "derivace-integralu-omezene-funkce", druh: "lemma")[
  Lemma o derivaci integrálu omezené funkce
][
  Nechť $a, b in RR$, $a < b$, a $f$ je omezená měřitelná funkce na $[a, b]$.
  Položme $F(x) = integral_a^x f(t) dif t$ pro $x in [a, b]$. Potom
  $F'(x) = f(x)$ pro skoro všechna $x in [a, b]$.
]

#karticka(id: "derivace-integralu", druh: "veta")[
  Věta o derivaci integrálu (Věta 16.7)
][
  Nechť $a, b in RR$, $a < b$, $f in L^1 (a, b)$ a
  $F(x) = integral_a^x f(t) dif t$ pro $x in [a, b]$. Potom $F' = f$ skoro
  všude na $[a, b]$.
]

#karticka(id: "charakterizace-absolutni-spojitosti", druh: "veta")[
  Charakterizace absolutní spojitosti (Věta 16.8)
][
  Nechť $a, b in RR$, $a < b$, a $F: [a, b] -> RR$. Pak jsou následující
  podmínky ekvivalentní:
  + $F$ je absolutně spojitá,
  + pro skoro všechna $x in [a, b]$ existuje vlastní $F'(x)$,
    $F' in L^1 (a, b)$ a pro všechna $x in [a, b]$ platí
    $F(x) = integral_a^x F'(t) dif t + F(a)$,
  + existuje $f in L^1 (a, b)$ splňující
    $F(x) = integral_a^x f(t) dif t + F(a)$ pro všechna $x in [a, b]$.
]

#karticka(id: "algebra-a-svaz-funkci", druh: "definice")[
  Definice algebry a svazu funkcí
][
  Nechť $M$ je neprázdná podmnožina $RR$ a $X$ je třída reálných funkcí
  definovaných na $M$. Třída $X$ je algebra, jestliže pro každé $f, g in X$
  platí $f g in X$. Třída $X$ je svaz, jestliže pro každé $f, g in X$ platí
  $max{f, g} in X$.
]

#karticka(id: "ac-a-bv-algebry-a-svazy", druh: "tvrzeni")[
  $AC([a, b])$ a $BV([a, b])$ jako algebry a svazy
][
  Nechť $a, b in RR$, $a < b$. Potom $AC([a, b])$ i $BV([a, b])$ jsou algebry
  i svazy.

  (Algebra: funkce jsou omezené, takže
  $|f g (x_i) - f g (x_(i-1))| <= K |g(x_i) - g(x_(i-1))| + K |f(x_i) - f(x_(i-1))|$.
  Svaz: jde o lineární množiny uzavřené na $|dot|$ a
  $max{a, b} = (a + b + |a - b|) / 2$.)
]

#karticka(id: "per-partes-pro-absolutne-spojite-funkce", druh: "veta")[
  Integrace per partes pro absolutně spojité funkce (Věta 16.9)
][
  Nechť $a, b in RR$, $a < b$, a $f, g in AC([a, b])$. Pak platí
  $ integral_a^b f(x) g'(x) dif x
    = [f(x) g(x)]_a^b - integral_a^b f'(x) g(x) dif x. $
]

// ===== 17. Fourierovy řady =====

#karticka(id: "trigonometricka-rada-a-polynom", druh: "definice")[
  Definice trigonometrické řady, trigonometrického polynomu a jeho stupně
][
  Trigonometrickou řadou rozumíme řadu funkcí
  $ sum_(k=-oo)^oo c_k e^(i k t), quad t in RR, $
  kde $c_k in CC$ pro $k in ZZ$. Řada konverguje, jestliže konverguje
  posloupnost $(sum_(k=-n)^n c_k e^(i k t))_(n=0)^oo$.

  Trigonometrickým polynomem rozumíme funkci
  $t |-> sum_(k=-n)^n c_k e^(i k t)$, kde $n in NN union {0}$ a $c_k in CC$.
  Jeho stupněm je největší $k in {0, ..., n}$ s $|c_k| + |c_(-k)| != 0$,
  případně $-1$, jsou-li všechna $c_k = 0$.
]

#karticka(id: "integral-e-na-ikt", druh: "tvrzeni")[
  Integrál $integral_0^(2pi) e^(i k t) dif t$
][
  Pro $k in ZZ$ platí
  $ integral_0^(2pi) e^(i k t) dif t = cases(0 & "pro" k != 0, 2pi & "pro" k = 0.) $
]

#karticka(id: "fourierovy-koeficienty-veta", druh: "veta")[
  Koeficienty stejnoměrně konvergentní trigonometrické řady (Věta 17.1)
][
  Nechť $f: RR -> CC$, $c_k in CC$ pro $k in ZZ$ a
  $sum_(k=-n)^n c_k e^(i k t) => f$ na $RR$. Potom pro každé $k in ZZ$ platí
  $ c_k = 1 / (2pi) integral_0^(2pi) f(t) e^(-i k t) dif t. $
]

#karticka(id: "fourierova-rada", druh: "definice")[
  Definice prostoru $P_(2pi)$, Fourierových koeficientů a Fourierovy řady
][
  $P_(2pi)$ značí množinu všech $2pi$-periodických funkcí s hodnotami v $CC$
  integrovatelných na $[0, 2pi]$. Pro $f in P_(2pi)$ jsou
  $ hat(f)(k) = 1 / (2pi) integral_0^(2pi) f(t) e^(-i k t) dif t,
    quad k in ZZ, $
  komplexní Fourierovy koeficienty $f$. Řada
  $s^f (t) = sum_(k=-oo)^oo hat(f)(k) e^(i k t)$ je komplexní tvar Fourierovy
  řady funkce $f$ a $s_n^f (t) = sum_(k=-n)^n hat(f)(k) e^(i k t)$ je její
  $n$-tý částečný součet. Je-li $lim_(n -> oo) s_n^f (t) = s$, je součet
  Fourierovy řady v bodě $t$ roven $s$.

  Zápis $f tilde s^f$ říká jen to, že $s^f$ je Fourierova řada $f$, nic
  o konvergenci.
]

#karticka(id: "realny-tvar-fourierovy-rady", druh: "tvrzeni")[
  Reálný tvar Fourierovy řady
][
  Pro $f in P_(2pi)$ položme
  $ a_k = 1 / pi integral_0^(2pi) f(t) cos(k t) dif t, quad
    b_k = 1 / pi integral_0^(2pi) f(t) sin(k t) dif t. $
  Pak $hat(f)(k) = (a_k - i b_k) / 2$, $hat(f)(-k) = (a_k + i b_k) / 2$ pro
  $k in NN$, $hat(f)(0) = a_0 / 2$ a
  $ s_n^f (t) = a_0 / 2 + sum_(k=1)^n (a_k cos(k t) + b_k sin(k t)). $
  Je-li $f$ reálná, jsou $a_k, b_k$ i částečné součty reálné. Integrovat lze
  přes libovolný interval délky $2pi$ (nejčastěji $[0, 2pi]$ nebo
  $[-pi, pi]$).
]

#karticka(id: "fourierova-rada-sude-a-liche-funkce", druh: "tvrzeni")[
  Fourierova řada sudé a liché funkce, cosinová a sinová řada
][
  Je-li $f in P_(2pi)$ sudá, je $b_k = 0$ a
  $a_k = 2 / pi integral_0^pi f(t) cos(k t) dif t$; dostáváme cosinovou řadu
  $a_0 / 2 + sum_(k=1)^oo a_k cos(k t)$.

  Je-li $f$ lichá, je $a_k = 0$ a
  $b_k = 2 / pi integral_0^pi f(t) sin(k t) dif t$; dostáváme sinovou řadu
  $sum_(k=1)^oo b_k sin(k t)$.
]

#karticka(id: "fourierova-rada-s-periodou-l", druh: "tvrzeni")[
  Fourierova řada funkce s periodou $ell > 0$
][
  Pro funkci s periodou $ell > 0$ má Fourierova řada tvar
  $ sum_(k=-oo)^oo hat(f)(k) e^(2pi i k t slash ell)
    = a_0 / 2 + sum_(k=1)^oo (a_k cos((2pi k t) / ell)
      + b_k sin((2pi k t) / ell)), quad t in RR, $
  kde
  $ hat(f)(k) = 1 / ell integral_0^ell f(t) e^(-2pi i k t slash ell) dif t,
    quad a_k = 2 / ell integral_0^ell f(t) cos((2pi k t) / ell) dif t,
    quad b_k = 2 / ell integral_0^ell f(t) sin((2pi k t) / ell) dif t. $
]

#karticka(id: "integral-periodicke-funkce", druh: "lemma")[
  Lemma o integrálu periodické funkce přes posunutou periodu
][
  Nechť $f in P_(2pi)$ a $a in RR$. Pak
  $ integral_0^(2pi) f(t) dif t = integral_a^(a + 2pi) f(t) dif t. $
]

#karticka(id: "konvoluce", druh: "definice")[
  Definice konvoluce funkcí z $P_(2pi)$
][
  Nechť $f, g in P_(2pi)$. Konvoluce funkcí $f$ a $g$ je
  $ (f * g)(t) = 1 / (2pi) integral_0^(2pi) f(t - s) g(s) dif s,
    quad t in RR. $
  Je to dobře definovaná, skoro všude konečná měřitelná funkce a konvoluce je
  komutativní: $f * g = g * f$.
]

#karticka(id: "cesarovska-scitatelnost", druh: "definice")[
  Definice cesàrovské sčítatelnosti řady
][
  Nechť ${a_n}_(n=0)^oo$ je posloupnost komplexních čísel a
  $s_n = sum_(k=0)^n a_k$. Jestliže existuje $sigma in CC$ splňující
  $ lim_(n -> oo) (s_0 + dots.c + s_n) / (n + 1) = sigma, $
  je řada $sum_(n=0)^oo a_n$ sčítatelná Cesàrovou metodou k $sigma$; píšeme
  $(C) sum_(n=0)^oo a_n = sigma$.
]

#karticka(id: "cesaro-zachovava-soucty", druh: "tvrzeni")[
  Vztah konvergence a cesàrovské sčítatelnosti
][
  Jestliže $sum_(n=0)^oo a_n = s in CC$, potom $(C) sum_(n=0)^oo a_n = s$.
  Opačná implikace neplatí: řada $sum_(n=0)^oo (-1)^n$ diverguje, ale
  $(C) sum_(n=0)^oo (-1)^n = 1/2$.
]

#karticka(id: "dirichletovo-a-fejerovo-jadro", druh: "definice")[
  Definice Dirichletova a Fejérova jádra a Fejérových součtů
][
  Pro $n in NN union {0}$ a $t in RR$ položme
  $ D_n (t) = sum_(k=-n)^n e^(i k t), quad
    K_n (t) = 1 / (n + 1) sum_(k=0)^n D_k (t). $
  $D_n$ je Dirichletovo jádro, $K_n$ Fejérovo jádro. Pro $f in P_(2pi)$
  značíme
  $ sigma_n^f (t) = 1 / (n + 1) sum_(k=0)^n s_k^f (t). $
]

#karticka(id: "vlastnosti-dirichletova-jadra", druh: "veta")[
  Vlastnosti Dirichletova jádra (Věta 17.2)
][
  Nechť $n in NN union {0}$. Potom
  + pro $t in RR without {2k pi : k in ZZ}$ platí
    $D_n (t) = sin((n + 1/2) t) / sin(t / 2)$,
  + $D_n$ je spojitá, sudá, $2pi$-periodická a $D_n (0) = 2n + 1$,
  + $integral_0^(2pi) D_n (t) dif t = 2pi$,
  + pro každou $f in P_(2pi)$ platí $s_n^f = f * D_n$ na $RR$.
]

#karticka(id: "vlastnosti-fejerova-jadra", druh: "veta")[
  Vlastnosti Fejérova jádra (Věta 17.3)
][
  Nechť $n in NN union {0}$. Potom
  + pro $t in RR without {2k pi : k in ZZ}$ platí
    $ K_n (t) = 1 / (n + 1) (sin((n + 1) t / 2) / sin(t / 2))^2, $
  + $K_n$ je spojitá, nezáporná, sudá, $2pi$-periodická a $K_n (0) = n + 1$,
  + $integral_0^(2pi) K_n (t) dif t = 2pi$,
  + pro každou $f in P_(2pi)$ platí $sigma_n^f = f * K_n$,
  + $K_n loc 0$ na $(0, 2pi)$.

  (Pro Dirichletovo jádro vlastnost 5 neplatí, např. $D_n (pi) = (-1)^n$.)
]

#karticka(id: "fejerova-veta", druh: "veta")[
  Fejérova věta (Věta 17.4)
][
  Nechť $f in P_(2pi)$ a $t in RR$.
  + Jestliže existují vlastní $f(t+)$ a $f(t-)$, potom
    $ lim_(n -> oo) sigma_n^f (t) = (f(t+) + f(t-)) / 2. $
  + Jestliže $a, b in RR^*$, $a < b$, a $f$ je spojitá na $(a, b)$, potom
    $sigma_n^f loc f$ na $(a, b)$.
]

#karticka(id: "jediny-kandidat-na-soucet-fourierovy-rady", druh: "dusledek")[
  Jediný možný součet Fourierovy řady v bodě s jednostrannými limitami
][
  Nechť $f in P_(2pi)$, $t in RR$ a existují vlastní $f(t+)$ a $f(t-)$. Potom
  jediným možným kandidátem na $s^f (t)$ je $(f(t+) + f(t-)) / 2$ (tedy
  $f(t)$, je-li $f$ spojitá v $t$). Plyne to z Fejérovy věty a z toho, že
  Cesàrova metoda zachovává součty konvergentních řad.
]

#karticka(id: "trigonometricka-weierstrassova-veta", druh: "veta")[
  Trigonometrická verze Weierstrassovy věty (Věta 17.5)
][
  Nechť $f: RR -> CC$ je spojitá $2pi$-periodická funkce. Potom existuje
  posloupnost trigonometrických polynomů, která stejnoměrně konverguje k $f$
  na $RR$ (například $sigma_n^f$; je-li $f$ reálná, jsou i $sigma_n^f$ reálné).
]

#karticka(id: "odhady-normy-konvoluce", druh: "tvrzeni")[
  Odhady normy konvoluce
][
  Pro $f in P_(2pi)$ značíme $norm(f)_1 = integral_0^(2pi) |f(t)| dif t$.
  Pro $f, g in P_(2pi)$ platí
  $ norm(f * g)_1 <= 1 / (2pi) norm(f)_1 norm(g)_1 quad "a" quad
    norm(f * g)_oo <= 1 / (2pi) norm(f)_1 norm(g)_oo. $
]

#karticka(id: "konvergence-fejerovych-souctu-v-l1", druh: "veta")[
  Konvergence Fejérových součtů v $L^1$-normě (Věta 17.6)
][
  Nechť $f in P_(2pi)$. Potom
  $ lim_(n -> oo) norm(f - sigma_n^f)_1 = 0. $
]

#karticka(id: "riemannovo-lebesgueovo-lemma", druh: "veta")[
  Riemannovo–Lebesgueovo lemma (Věta 17.7)
][
  Nechť $f in P_(2pi)$. Potom
  $ lim_(k -> plus.minus oo) hat(f)(k) = 0. $
]

#karticka(id: "veta-o-lokalizaci", druh: "veta")[
  Věta o lokalizaci (Věta 17.8)
][
  Nechť $epsilon > 0$, $t in RR$, $f, g in P_(2pi)$ a $f(tau) = g(tau)$ pro
  $tau in (t - epsilon, t + epsilon)$. Potom
  $ lim_(n -> oo) (s_n^f (t) - s_n^g (t)) = 0. $
  (Konvergence Fourierovy řady v bodě závisí jen na chování funkce v jeho
  okolí.)
]

#karticka(id: "fourierovy-koeficienty-urcuji-funkci", druh: "veta")[
  Fourierovy koeficienty určují funkci (Věta 17.9)
][
  Nechť $f, g in P_(2pi)$. Jestliže $hat(f)(k) = hat(g)(k)$ pro každé
  $k in ZZ$, potom $f = g$ skoro všude.
]

#karticka(id: "hardyho-veta", druh: "veta")[
  Hardyho (tauberovská) věta (Věta 17.10)
][
  Nechť ${a_n}_(n=0)^oo$ je posloupnost komplexních čísel a $s in CC$. Nechť
  existuje $K in RR$ takové, že $|n a_n| <= K$ pro každé $n in NN union {0}$.
  Jestliže $(C) sum_(n=0)^oo a_n = s$, potom $sum_(n=0)^oo a_n = s$.

  (Platí i stejnoměrná verze: je-li $|n f_n (t)| <= K$ na $M$ a
  $(C) sum_(n=0)^oo f_n => s$ na $M$, pak $sum_(n=0)^oo f_n => s$ na $M$.)
]

#karticka(id: "omezena-variace-a-fourierovy-koeficienty", druh: "veta")[
  Omezená variace a Fourierovy koeficienty (Věta 17.11)
][
  Nechť $f$ je $2pi$-periodická funkce s konečnou variací na $[0, 2pi]$.
  Potom existuje $K in RR$ takové, že pro každé $n in ZZ$ platí
  $ |n hat(f)(n)| <= K. $
  (Lze vzít $K = V(f; 0, 2pi) / 4$.)
]

#karticka(id: "jordanovo-dirichletovo-kriterium", druh: "veta")[
  Jordanovo–Dirichletovo kritérium (Věta 17.12)
][
  Nechť $f in P_(2pi)$ má konečnou variaci na $[0, 2pi]$. Potom
  + pro každé $t in RR$ existují vlastní $f(t-)$ a $f(t+)$ a
    $ lim_(n -> oo) s_n^f (t) = (f(t+) + f(t-)) / 2, $
  + jestliže $a, b in RR^*$, $a < b$, a $f$ je spojitá na $(a, b)$, potom
    $s_n^f loc f$ na $(a, b)$.
]

#karticka(id: "diniovo-kriterium", druh: "veta")[
  Diniovo kritérium (Věta 17.13)
][
  Nechť $f in P_(2pi)$, $t in RR$, $s in CC$ a existuje $delta in (0, pi)$
  takové, že
  $ integral_0^delta (f(t + tau) + f(t - tau) - 2s) / tau dif tau $
  konverguje. Potom $s^f (t) = s$.
]

#karticka(id: "dusledky-diniova-kriteria", druh: "veta")[
  Důsledky Diniova kritéria (Věta 17.14)
][
  Nechť $f in P_(2pi)$ a $t in RR$.
  + Jestliže existují vlastní $f(t-)$, $f(t+)$ a vlastní limity
    $ lim_(tau -> t-) (f(tau) - f(t-)) / (tau - t), quad
      lim_(tau -> t+) (f(tau) - f(t+)) / (tau - t), $
    potom $s^f (t) = (f(t+) + f(t-)) / 2$. Speciálně, existují-li vlastní
    $f'_+ (t)$ a $f'_- (t)$, je $s^f (t) = f(t)$.
  + Jestliže existují $alpha > 0$, $delta > 0$ a $K > 0$ taková, že
    $ forall tau in (-delta, delta): |f(t + tau) - f(t)| <= K |tau|^alpha, $
    potom $s^f (t) = f(t)$.
]

#karticka(id: "parsevalova-rovnost", druh: "veta")[
  Parsevalova rovnost v $L^2$ (Věta 17.15)
][
  Nechť $f in L^2 ([-pi, pi])$ a ${a_n}_(n=0)^oo$, ${b_n}_(n=1)^oo$ jsou její
  Fourierovy koeficienty. Potom
  $ 1 / pi integral_(-pi)^pi |f(x)|^2 dif x
    = a_0^2 / 2 + sum_(n=1)^oo (a_n^2 + b_n^2). $
  (Takto pro reálnou $f$. Pro komplexní $f$ je na pravé straně
  $|a_0|^2 / 2 + sum_(n=1)^oo (|a_n|^2 + |b_n|^2)$, ekvivalentně
  $2 sum_(k=-oo)^oo |hat(f)(k)|^2$.)
]
