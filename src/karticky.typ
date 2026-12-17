// Zabudovaná verze karticky.typ, kterou program používá místo souboru z adresáře balíčků.
// Popis balíčku je na první straně a každá kartička má dvě další strany: líc a rub.
// Program čte název, id a druh z metadat a strany hledá podle pořadí kartiček.
#let balicek(nazev: none, ..popis) = {
  [#metadata((nazev: nazev)) <balicek>]
  popis.pos().join()
}
#let karticka(id: none, druh: none, lic, rub) = {
  [#metadata((id: id, druh: druh)) <karticka>]
  pagebreak()
  lic
  pagebreak()
  rub
}
