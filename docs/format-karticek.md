# Formát kartiček

Kartičky jsou rozdělené do balíčků. Každý balíček je jeden soubor Typstu
v kódování UTF-8, například `matematicka-analyza-1.typ`. Všechny balíčky leží
v jednom adresáři.

Kartičky jsou jednosměrné. Na líci je napsáno, co se zkouší (například
„Definice limity posloupnosti“), na rubu je skutečné znění definice nebo věty.

## Příklad

```typ
#import "karticky.typ": balicek, karticka

#balicek(nazev: [Matematická analýza 1])[
  Definice a věty podle skript J. Nováka, _Matematická analýza I_, 2. vydání.
  Kapitoly 1–4.
]

// Zkratky platné pro všechny kartičky v souboru
#let eps = sym.epsilon

#karticka(id: "limita-posloupnosti", druh: "definice")[
  Definice limity posloupnosti
][
  Řekneme, že posloupnost $(a_n)$ má limitu $A in RR$, jestliže
  $ forall eps > 0 space exists n_0 in NN space forall n >= n_0: |a_n - A| < eps. $
]

#karticka(id: "soucet-limit", druh: "veta")[
  Věta o součtu limit
][
  Nechť $a in RR^*$ a nechť existují vlastní limity
  $lim_(x -> a) f(x) = A$ a $lim_(x -> a) g(x) = B$. Potom
  $ lim_(x -> a) (f(x) + g(x)) = A + B. $
]
```

## Balíček

- Název souboru bez přípony `.typ` je id balíčku. Platí pro něj stejná pravidla
  jako pro id kartičky (viz níže).
- Soubor začíná řádkem `#import "karticky.typ": balicek, karticka`. Soubor `karticky.typ`
  leží ve stejném adresáři jako balíčky. Díky němu jde balíček otevřít
  v editoru (například s Tinymistem), kontrolovat chyby a prohlížet náhled.
  Program má vlastní verzi `karticky.typ` zabudovanou a soubor z adresáře
  nepoužívá.
- Za importem následuje popis balíčku (viz níže).
- Před kartičkami mohou být definice pomocí `#let`. Platí pro všechny kartičky
  v souboru.
- Pořadí kartiček v souboru určuje pořadí, ve kterém se nové kartičky zavádějí
  do učení. Definice by proto měly předcházet větám, které je používají.

## Popis balíčku

Popis balíčku je volání funkce `balicek` s jedním pojmenovaným a jedním
nepovinným pozičním argumentem:

```typ
#balicek(nazev: [...])[popis]
```

V souboru musí být právě jednou, před první kartičkou.

### `nazev`

Povinný název balíčku jako Typst obsah, například „Matematická analýza 1“.
Program ho zobrazuje v seznamu balíčků.

### Popis

Nepovinný poziční argument. Volný Typst obsah, například z jaké učebnice
kartičky pocházejí, kdo je autorem nebo které kapitoly pokrývají.

## Kartička

Kartička je volání funkce `karticka` se dvěma pojmenovanými a dvěma pozičními
argumenty:

```typ
#karticka(id: "...", druh: "...")[líc][rub]
```

### `id`

Povinný identifikátor kartičky, jedinečný v rámci balíčku. Smí obsahovat jen
malá písmena bez diakritiky, číslice a pomlčky, například `soucet-limit`.

Podle id se ukládají výsledky učení. Při opravě překlepu nebo přeformulování
proto id neměňte, jinak se výsledky kartičky ztratí. Když se obsah kartičky
změní zásadně (například jde o úplně jinou větu), dejte jí nové id.

### `druh`

Povinný druh kartičky. Povolené hodnoty:

- `definice`
- `veta`
- `lemma`
- `tvrzeni`
- `dusledek`
- `postup` (jak postupovat při řešení určitého typu úloh, například „Jak spočítat
  střední hodnotu počtu výskytů?“)

Druh slouží například k tomu, aby šlo zkoušet jen definice.

### Líc

První poziční argument. Typst obsah s tím, co se zkouší. Píše se celý, program
k němu nic nepřidává, například „Definice limity posloupnosti“ nebo
„Věta o limitě $root(n, a_n)$“.

### Rub

Druhý poziční argument. Typst obsah se skutečným zněním definice nebo věty.

## Vzhled

Velikost stránky, okraje a písmo určuje program. Balíček proto nemá
nastavovat `page` ani písmo pomocí `#set`.

## Kontroly

Program při načítání balíčku ohlásí chybu, když:

- se balíček nepodaří přeložit,
- `balicek` v souboru chybí, je tam vícekrát nebo není před první kartičkou,
- `id` není jedinečné nebo obsahuje jiné znaky než povolené,
- `druh` není jednou z povolených hodnot,
- počet stran přeloženého balíčku neodpovídá počtu kartiček (například když
  balíček obsahuje vlastní `#pagebreak`).

Výsledky učení se ukládají zvlášť, mimo soubory s kartičkami, viz
[format-vysledku.md](format-vysledku.md).
