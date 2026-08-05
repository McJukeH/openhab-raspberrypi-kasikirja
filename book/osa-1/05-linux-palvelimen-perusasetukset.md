# Luku 5 – Linux-palvelimen perusasetukset

## Johdanto

Edellisessä luvussa asensimme Raspberry Pi OS Lite -käyttöjärjestelmän Raspberry Pi 4:lle. Tässä luvussa muodostamme ensimmäisen SSH-yhteyden palvelimeen ja teemme tärkeimmät asetukset ennen openHABin asentamista.

Tavoitteena on rakentaa vakaa Linux-palvelin, jonka päälle koko kotiautomaatiojärjestelmä rakennetaan. Huolellisesti tehty perusasennus vähentää ongelmia myöhemmissä vaiheissa ja helpottaa järjestelmän ylläpitoa.

---

# 5.1 Ensimmäinen SSH-yhteys

Kun Raspberry Pi on käynnistynyt ja liitetty kotiverkkoon, voidaan siihen muodostaa SSH-yhteys toiselta tietokoneelta.

Jos käytit edellisessä luvussa suositeltuja asetuksia, yhteys muodostetaan komennolla:

```bash
ssh openhab@openhab-pi.local
```

Jos palvelimen nimi ei toimi, käytä sen IP-osoitetta:

```bash
ssh openhab@192.168.1.100
```

Korvaa IP-osoite oman palvelimesi osoitteella.

Ensimmäisellä kirjautumiskerralla SSH kysyy, luotetaanko palvelimeen:

```text
Are you sure you want to continue connecting (yes/no)?
```

Vastaa:

```text
yes
```

Syötä tämän jälkeen käyttäjän salasana.

Kun kirjautuminen onnistuu, näet Linuxin komentokehotteen.

---

# 5.2 Tarkistetaan järjestelmä

Tarkista ensin käyttöjärjestelmän versio:

```bash
cat /etc/os-release
```

Tulosteesta pitäisi näkyä Raspberry Pi OS:n nimi ja versio.

Tarkista myös käytössä oleva Linux-ydin:

```bash
uname -a
```

Näiden tietojen avulla voidaan myöhemmin helpottaa mahdollista vianetsintää.

---

# 5.3 Päivitetään järjestelmä

Ensimmäinen tehtävä on päivittää kaikki ohjelmistot uusimpiin versioihin.

Päivitä pakettivarastojen tiedot:

```bash
sudo apt update
```

Tämä komento hakee tiedon uusimmista saatavilla olevista ohjelmistopaketeista.

Asenna kaikki saatavilla olevat päivitykset:

```bash
sudo apt full-upgrade -y
```

Vaihtoehto **-y** hyväksyy kysymykset automaattisesti.

Jos Linux-ydin tai tärkeät järjestelmäkirjastot päivittyvät, käynnistä palvelin uudelleen:

```bash
sudo reboot
```

Kirjaudu uudelleen SSH:lla.

---

# 5.4 Asetetaan oikea aikavyöhyke

Tarkista aikavyöhyke:

```bash
timedatectl
```

Jos aikavyöhyke ei ole **Europe/Helsinki**, muuta se:

```bash
sudo timedatectl set-timezone Europe/Helsinki
```

Tarkista samalla, että järjestelmän aika on oikein.

Oikea kellonaika on tärkeä esimerkiksi lokitietojen, automaatiosääntöjen ja ajastusten toiminnan kannalta.

---

# 5.5 Tarkistetaan levytila

Palvelimen levytilan voi tarkistaa komennolla:

```bash
df -h
```

Tarkista erityisesti juuritiedostojärjestelmän käyttöaste.

SSD-levyllä tilaa on yleensä runsaasti, mutta myös microSD-kortilla kannattaa varmistaa, että käyttöjärjestelmälle jää riittävästi vapaata tilaa.

---

# 5.6 Tarkistetaan muistin määrä

Muistin käyttö näkyy komennolla:

```bash
free -h
```

Tuloste kertoo käytettävissä olevan keskusmuistin ja mahdollisen swap-muistin määrän.

---

# 5.7 Tarkistetaan IP-osoite

Nykyinen IP-osoite saadaan komennolla:

```bash
hostname -I
```

Esimerkiksi:

```text
192.168.1.100
```

Kirjoita osoite muistiin.

Seuraavissa luvuissa palvelimeen voidaan muodostaa yhteys joko nimellä tai IP-osoitteella.

---

# 5.8 Tarkistetaan levyjen tunnukset

Jos käytät SSD-levyä, voit tarkistaa sen tunnuksen:

```bash
lsblk
```

Komento näyttää kaikki järjestelmään liitetyt levyt ja niiden osiot.

Tästä on hyötyä myöhemmin varmuuskopiointia ja levyjen hallintaa varten.

