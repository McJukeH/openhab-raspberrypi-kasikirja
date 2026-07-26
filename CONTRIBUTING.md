# Osallistuminen projektiin

Kiitos kiinnostuksesta openHAB Raspberry Pi 4 -käsikirjaa kohtaan.

## Perusperiaatteet

Kaikkien muutosten tulee:

- olla teknisesti perusteltuja
- käyttää selkeää suomen kieltä
- sopia kirjan yhtenäiseen esimerkkijärjestelmään
- sisältää tarvittaessa testausohje
- olla paljastamatta salasanoja tai henkilökohtaisia tietoja

## Muutosehdotukset

Suuresta muutoksesta kannattaa tehdä ensin GitHub Issue.

Pienet korjaukset voidaan tehdä suoraan Pull Requestina.

## Tekniset esimerkit

Esimerkin yhteydessä on kerrottava:

1. mille ohjelmisto- ja laiteversiolle se on tehty
2. mitä esimerkki tekee
3. miten se asennetaan
4. miten toiminta testataan
5. miten muutos poistetaan tai palautetaan

## Tiedostojen nimeäminen

Käytä tiedostonimissä:

- pieniä kirjaimia
- yhdysmerkkejä
- vain ASCII-merkkejä

Esimerkki:

    07-openhabin-asennus.md

Älä käytä tiedostonimissä välilyöntejä tai skandinaavisia merkkejä.

## Commit-viestit

Commit-viestien tulee olla lyhyitä ja kuvaavia.

Esimerkkejä:

    Lisää kirjan alustava sisällysluettelo
    Korjaa Mosquitto-asennuksen testikomento
    Lisää Raspberry Pi -verkkokaavio

## Salaisuudet

Repositorioon ei saa tallentaa:

- salasanoja
- Wi-Fi-tunnuksia
- API-avaimia
- henkilötietoja
- julkisia IP-osoitteita
- oikeita laitteen tunnisteita, jos ne vaarantavat yksityisyyden

Käytä esimerkeissä näkyviä paikkamerkkejä, kuten:

    VAIHDA_TAMA_SALASANA
    WIFI_VERKON_NIMI
    OPENHABIN_IP_OSOITE
