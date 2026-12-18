# Zkoušení matematiky

Desktopová aplikace pro zkoušení matematiky napsaná v Rustu pomocí egui (eframe).

## Sestavení a spuštění

```
cargo run --release
```

Aplikace běží na Linuxu pod X11 a vykresluje přes OpenGL (glow).
Logy se vypisují na standardní výstup ve formátu JSON.

## Použití

Program při spuštění načte balíčky z adresáře `balicky` v aktuálním pracovním
adresáři, proto ho spouštějte z kořene repozitáře. Na úvodní obrazovce je seznam
balíčků, balíčky s chybou jsou v seznamu červeně i s popisem chyby. Po výběru
balíčku se zobrazí jeho popis a povolí se tlačítko „Zkoušet“.

Pod názvem každého balíčku je jeho stav: počet kartiček nových (ještě nezkoušených),
učených (stabilita pod 1 den), mladých (stabilita pod 21 dní) a zralých (stabilita
21 dní a víc). Pod tím je, kolik kartiček k opakování a kolik nových by obsahovalo
dnešní zkoušení.

Opakování kartiček plánuje algoritmus FSRS-6. Zkoušení obsahuje kartičky, které
jsou na řadě, a za nimi několik nových kartiček. U každé kartičky program nejdřív
ukáže líc, po stisknutí „Ukázat odpověď“ i rub a uživatel odpověď ohodnotí
tlačítkem „Znovu“, „Těžké“ nebo „Dobré“. Kartička ohodnocená „Znovu“ se zařadí na
konec a během téhož zkoušení přijde na řadu znovu. Zkoušení skončí, až nezbývá
žádná kartička, nebo po stisknutí „Ukončit zkoušení“. Na konci se zobrazí počty
kartiček podle prvního hodnocení.

Stav kartiček se ukládá po každém hodnocení do adresáře `vysledky` v aktuálním
pracovním adresáři. Formát souborů a pravidla plánování popisuje
[docs/format-vysledku.md](docs/format-vysledku.md).

## Kartičky

Formát souborů s kartičkami popisuje [docs/format-karticek.md](docs/format-karticek.md).

## Fonty

Fonty jsou zabudované do programu a leží v adresáři `assets/fonts/`:

- Noto Sans v řezech Regular, Italic, Bold a Bold Italic (běžný text v egui i v Typstu),
  licence SIL Open Font License 1.1, viz `assets/fonts/NotoSans-OFL.txt`.
- Noto Sans Math (matematika v Typstu), licence SIL Open Font License 1.1,
  viz `assets/fonts/NotoSansMath-OFL.txt`.

## Licence

Program je pod licencí Zlib, viz soubor `LICENSE`. Fonty mají vlastní licence uvedené výše.
