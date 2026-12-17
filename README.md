# Zkoušení matematiky

Desktopová aplikace pro zkoušení matematiky napsaná v Rustu pomocí egui (eframe).

## Sestavení a spuštění

```
cargo run --release
```

Aplikace běží na Linuxu pod X11 a vykresluje přes OpenGL (glow).
Logy se vypisují na standardní výstup ve formátu JSON.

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
