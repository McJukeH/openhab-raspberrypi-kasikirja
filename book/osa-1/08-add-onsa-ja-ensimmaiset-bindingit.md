# Luku 8 – Add-ons ja ensimmäiset Bindingit

## Johdanto

Edellisessä luvussa tutustuimme MainUI-käyttöliittymään ja sen tärkeimpiin käsitteisiin. Vaikka openHAB on nyt toiminnassa, se ei vielä tunne yhtään anturia, valaisinta, pistorasiaa tai muuta kotiautomaatiolaitetta.

Tämä ei ole virhe eikä puute.

Päinvastoin, se on yksi openHABin suurimmista vahvuuksista.

openHAB on suunniteltu modulaariseksi järjestelmäksi. Perusasennus sisältää vain kotiautomaatioalustan ytimen. Tuki eri valmistajien laitteille lisätään vasta tarvittaessa.

Näitä laajennuksia kutsutaan nimellä **Add-ons**.

---

# 8.1 Mitä ovat Add-ons?

Add-on tarkoittaa lisäosaa, joka laajentaa openHABin ominaisuuksia.

Voit ajatella openHABia työkalupakkina.

Peruspakissa on runko ja tärkeimmät työkalut. Kun tarvitset uuden työkalun, lisäät sen pakkiin. Näin järjestelmä pysyy kevyenä eikä sisällä satoja tarpeettomia ajureita.

Lisäosia on useita erilaisia.

Yleisimmät ovat:

* Bindings
* User Interfaces
* Persistence
* Automation
* Voice
* Transformation.

Tässä kirjassa keskitymme aluksi Bindingeihin, koska ilman niitä openHAB ei osaa keskustella laitteiden kanssa.

---

# 8.2 Mikä on Binding?

Binding voidaan ajatella tulkiksi kahden maailman välillä.

Toisella puolella on fyysinen laite.

Toisella puolella on openHAB.

Binding osaa puhua molempien "kieltä".

Esimerkiksi Xiaomi BLE -lämpötila-anturi lähettää Bluetooth Low Energy -paketteja.

openHAB ei sellaisenaan ymmärrä niitä.

Kun Bluetooth Binding on asennettu, se osaa:

* vastaanottaa BLE-mainospaketit
* purkaa niiden sisällön
* tunnistaa lämpötilan
* tunnistaa kosteuden
* tunnistaa pariston varaustilan
* välittää tiedot openHABille.

Ilman Bindingia openHAB näkisi vain tuntemattomia Bluetooth-paketteja.

---

# 8.3 Miksi kaikkia Bindingejä ei asenneta valmiiksi?

Tämä on yksi yleisimmistä uusien käyttäjien kysymyksistä.

Vastaus löytyy jo pelkästään lukumäärästä.

openHABille on saatavilla satoja Bindingejä eri valmistajien laitteille ja palveluille.

Jos kaikki asennettaisiin valmiiksi:

* järjestelmä veisi enemmän levytilaa
* käynnistyminen hidastuisi
* muistinkulutus kasvaisi
* ylläpidosta tulisi vaikeampaa
* tietoturvapäivityksiä olisi enemmän.

Useimmilla käyttäjillä on käytössä vain pieni osa kaikista mahdollisista laitteista.

Siksi openHAB asentaa vain ne Bindingit, joita todella tarvitaan.

---

# 8.4 Add-ons-sivu

## Mitä tehdään?

Avaamme MainUI Add-ons-sivun.

## Toimenpiteet

Valitse:

```text
Settings
    ↓
Add-ons
```

## Mitä tapahtuu?

MainUI hakee openHABin virallisesta lisäosavarastosta saatavilla olevat lisäosat.

Lisäosat on ryhmitelty luokkiin.

Yläreunassa näkyy hakukenttä, jonka avulla voidaan etsiä esimerkiksi valmistajan nimellä tai tekniikalla.

---

## Miten onnistuminen tarkistetaan?

Näytöllä näkyvät Add-ons-luokat sekä hakukenttä.

Jos sivu on tyhjä tai näyttää virheilmoituksen, tarkista internetyhteys sekä openHAB-palvelun tila.

---

# 8.5 Bindingien etsiminen

