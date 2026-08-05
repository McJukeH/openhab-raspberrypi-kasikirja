# Luku 3 – Raspberry Pi 4 palvelimena


# Luku 3 – Raspberry Pi 4 palvelimena

## Johdanto

Kotiautomaatiojärjestelmän sydän on palvelin. Se vastaanottaa antureiden lähettämät tiedot, tekee automaatiopäätökset ja ohjaa kodin laitteita.

Tässä kirjassa palvelimena käytetään Raspberry Pi 4 -tietokonetta. Se on pienikokoinen, energiatehokas ja luotettava laite, jonka suorituskyky riittää erinomaisesti openHAB-palvelimen alustaksi.

Raspberry Pi:tä käytetään ympäri maailmaa niin kotiautomaatiossa, opetuksessa kuin teollisuuden erilaisissa ohjausjärjestelmissä. Sen suuri käyttäjäkunta, hyvä dokumentaatio ja pitkä elinkaari tekevät siitä turvallisen valinnan myös kotikäyttöön.

---

# 3.1 Miksi Raspberry Pi 4?

Raspberry Pi 4 tarjoaa hyvän tasapainon suorituskyvyn, virrankulutuksen ja hinnan välillä.

Sen tärkeimpiä ominaisuuksia ovat:

* neliytiminen 64-bittinen ARM-suoritin
* 2–8 gigatavua keskusmuistia mallista riippuen
* gigabitin Ethernet-liitäntä
* USB 3.0 -liitännät
* HDMI-ulostulot
* Wi-Fi ja Bluetooth
* erittäin pieni virrankulutus.

openHAB toimii Raspberry Pi 4:llä sujuvasti myös silloin, kun järjestelmään liitetään useita antureita, automaatioita ja käyttöliittymiä.

---

# 3.2 Miksi Raspberry Pi eikä tavallinen tietokone?

Vanha pöytätietokone voi toimia palvelimena hyvin, mutta useimmiten Raspberry Pi on kotiautomaatiossa käytännöllisempi ratkaisu.

Raspberry Pi:

* kuluttaa vähän sähköä
* toimii lähes äänettömästi
* vie vähän tilaa
* voidaan pitää jatkuvasti käynnissä
* on edullinen hankkia ja ylläpitää.

Kotiautomaatiopalvelimen tarkoituksena on olla käynnissä ympäri vuorokauden. Pieni virrankulutus näkyy myös sähkölaskussa.

---

# 3.3 Kuinka tehokas palvelimen täytyy olla?

Moni yllättyy siitä, kuinka vähän laskentatehoa openHAB tarvitsee.

Tyypillisessä omakotitalossa palvelin käsittelee:

* lämpötila- ja kosteusmittauksia
* lämmityksen ohjausta
* valaistuksen automaatioita
* sähköhintojen tietoja
* käyttöliittymän päivityksiä.

Nämä eivät kuormita nykyaikaista Raspberry Pi 4:ää merkittävästi.

Jos järjestelmään lisätään myöhemmin esimerkiksi videovalvonnan analysointia tai tekoälysovelluksia, voidaan niitä varten käyttää erillisiä palvelimia. Tällöin openHAB voi edelleen keskittyä varsinaiseen kotiautomaatioon.

---

# 3.4 Muistikortti vai SSD?

Perinteisesti Raspberry Pi käynnistettiin microSD-kortilta.

Nykyisin suositeltavin ratkaisu on käyttää USB-liitäntään kytkettyä SSD-levyä.

SSD:n etuja ovat:

* parempi luotettavuus
* nopeampi käynnistyminen
* nopeammat ohjelmistopäivitykset
* pidempi käyttöikä.

MicroSD-kortti soveltuu hyvin kokeiluihin, mutta pitkäaikaisessa palvelinkäytössä SSD on yleensä parempi vaihtoehto.

---

# 3.5 Verkkoyhteys

Kotiautomaatiopalvelimen tärkein yhteys on verkkoyhteys.

Suosittelemme käyttämään:

* Ethernet-kaapelia aina kun mahdollista
* kiinteää IP-osoitetta
* luotettavaa reititintä
* laadukasta virtalähdettä.

Langaton verkkoyhteys toimii useimmiten hyvin, mutta kaapeliyhteys on vakaampi erityisesti ympärivuorokautisessa palvelinkäytössä.

---

# 3.6 Virtalähde

Raspberry Pi on herkkä riittävälle käyttöjännitteelle.

Liian heikko tai huonolaatuinen virtalähde voi aiheuttaa esimerkiksi:

* satunnaisia uudelleenkäynnistyksiä
* muistikortin vioittumisen
* tiedostojärjestelmävirheitä
* suorituskyvyn heikkenemistä.

Siksi kannattaa käyttää laadukasta, Raspberry Pi 4:lle tarkoitettua virtalähdettä.

---

# 3.7 Palvelimen sijoitus

Palvelin kannattaa sijoittaa paikkaan, jossa:

* ilmanvaihto on hyvä
* lämpötila pysyy tasaisena
* Ethernet-kaapeli on helposti saatavilla
* laite ei altistu kosteudelle
* siihen pääsee tarvittaessa helposti käsiksi.

Palvelinta ei tarvitse sijoittaa näkyvälle paikalle. Tärkeämpää on, että se toimii luotettavasti vuoden jokaisena päivänä.

---

# 3.8 Varmuuskopiointi

Yksikään laitteisto ei ole ikuinen.

Siksi kotiautomaatiojärjestelmästä kannattaa ottaa säännöllisesti varmuuskopio.

Hyvä varmuuskopio sisältää:

* openHABin asetukset
* automaatiosäännöt
* käyttöliittymän määritykset
* mahdolliset skriptit
* MQTT-asetukset.

Kun varmuuskopiointi on kunnossa, järjestelmä voidaan palauttaa nopeasti myös laitevian jälkeen.

---

# Yhteenveto

Raspberry Pi 4 tarjoaa erinomaisen alustan openHAB-palvelimelle. Se on energiatehokas, riittävän suorituskykyinen ja helposti laajennettava.

Huolellisesti valittu virtalähde, luotettava tallennusratkaisu ja vakaa verkkoyhteys muodostavat perustan kotiautomaatiojärjestelmälle, jonka on tarkoitus toimia häiriöttä ympäri vuorokauden.

Seuraavassa luvussa asennamme Raspberry Pi OS Lite -käyttöjärjestelmän ja valmistelemme Raspberry Pi:n openHAB-palvelimeksi.
