# Výsledky učení

Program plánuje opakování kartiček algoritmem FSRS-6 (Free Spaced Repetition
Scheduler) s výchozími parametry. Ukládá se jen současný stav každé kartičky,
historie jednotlivých opakování se neukládá.

## Soubory

Výsledky leží v adresáři `vysledky` v aktuálním pracovním adresáři. Pro každý
balíček je v něm jeden soubor `<id balíčku>.json` v kódování UTF-8, například
`vysledky/matematicka-analyza-1.json`. Adresář i soubor program vytvoří při
prvním hodnocení kartičky. Soubor se přepisuje po každém hodnocení.

Adresář je v `.gitignore`, výsledky tedy nejsou součástí repozitáře.

## Formát

```json
{
  "cards": {
    "limita-posloupnosti": {
      "difficulty": 5.1,
      "stability": 12.4,
      "last_review": "2026-12-17T21:31:05Z"
    }
  }
}
```

Objekt `cards` obsahuje stavy kartiček podle jejich id. Kartička, která v něm
není, je nová, tedy ještě nebyla zkoušena. Stavy kartiček, které už v balíčku
nejsou, program nemaže, aby se neztratily například při dočasném zakomentování
kartičky.

Stav kartičky má tyto položky:

- `difficulty`: obtížnost od 1 do 10.
- `stability`: stabilita ve dnech, tedy za jak dlouho klesne pravděpodobnost
  vybavení kartičky na 90 %. Musí být kladná.
- `last_review`: čas posledního hodnocení ve formátu RFC 3339.

Když soubor nejde přečíst nebo obsahuje neplatný stav, program balíček
v seznamu označí jako chybný a nic do souboru nezapíše.

## Plánování

- Dny začínají o půlnoci UTC.
- Kartička je na řadě, když od dne posledního hodnocení uplynul interval, po
  kterém klesne pravděpodobnost vybavení na 90 %. Interval se zaokrouhluje na
  celé dny a je nejméně 1 den.
- Zkoušení obsahuje nejdřív kartičky, které jsou na řadě, seřazené podle dne,
  kdy na řadu přišly (nejstarší první), a pak nové kartičky v pořadí ze souboru
  s balíčkem.
- Nových kartiček je nejvýše 5 minus počet kartiček na řadě se stabilitou pod
  1 den. Když je takových kartiček 5 a více, žádné nové kartičky nepřijdou.
- Hodnocení „Znovu“, „Těžké“ a „Dobré“ odpovídají hodnocením 1, 2 a 3 ve FSRS.
  Hodnocení 4 (Easy) se nepoužívá.
- Kartička ohodnocená „Znovu“ přijde během téhož zkoušení na řadu znovu.
  Opakování ve stejný den počítá FSRS-6 zvláštním vzorcem.