Kun lisäosia on useita satoja, niitä ei kannata selata käsin.

Hakutoiminto on huomattavasti tehokkaampi.

Esimerkiksi seuraavat hakusanat löytävät nopeasti oikeat Bindingit:

* MQTT
* Bluetooth
* Zigbee
* Modbus
* Shelly
* KNX
* Hue
* Tapo.

Hakukenttä etsii sekä Bindingin nimestä että kuvauksesta.

---

# 8.6 Ensimmäinen Binding

Ensimmäiseksi Bindingiksi valitsemme **MQTT Bindingin**.

Tämä ei tarkoita, että ottaisimme MQTT heti käyttöön.

Valitsemme sen, koska MQTT on yksi tärkeimmistä kotiautomaation tiedonsiirtomenetelmistä, ja tulemme käyttämään sitä myöhemmin ESP32-laitteiden kanssa.

## Mitä tehdään?

Etsitään MQTT Binding.

Hakukenttään kirjoitetaan:

```text
mqtt
```

Hakutuloksista valitaan:

```text
MQTT Binding
```

---

## Mitä tapahtuu?

MainUI näyttää Bindingin tiedot.

Näissä näkyvät esimerkiksi:

* nimi
* versio
* kuvaus
* tekijä
* asennuspainike.

Lisäksi kerrotaan, mihin tarkoitukseen Binding on tehty.

---

## Miten onnistuminen tarkistetaan?

Bindingin tiedot avautuvat ilman virheilmoituksia.

---

# 8.7 Bindingin asentaminen

## Mitä tehdään?

Asennetaan MQTT Binding.

## Toimenpiteet

Paina:

```text
Install
```

MainUI lataa Bindingin openHABin lisäosapalvelimelta.

Asennuksen aikana openHAB:

* lataa tarvittavat tiedostot
* tarkistaa riippuvuudet
* asentaa Bindingin
* käynnistää sen.

Asennuksen aikana ei tarvitse käynnistää Raspberry Piä uudelleen.

---

## Miten onnistuminen tarkistetaan?

Asennuksen jälkeen painikkeen tilalle tulee esimerkiksi:

```text
Installed
```

Lisäksi Binding löytyy kohdasta:

```text
Settings
    ↓
Bindings
```

---

# 8.8 Bindingin poistaminen

Kaikkia lisäosia voidaan myös poistaa.

Poistaminen ei yleensä vaikuta muihin Bindingeihin.

Jos poistat käytössä olevan Bindingin, siihen liittyvät Thingit eivät enää toimi ennen kuin Binding asennetaan uudelleen.

Tämän vuoksi Binding kannattaa poistaa vain silloin, kun sitä ei enää tarvita.

---

# 8.9 Päivittyvätkö Bindingit automaattisesti?

Bindingit kuuluvat openHAB-järjestelmään.

Kun openHAB päivitetään uuteen versioon, myös asennetut viralliset Bindingit päivittyvät yleensä samalla.

Tästä syystä asetimme edellisessä luvussa openHAB-paketin pitoon (`apt-mark hold`).

Näin voimme itse päättää, milloin koko järjestelmä päivitetään.

---

# 8.10 Mitä seuraavaksi?

Nyt openHAB osaa käyttää yhtä lisäosaa.

Se ei kuitenkaan vielä tunne yhtään fyysistä laitetta.

Seuraavassa luvussa opimme, kuinka Binding löytää laitteen, kuinka siitä muodostuu Thing ja kuinka laitteen mittaukset muutetaan Itemeiksi.

Vasta silloin ensimmäinen lämpötila tai kytkin näkyy openHABissa.

---

# Yhteenveto

Tässä luvussa opimme:

* mitä Add-ons ovat
* miksi openHAB käyttää modulaarista rakennetta
* mikä on Binding
* kuinka Binding etsitään
* kuinka Binding asennetaan
* kuinka asennus tarkistetaan
* missä asennetut Bindingit näkyvät.

Binding on ensimmäinen askel fyysisen laitteen liittämisessä openHABiin. Se toimii tulkkina openHABin ja laitteen välillä.

Seuraavassa luvussa siirrymme tästä eteenpäin ja opimme muodostamaan ensimmäiset Thingit, Channelit ja Itemit käytännössä.
