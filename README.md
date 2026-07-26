# openHAB Raspberry Pi 4

## Suomenkielinen käsikirja kotiautomaatioon

Tämä avoin projekti tuottaa suomenkielisen käsikirjan vakaan,
turvallisen ja helposti ylläpidettävän kotiautomaatiojärjestelmän
rakentamiseen openHABilla.

Kirjan esimerkkijärjestelmä perustuu seuraavaan laitteistoon:

- Raspberry Pi 4 Model B, 8 Gt
- 64 Gt microSD-kortti
- Raspberry Pi OS Lite 64-bit
- openHAB
- Mosquitto MQTT
- ESP32-laitteet
- Xiaomi BLE -lämpötila- ja kosteusanturit
- Adax-lämmittimet
- Suomen pörssisähkön hinnat

## Tavoite

Kirjan tarkoituksena ei ole ainoastaan esitellä openHABia. Tavoitteena
on opettaa suunnittelemaan, asentamaan ja ylläpitämään luotettava
kotiautomaatiojärjestelmä.

Jokaisessa käytännön luvussa käsitellään:

1. Mitä tehdään
2. Miksi se tehdään
3. Miten se tehdään
4. Miten onnistuminen tarkistetaan
5. Tavallisimmat virheet
6. Vianetsintä
7. Varmuuskopiointi ja palautuminen

## Projektin tila

Nykyinen vaihe: projektin perustaminen ja kirjan rakenteen suunnittelu.

Katso versionumero tiedostosta `VERSION` ja muutokset tiedostosta
`CHANGELOG.md`.

## Hakemistorakenne

- `book/` – kirjan Markdown-lähdetiedostot
- `examples/` – openHAB-, MQTT-, ESP32- ja muut esimerkit
- `images/` – kuvakaappaukset ja valokuvat
- `diagrams/` – kaavioiden lähteet ja julkaistavat versiot
- `docs/` – projektin tekniset dokumentit
- `tools/` – kirjan rakentamiseen käytettävät työkalut
- `releases/` – valmiit PDF-, EPUB- ja muut julkaisut
- `licenses/` – lisenssitiedostot ja lisenssiohjeet

## Lisensointi

Kirjan teksti, kaaviot ja dokumentaatio on tarkoitus julkaista
Creative Commons Attribution-ShareAlike 4.0 International
-lisenssillä.

Ohjelmakoodi, skriptit ja konfiguraatioesimerkit on tarkoitus
julkaista MIT-lisenssillä.

Täydet lisenssitekstit lisätään `licenses/`-hakemistoon ennen
ensimmäistä julkaisua.

## Osallistuminen

Projektin osallistumisohjeet löytyvät tiedostosta
`CONTRIBUTING.md`.

## Kehitysversio

Tämä projekti on vielä kehitysvaiheessa. Ohjeita ei tule käyttää
kriittisten sähkö- tai lämmitysjärjestelmien ainoana
turvallisuusmekanismina.
