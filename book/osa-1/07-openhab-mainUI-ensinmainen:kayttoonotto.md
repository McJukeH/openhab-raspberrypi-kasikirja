# Luku 7 – MainUI ja ensimmäinen käyttöönotto

## Johdanto

Edellisessä luvussa asensimme openHABin Raspberry Pi -palvelimelle ja varmistimme, että palvelu käynnistyy oikein. Vaikka openHAB toimii jo taustalla, sitä ei ole vielä otettu käyttöön.

Tässä luvussa muodostamme ensimmäisen yhteyden openHABiin verkkoselaimella, luomme järjestelmän ylläpitokäyttäjän ja tutustumme MainUI-käyttöliittymään.

MainUI on openHABin selainpohjainen hallintaliittymä. Sen avulla voidaan tehdä lähes kaikki kotiautomaatiojärjestelmän määritykset ilman komentoriviä. Myöhemmissä luvuissa käytämme MainUI:ta muun muassa laitteiden lisäämiseen, sääntöjen luomiseen, mittaustietojen tarkasteluun ja käyttöliittymien rakentamiseen.

---

# 7.1 Ensimmäinen yhteys

## Mitä tehdään?

Muodostetaan yhteys openHAB-palvelimeen verkkoselaimella.

## Osoite

Kirjoita selaimen osoiteriville:

```text
http://PALVELIMEN-IP-OSOITE:8080
```

Esimerkiksi:

```text
http://192.168.1.50:8080
```

Jos palvelimelle on määritetty toimiva mDNS-nimi, voidaan käyttää myös osoitetta:

```text
http://openhab.local:8080
```

## Mitä tapahtuu?

Selain muodostaa HTTP-yhteyden Raspberry Pi:ssä toimivaan openHAB-palvelimeen.

Jos palvelu toimii oikein, ensimmäisen käyttöönoton sivu avautuu.

Ensimmäisellä käynnistyskerralla sivun avautuminen voi kestää tavallista kauemmin, koska openHAB viimeistelee sisäisiä asetuksiaan.

## Miten onnistuminen tarkistetaan?

Näytölle avautuu openHABin tervetulosivu.

Jos selain ilmoittaa, ettei palvelimeen saada yhteyttä, palaa edellisen luvun kohtaan "Yleisimmät ongelmat".

---

# 7.2 Luodaan ylläpitokäyttäjä

Ensimmäisellä käyttökerralla openHAB pyytää luomaan järjestelmälle ylläpitokäyttäjän.

Tämä käyttäjä ei ole Linuxin käyttäjätunnus, vaan openHABin oma käyttäjätunnus.

Linux-käyttäjä:

* kirjautuu SSH-yhteydellä palvelimelle.

openHAB-käyttäjä:

* kirjautuu MainUI-käyttöliittymään.

Nämä ovat kaksi eri käyttäjäjärjestelmää.

## Mitä tehdään?

Luodaan ensimmäinen ylläpitokäyttäjä.

Täytä:

* käyttäjänimi
* vahva salasana
* salasanan vahvistus.

## Mitä tapahtuu?

openHAB tallentaa käyttäjätiedot omaan tietokantaansa.

Tämän jälkeen MainUI:n käyttö edellyttää kirjautumista tällä käyttäjätunnuksella.

## Miten onnistuminen tarkistetaan?

Kirjautumisen jälkeen MainUI avautuu ilman virheilmoituksia.

---

# 7.3 Alueasetukset

Ensimmäisen kirjautumisen yhteydessä openHAB pyytää määrittämään järjestelmän sijaintiin liittyviä asetuksia.

Näitä käytetään myöhemmin esimerkiksi:

* auringonnousun ja -laskun laskemiseen
* sääpalveluihin
* kellonaikoihin
* karttanäkymiin
* automaatiosääntöihin.

Täytä ainakin:

* maa
* aikavyöhyke
* sijainti
* kieli.

Näitä asetuksia voidaan myöhemmin muuttaa.

---

# 7.4 MainUI:n rakenne

MainUI muodostuu useista eri osista.

Ensimmäisellä käyttökerralla kaikkia valikoita ei tarvitse opetella ulkoa.

Riittää, että ymmärtää niiden päätehtävät.

## Overview

Järjestelmän yleiskatsaus.

Näyttää myöhemmin esimerkiksi:

* hälytyksiä
* laitteiden tiloja
* viimeisimpiä tapahtumia.

---

## Settings

Tärkein valikko järjestelmän ylläpidossa.

Täällä määritetään esimerkiksi:

* Things
* Items
* Bindings
* Persistence
* Rules
* Users
* Add-ons.

Suurin osa tämän kirjan myöhemmistä luvuista tapahtuu juuri Settings-valikossa.

---

## Pages

Pages-valikossa rakennetaan käyttäjän omia näkymiä.

Niihin voidaan lisätä esimerkiksi:

* painikkeita
* mittareita
* kuvaajia
* karttoja
* lämpötiloja
* sähkön hintoja.

Myöhemmin rakennamme oman etusivun tätä käyttäen.

---

## Analyze

Analyze näyttää järjestelmän mittaustietoja.

Kun myöhemmin otamme käyttöön InfluxDB:n ja Grafanan, tästä valikosta tulee hyödyllinen myös nopeaan tarkasteluun.

---

## Developer Tools

Sisältää kehittäjille tarkoitettuja työkaluja.

Tässä kirjassa käytämme niitä vain satunnaisesti.

---

# 7.5 Mitä ovat Bindings?

Yksi openHABin tärkeimmistä käsitteistä on Binding.

Binding voidaan ajatella ajuriksi tai sovittimeksi.

Sen tehtävänä on opettaa openHAB keskustelemaan tietyn laitteen tai palvelun kanssa.

Esimerkkejä:

* MQTT Binding
* Modbus Binding
* KNX Binding
* Shelly Binding
* Zigbee Binding
* Z-Wave Binding.

Ilman Bindingia openHAB ei tiedä, kuinka kyseisen laitteen kanssa kommunikoidaan.

---

# 7.6 Mitä ovat Things?

Thing tarkoittaa fyysistä tai virtuaalista laitetta.

Esimerkiksi:

* lämpötila-anturi
* pistorasia
* sääpalvelu
* pörssisähköpalvelu
* Zigbee-yhdyskäytävä.

Thing kuvaa todellista laitetta tai palvelua.

---

# 7.7 Mitä ovat Channels?

Thing sisältää yhden tai useamman Channelin.

Channel kuvaa yksittäistä tietoa tai toimintoa.

Esimerkiksi lämpötila-anturissa voi olla:

* lämpötila
* kosteus
* pariston varaustila.

Jokainen näistä on oma Channel.

---

# 7.8 Mitä ovat Items?

Item on openHABin tärkeimpiä käsitteitä.

Item ei ole fyysinen laite.

Item on openHABin sisäinen muuttuja.

Esimerkiksi:

Thing:

```text
Xiaomi BLE -anturi
```

Channel:

```text
Temperature
```

Item:

```text
Olohuone_Lampotila
```

Automaatiosäännöt, käyttöliittymä ja kuvaajat käyttävät yleensä Itemeitä.

Tästä syystä opimme myöhemmin rakentamaan hyvän Item-rakenteen.

---

# 7.9 Käsitteiden välinen yhteys

Yksi openHABin hienoimmista ominaisuuksista on sen selkeä rakenne.

Tieto kulkee seuraavasti:

```text
Fyysinen laite
        │
        ▼
     Binding
        │
        ▼
      Thing
        │
        ▼
     Channel
        │
        ▼
       Item
        │
        ▼
 Rules • Pages • Persistence • Grafana
```

Kun tämä ketju ymmärretään, lähes kaikki openHABin toiminta alkaa tuntua loogiselta.

---

# 7.10 Mitä seuraavaksi?

Tässä vaiheessa openHAB toimii, mutta se ei vielä ohjaa mitään.

Seuraavissa luvuissa alamme rakentaa järjestelmää askel askeleelta.

Lisäämme ensimmäiset Bindingit.

Tämän jälkeen lisäämme ensimmäiset laitteet ja rakennamme ensimmäiset Itemit.

Vasta tämän jälkeen siirrymme automaatiosääntöihin.

Näin jokainen uusi asia rakentuu edellisen päälle.

---

# Yhteenveto

Tässä luvussa:

* muodostettiin ensimmäinen yhteys openHABiin
* luotiin ylläpitokäyttäjä
* määritettiin alueasetukset
* tutustuttiin MainUI:n rakenteeseen
* opittiin käsitteet Binding, Thing, Channel ja Item.

Nämä viisi käsitettä muodostavat koko openHABin perustan. Kun niiden tarkoitus ymmärretään, uusien laitteiden lisääminen ja automaatioiden rakentaminen muuttuvat huomattavasti helpommiksi.

Seuraavassa luvussa asennamme ensimmäiset lisäosat (Bindings) ja opimme, kuinka openHAB laajennetaan tukemaan uusia laitteita ja palveluita.