---

# 5.9 Sammutetaan palvelin oikein

Linux-palvelinta ei koskaan sammuteta irrottamalla virtajohtoa.

Käytä komentoa:

```bash
sudo shutdown -h now
```

Tai uudelleenkäynnistykseen:

```bash
sudo reboot
```

Näin tiedostojärjestelmä suljetaan turvallisesti.

---

## 5.10 Palvelimen suojaaminen

OpenHAB-palvelin toimii yleensä ympäri vuorokauden vuoden jokaisena päivänä. Tällainen palvelin kannattaa rakentaa alusta alkaen turvalliseksi. Hyvä tietoturva ei synny yhdestä ohjelmasta tai asetuksesta, vaan useista pienistä asioista, jotka yhdessä muodostavat luotettavan kokonaisuuden.

On myös hyvä muistaa, että tietoturva ei tarkoita pelkästään suojausta ulkopuolisia vastaan. Yhtä tärkeää on ehkäistä omia virheitä, huolehtia varmuuskopioista ja pitää järjestelmä helposti ylläpidettävänä.

### Käytä tavallista käyttäjätunnusta

Linuxissa päivittäinen työ tehdään tavallisella käyttäjätunnuksella. Järjestelmän ylläpitotoimet suoritetaan tarvittaessa `sudo`-komennolla.

Esimerkiksi:

```bash
sudo apt update
sudo apt full-upgrade
```

Tämä toimintatapa estää vahinkoja, sillä kaikki komennot eivät automaattisesti saa järjestelmänvalvojan oikeuksia.

Tässä kirjassa käytämme käyttäjätunnusta **openhab**, mutta voit käyttää myös muuta haluamaasi nimeä.

---

### Root-käyttäjää ei käytetä päivittäisessä työssä

Linuxissa on erityinen järjestelmänvalvojan käyttäjä nimeltä **root**. Sillä on rajattomat oikeudet koko järjestelmään.

Root-käyttäjällä työskentelyä kannattaa välttää, koska yksikin virheellinen komento voi aiheuttaa vakavia ongelmia.

Tässä kirjassa kaikki ylläpitotoimet tehdään tavallisella käyttäjällä ja `sudo`-komennolla. Tämä on turvallinen ja yleisesti suositeltu toimintatapa.

---

### Valitse vahva salasana

Palvelimen salasanan tulee olla sellainen, ettei sitä voi helposti arvata.

Hyvä salasana:

* sisältää vähintään 16 merkkiä
* sisältää pieniä ja isoja kirjaimia
* sisältää numeroita
* sisältää erikoismerkkejä
* ei sisällä sanakirjasanoja tai henkilötietoja.

Älä käytä samaa salasanaa useassa eri palvelussa.

Jos yksi palvelu joutuu tietomurron kohteeksi, myös muut samalla salasanalla suojatut palvelut voivat vaarantua.

---

### Päivitä järjestelmä säännöllisesti

Yksi tärkeimmistä tietoturvatoimenpiteistä on käyttöjärjestelmän pitäminen ajan tasalla.

Päivitä järjestelmä säännöllisesti:

```bash
sudo apt update
sudo apt full-upgrade
```

Päivitykset korjaavat tunnettuja ohjelmistovirheitä, parantavat järjestelmän vakautta ja sulkevat havaittuja tietoturva-aukkoja.

---

### Ota automaattiset tietoturvapäivitykset käyttöön

Raspberry Pi OS tukee automaattisia tietoturvapäivityksiä.

Asenna tarvittava paketti:

```bash
sudo apt install unattended-upgrades
```

Tämän jälkeen järjestelmä voi asentaa tärkeimmät tietoturvapäivitykset automaattisesti.

Kotipalvelimessa tämä on yleensä hyvä ratkaisu, sillä palvelin pysyy paremmin ajan tasalla myös silloin, kun sen ylläpitoon ei ehdi paneutua säännöllisesti.

---

### Käytä langallista verkkoyhteyttä

OpenHAB-palvelin kannattaa liittää kotiverkkoon Ethernet-kaapelilla.

Langallinen yhteys tarjoaa useita etuja:

* parempi toimintavarmuus
* pienempi viive
* vähemmän häiriöitä
* ei riippuvuutta langattoman verkon kuuluvuudesta.

Langatonta verkkoa voidaan käyttää antureille, puhelimille ja kannettaville tietokoneille, mutta palvelimelle Ethernet on yleensä paras ratkaisu.

---

### Älä avaa palvelinta internetiin

Moni reititin mahdollistaa porttiohjaukset internetistä kotiverkkoon.

Niitä ei kuitenkaan kannata ottaa käyttöön ilman todellista tarvetta.

