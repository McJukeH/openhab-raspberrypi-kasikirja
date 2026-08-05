# Luku 10 – Ensimmäinen oikea tietolähde: Nord Pool

## Johdanto

Tähän asti olemme tutustuneet openHABin rakenteeseen ja tärkeimpiin käsitteisiin. Nyt on aika liittää järjestelmään ensimmäinen oikea tietolähde.

Valitsimme ensimmäiseksi esimerkiksi Nord Pool -sähköpörssin, koska se ei vaadi erillisiä laitteita eikä antureita. Jokainen lukija voi ottaa sen käyttöön heti.

Samalla opimme, kuinka Binding asennetaan, kuinka siitä muodostuu Thing ja kuinka sen tarjoamat tiedot saadaan näkyviin MainUI:ssa.

Näitä samoja työvaiheita käytämme myöhemmin myös muiden laitteiden kanssa.

---

# 10.1 Mikä on Nord Pool?

Nord Pool on sähköpörssi, jossa julkaistaan sähkön tuntihinnat useille Euroopan markkina-alueille.

Suomessa pörssisähkösopimuksen hinta perustuu yleensä näihin tuntihintoihin.

Kun openHAB hakee hinnat automaattisesti, niitä voidaan käyttää esimerkiksi:

* lämmityksen ohjaukseen
* käyttöveden lämmitykseen
* sähköauton lataukseen
* pesukoneen ajastukseen
* ilmoituksiin korkeista tai matalista hinnoista.

---

# 10.2 Nord Pool Bindingin asentaminen

## Mitä tehdään?

Asennetaan Nord Pool -Binding.

## Toimenpiteet

Valitse MainUI:ssa:

```text
Settings
    ↓
Add-ons
    ↓
Bindings
```

Kirjoita hakukenttään:

```text
Nord Pool
```

Valitse hakutuloksista **Nord Pool Binding** ja paina **Install**.

## Mitä tapahtuu?

openHAB lataa ja asentaa Bindingin. Asennuksen jälkeen Binding on käytettävissä uusien Thingien luomiseen.

## Miten onnistuminen tarkistetaan?

Binding näkyy kohdassa:

```text
Settings
    ↓
Bindings
```

ja sen tila on **Installed**.

---

# 10.3 Luodaan ensimmäinen Thing

## Mitä tehdään?

Luodaan Nord Pool -Thing.

## Toimenpiteet

Valitse:

```text
Settings
    ↓
Things
    ↓
+
```

Valitse asennetusta Binding-luettelosta **Nord Pool Binding**.

Anna Thingille kuvaava nimi, esimerkiksi:

```text
NordPool_Suomi
```

Valitse markkina-alueeksi **Finland (FI)**.

Tallenna asetukset.

## Mitä tapahtuu?

openHAB luo uuden Thingin, joka hakee sähkön tuntihinnat Nord Poolin palvelusta.

## Miten onnistuminen tarkistetaan?

Thing näkyy Things-luettelossa tilassa **Online**.

---

# 10.4 Tutustutaan Channelihin

Kun Thing avataan, näkyviin tulee sen tarjoamat Channelit.

Tyypillisiä tietoja ovat esimerkiksi:

* tämän hetken hinta
* tämän päivän hinnat
* huomisen hinnat (kun ne on julkaistu)
* vuorokauden alin hinta
* vuorokauden korkein hinta.

Channelit kuvaavat niitä tietoja, joita Nord Pool -palvelu tarjoaa openHABille.

---

# 10.5 Luodaan ensimmäiset Itemit

## Mitä tehdään?

Luodaan Itemit tärkeimmille Channelille.

## Toimenpiteet

Valitse haluttu Channel ja paina **Add Item**.

Anna Itemille selkeä nimi.

Esimerkiksi:

```text
Sahkon_Hinta_Nyt
```

Voit samalla lisätä Itemin sopivaan ryhmään, jos ryhmiä on jo käytössä.

## Mitä tapahtuu?

openHAB alkaa päivittää Itemin arvoa automaattisesti aina, kun Nord Poolilta saadaan uusi tieto.

## Miten onnistuminen tarkistetaan?

Item näkyy MainUI:n Items-luettelossa, ja sen arvo päivittyy automaattisesti.

---

# 10.6 Ensimmäinen tieto MainUI:ssa

Nyt järjestelmässä on ensimmäinen oikea tietolähde.

Voit avata Itemin tiedot ja tarkistaa esimerkiksi nykyisen sähkön hinnan.

Tästä eteenpäin samaa Itemia voidaan käyttää:

* käyttöliittymissä
* automaatiosäännöissä
* historiatietojen tallennuksessa
* ilmoituksissa.

Yksi Item voidaan siis hyödyntää monessa eri tarkoituksessa.

---

# 10.7 Mitä seuraavaksi?

Nyt openHAB hakee tietoa internetistä.

Seuraavassa luvussa liitämme mukaan ensimmäiset fyysiset laitteet.

Asennamme Bluetooth- ja Xiaomi BLE -Bindingit sekä lisäämme ensimmäiset lämpötila- ja kosteusanturit openHABiin.

Näin järjestelmässä on käytössä sekä internetistä haettua tietoa että kodin omien antureiden mittauksia.

---

# Yhteenveto

Tässä luvussa:

* tutustuimme Nord Pool -palveluun
* asensimme Nord Pool -Bindingin
* loimme ensimmäisen Thingin
* tarkastelimme sen Channelit
* loimme ensimmäiset Itemit
* saimme ensimmäisen reaaliaikaisen tiedon näkyviin openHABissa.

Seuraavassa luvussa liitämme järjestelmään ensimmäiset Bluetooth-lämpötila- ja kosteusanturit ja opimme, kuinka openHAB löytää fyysiset laitteet automaattisesti.
