# Luku 9 – Thingit, Channelit ja Itemit käytännössä

## Johdanto

Edellisessä luvussa opimme, että openHABia voidaan laajentaa Bindingeillä. Binding on ohjelmisto, joka osaa keskustella tietyn laitteen tai palvelun kanssa.

Pelkkä Binding ei kuitenkaan vielä riitä.

Kun Binding löytää laitteen, openHAB rakentaa siitä oman sisäisen mallinsa. Tämä malli koostuu kolmesta tärkeästä käsitteestä:

* Thing
* Channel
* Item

Nämä kolme käsitettä muodostavat koko openHABin toiminnan perustan.

Kun niiden tarkoitus ymmärretään, myös automaatiosäännöt, käyttöliittymät, historiatiedot ja mittaukset alkavat tuntua loogisilta.

Tässä luvussa emme vielä rakenna automaatioita. Tarkoituksena on ymmärtää, miten tieto kulkee fyysisestä laitteesta openHABiin.

---

# 9.1 Miten tieto kulkee openHABissa?

Ajatellaan olohuoneessa olevaa lämpötila-anturia.

Anturi mittaa lämpötilaa.

Mutta miten tuo lämpötila päätyy näytölle?

Tieto kulkee aina saman ketjun läpi.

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
      ├────────► Rules
      ├────────► Pages
      ├────────► Persistence
      ├────────► Sitemaps
      └────────► REST API
```

Kaikki openHABiin liitettävät laitteet käyttävät tätä samaa rakennetta riippumatta siitä, onko kyseessä:

* Bluetooth-anturi
* MQTT-laite
* Shelly-rele
* Zigbee-lamppu
* Modbus-mittari
* KNX-järjestelmä
* sääpalvelu
* pörssisähköpalvelu.

Kun tämä rakenne ymmärretään, lähes kaikki openHABin toiminta perustuu samaan ajattelutapaan.

---

# 9.2 Fyysinen laite

Kaikki alkaa oikeasta laitteesta.

Fyysinen laite voi olla esimerkiksi:

* lämpötila-anturi
* liiketunnistin
* älypistorasia
* valaisin
* rele
* sääasema.

Laite mittaa tai tekee jotakin.

Se ei kuitenkaan tiedä mitään openHABista.

Se vain lähettää tai vastaanottaa omaa tiedonsiirtoprotokollaansa.

Esimerkiksi Bluetooth-anturi lähettää BLE-mainospaketteja.

MQTT-laite lähettää MQTT-viestejä.

Modbus-laite lähettää Modbus-rekistereitä.

Näitä tietoja openHAB ei vielä sellaisenaan ymmärrä.

---

# 9.3 Binding

Binding toimii tulkkina.

Se ymmärtää laitteen käyttämää tiedonsiirtotapaa.

Esimerkiksi MQTT Binding osaa:

* muodostaa yhteyden MQTT-välittäjään
* vastaanottaa viestejä
* lähettää viestejä
* tulkita niiden sisällön.

Bluetooth Binding puolestaan ymmärtää Bluetooth Low Energy -laitteita.

Shelly Binding osaa keskustella Shelly-laitteiden kanssa.

Binding ei kuitenkaan vielä ole itse laite.

Se on ohjelmisto, joka mahdollistaa yhteyden laitteeseen.

---

# 9.4 Thing

Kun Binding löytää laitteen, openHAB luo siitä Thingin.

Thing voidaan ajatella openHABin sisäiseksi kuvaukseksi fyysisestä laitteesta.

Thing sisältää esimerkiksi:

* laitteen nimen
* valmistajan
* yhteystiedot
* laitteen ominaisuudet
* käytettävät Channelit.

Thing ei vielä sisällä varsinaisia mittausarvoja.

Se kertoo vain, että tällainen laite on olemassa.

Voit ajatella Thingiä laitteen henkilökorttina.

---

# 9.5 Channel

Thing koostuu yhdestä tai useammasta Channelista.

Channel kuvaa yhtä laitteen ominaisuutta.

Esimerkiksi lämpötila-anturissa voi olla:

* lämpötila
* kosteus
* pariston varaus.

Jokainen näistä on oma Channel.

Jos kyseessä olisi älypistorasia, Channeleita voisivat olla:

* kytkin
* teho
* energia
* jännite
* virta.

Yksi laite voi siis sisältää useita Channeleita.

---

# 9.6 Item

Item on openHABin tärkeimpiä käsitteitä.

Item ei ole fyysinen laite.

Item ei myöskään ole Channel.

Item on openHABin oma sisäinen muuttuja.

Kun lämpötila saapuu Channelista, se tallennetaan yleensä Itemiin.

Esimerkiksi:

```text
Thing
    Xiaomi BLE Sensor