OpenHAB toimii normaalisti täysin kotiverkossa ilman internetiin avattuja portteja.

Jos palvelinta halutaan käyttää kodin ulkopuolelta, turvallisempia vaihtoehtoja ovat esimerkiksi:

* VPN-yhteys
* openHAB Cloud
* muu suojattu etäyhteysratkaisu.

Turhia porttiohjauksia kannattaa välttää.

---

### Käytä SSH-yhteyttä vain tarvittaessa

SSH on turvallinen tapa hallita Linux-palvelinta etäyhteydellä.

Kun palvelinta ei tarvitse ylläpitää, SSH-yhteyttä ei tarvitse pitää jatkuvasti avoinna internetiin.

Kotiverkon sisällä SSH on erinomainen ylläpitotyökalu.

---

### Harkitse SSH-avainten käyttöä

SSH mahdollistaa kirjautumisen myös avainparin avulla.

SSH-avainten etuja ovat:

* turvallisempi kirjautuminen
* salasanaa ei tarvitse kirjoittaa jokaisella kirjautumiskerralla
* suoja automaattisia kirjautumisyrityksiä vastaan.

Koska kaikki lukijat eivät ole aiemmin käyttäneet SSH-avaimia, tässä kirjassa käytämme aluksi salasanakirjautumista.

SSH-avainten käyttöönottoon palataan myöhemmässä liitteessä.

---

### Varmuuskopiointi on osa tietoturvaa

Laitteet voivat rikkoutua ja käyttäjät voivat tehdä virheitä.

Siksi tärkeistä asetuksista kannattaa aina olla varmuuskopio.

OpenHAB tarjoaa myöhemmin mahdollisuuden varmuuskopioida koko järjestelmän helposti.

Myös Raspberry Pi OS:n asetuksista kannattaa ottaa säännöllisesti varmuuskopio esimerkiksi toiselle levylle.

---

### Lokitiedostot auttavat ongelmatilanteissa

Linux tallentaa tietoa järjestelmän toiminnasta lokitiedostoihin.

Niiden avulla voidaan selvittää esimerkiksi:

* miksi palvelu ei käynnistynyt
* miksi verkkoyhteys katkesi
* milloin järjestelmä käynnistettiin uudelleen
* mitä virheitä järjestelmässä on havaittu.

Emme vielä perehdy lokien tutkimiseen, mutta myöhemmissä luvuissa palaamme niihin useita kertoja.

---

### Turvallisuus syntyy pienistä asioista

Kotipalvelimen suojaaminen ei yleensä vaadi monimutkaisia ratkaisuja.

Jo seuraavat perusperiaatteet tekevät järjestelmästä huomattavasti turvallisemman:

* käytä tavallista käyttäjätunnusta
* käytä vahvaa salasanaa
* päivitä järjestelmä säännöllisesti
* käytä langallista verkkoyhteyttä
* vältä tarpeettomia porttiohjauksia
* pidä varmuuskopiot ajan tasalla.

Näillä periaatteilla rakennettu palvelin on turvallinen, vakaa ja helppo ylläpitää myös vuosien käytön jälkeen.

---

### Yhteenveto

Tietoturva ei ole yksittäinen toimenpide, vaan jatkuva toimintatapa. Hyvin ylläpidetty Linux-palvelin on turvallinen ilman monimutkaisia lisäratkaisuja, kun perusasiat tehdään huolellisesti.

Seuraavassa luvussa asennamme openHABin tämän valmiiksi päivitetyn ja suojatun Linux-palvelimen päälle.


# 5.11 Yleisimmät ongelmat

## SSH-yhteys katkeaa

Tarkista:

* verkkokaapeli
* palvelimen IP-osoite
* että SSH-palvelu on käynnissä.

---

## Päivitys epäonnistuu

Yleisin syy on puuttuva Internet-yhteys.

Tarkista verkkoyhteys esimerkiksi komennolla:

```bash
ping -c 4 8.8.8.8
```

Jos vastausta ei tule, tarkista verkkokaapeli ja reititin.

---

## Kellonaika on väärä

Varmista, että Raspberry Pi:llä on Internet-yhteys ja että NTP-aikapalvelu on käytössä.

---

# Yhteenveto

Tässä luvussa muodostimme ensimmäisen SSH-yhteyden Raspberry Pi -palvelimeen ja päivitimme käyttöjärjestelmän uusimpaan versioon.

Samalla tarkistimme järjestelmän perustiedot, levytilan, muistin ja verkkoasetukset sekä opettelimme turvallisen tavan käynnistää ja sammuttaa palvelin.

Palvelin on nyt valmis openHABin asentamista varten. Seuraavassa luvussa lisäämme openHABin ohjelmistovaraston, asennamme openHABin ja käynnistämme palvelun ensimmäisen kerran.
