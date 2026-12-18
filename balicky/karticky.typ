// Zjednodušená testovací verze pro kontrolu překladu a náhled v editoru, program má vlastní zabudovanou
#let druhy = ("definice", "veta", "lemma", "tvrzeni", "dusledek", "postup")
#let balicek(nazev: none, ..popis) = {
  heading(nazev)
  popis.pos().join()
}
#let karticka(id: none, druh: none, lic, rub) = {
  assert(druh in druhy, message: "Neplatný druh: " + druh)
  assert(id.match(regex("^[a-z0-9-]+$")) != none, message: "Neplatné id: " + id)
  block(stroke: 0.5pt, inset: 6pt, width: 100%, breakable: false)[
    *#lic* (#raw(id), #druh)
    #line(length: 100%, stroke: 0.3pt)
    #rub
  ]
}