Channel
    Temperature

Item
    Olohuone_Lampotila
```

Kaikki automaatiot käyttävät lähes aina Itemeitä.

Myös käyttöliittymät, kuvaajat ja historiatiedot käyttävät Itemeitä.

Tästä syystä hyvin suunniteltu Item-rakenne tekee koko järjestelmästä selkeämmän.

---

# 9.7 Käytännön esimerkki

Ajatellaan Xiaomi BLE -lämpötila-anturia.

Fyysisessä maailmassa tapahtuu seuraavaa:

Anturi mittaa lämpötilaksi:

```text
22,6 °C
```

Binding vastaanottaa Bluetooth-paketin.

Binding luo Thingin:

```text
Xiaomi BLE Sensor
```

Thing sisältää esimerkiksi kolme Channelia:

```text
Temperature
Humidity
Battery
```

Temperature-Channel liitetään Itemiin:

```text
Olohuone_Lampotila
```

Kun lämpötila muuttuu, myös Item päivittyy automaattisesti.

Automaatiosäännöt eivät enää lue Bluetooth-anturia.

Ne lukevat Itemia.

Näin säännön ei tarvitse tietää, onko tieto tullut Bluetoothista, MQTT:stä vai jostakin muusta järjestelmästä.

---

# 9.8 Miksi Item on tärkeä?

Item erottaa automaation itse laitteesta.

Ajatellaan, että lämpötila-anturi rikkoutuu.

Tilalle hankitaan uusi anturi.

Vanha:

```text
Xiaomi BLE
```

Uusi:

```text
Shelly BLU
```

Tai vaikka:

```text
ESP32 + MQTT
```

Automaatiosääntö voi edelleen käyttää samaa Itemia:

```text
Olohuone_Lampotila
```

Riittää, että uusi Channel liitetään samaan Itemiin.

Sääntöjä ei tarvitse kirjoittaa uudelleen.

Tämä on yksi openHABin suurimmista eduista.

---

# 9.9 Mihin Itemeitä käytetään?

Item ei ole tarkoitettu vain automaatiosääntöjä varten.

Samaa Itemia voivat käyttää samanaikaisesti:

* Rules
* Pages
* Persistence
* Sitemaps
* REST API
* ääniavustajat.

Näin sama mittaustieto voidaan näyttää käyttöliittymässä, tallentaa tietokantaan, käyttää automaatiosäännössä ja lähettää ulkoiseen järjestelmään.

Yhtä tietoa ei siis tarvitse lukea laitteelta monta kertaa.

---

# 9.10 Yhteenveto

Tässä luvussa opimme openHABin tärkeimmän toimintamallin.

Fyysinen laite lähettää tietoa.

Binding ymmärtää laitteen käyttämän tiedonsiirtotavan.

Thing kuvaa laitetta openHABissa.

Channel kuvaa laitteen yksittäistä ominaisuutta.

Item tallentaa tiedon openHABin sisäiseen muotoon.

Vasta tämän jälkeen tietoa voidaan käyttää automaatiosäännöissä, käyttöliittymissä, historiatiedoissa ja muissa palveluissa.

Kun tämä rakenne on ymmärretty, kaikki myöhemmät luvut perustuvat samaan ajatukseen. Riippumatta siitä, liitämme järjestelmään ESP32-laitteen, Xiaomi BLE -anturin, Shelly-releen tai Nord Pool -sähköhinnat, tieto kulkee aina saman ketjun läpi:

```text
Laite → Binding → Thing → Channel → Item
```
