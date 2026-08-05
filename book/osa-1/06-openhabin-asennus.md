
# Luku 6 – openHABin asennus

## Johdanto

Nyt olemme saavuttaneet kirjan ensimmäisen suuren virstanpylvään.

Edellisissä luvuissa olemme rakentaneet Raspberry Pi:stä vakaan Linux-palvelimen. Käyttöjärjestelmä on asennettu, palvelin on päivitetty, verkko toimii ja tärkeimmät tietoturva-asetukset ovat kunnossa.

Vasta tässä vaiheessa aloitamme varsinaisen kotiautomaatiojärjestelmän asentamisen.

Tämä järjestys on tarkoituksellinen.

Monissa Internetistä löytyvissä ohjeissa openHAB asennetaan mahdollisimman nopeasti valmiin järjestelmäkuvan avulla. Se on usein nopein tapa päästä alkuun, mutta samalla moni tärkeä Linux-palvelimen toimintaperiaate jää piiloon.

Tässä kirjassa tavoitteena on ymmärtää, mitä järjestelmässä tapahtuu.

Kun opit asentamaan openHABin puhtaaseen Linux-järjestelmään, opit samalla, kuinka Linux-palveluita asennetaan, päivitetään ja ylläpidetään. Samoja periaatteita hyödynnämme myöhemmin MQTT-palvelimen, InfluxDB:n, Grafanan ja muiden ohjelmistojen kanssa.

---

# 6.1 Mitä openHAB oikeastaan on?

Ennen ensimmäistäkään komentoa on hyvä ymmärtää, mitä olemme asentamassa.

openHAB ei ole yksi yksittäinen ohjelma samalla tavalla kuin tekstinkäsittelyohjelma tai selain.

Se on kokoelma Java-ohjelmia, jotka muodostavat yhdessä palvelun. Linuxissa tällaista jatkuvasti taustalla toimivaa ohjelmaa kutsutaan **palveluksi** (*service*).

Kun openHAB on käynnissä, se:

* vastaanottaa tietoa antureilta
* ohjaa laitteita
* suorittaa automaatiosääntöjä
* tallentaa tietoa
* tarjoaa selainkäyttöliittymän
* kommunikoi muiden ohjelmistojen kanssa.

Kaikki tämä tapahtuu taustalla ilman, että käyttäjän tarvitsee kirjautua palvelimelle.

Siksi openHAB käynnistyy automaattisesti aina, kun Raspberry Pi käynnistyy.

---

# 6.2 Miksi openHAB asennetaan ohjelmistovarastosta?

Linux-järjestelmissä ohjelmia ei yleensä ladata satunnaisilta verkkosivuilta.

Sen sijaan käyttöjärjestelmä käyttää keskitettyjä ohjelmistovarastoja eli **pakettivarastoja** (*repositories*).

Ajattele ohjelmistovarastoa kirjastona.

Sen sijaan, että etsisit kirjan internetistä, menet kirjastoon, jossa kirjat ovat järjestyksessä, tarkistettuja ja helposti päivitettäviä.

Sama ajatus toimii Linuxissa.

Kun ohjelma on asennettu ohjelmistovarastosta:

* sen aitous voidaan tarkistaa
* päivitykset löytyvät automaattisesti
* asennus onnistuu yhdellä komennolla
* poistaminen onnistuu hallitusti
* riippuvuudet asennetaan automaattisesti.

Tästä syystä myös openHAB suositellaan asennettavaksi omasta virallisesta APT-ohjelmistovarastostaan eikä lataamalla yksittäisiä tiedostoja käsin.

---

# 6.3 Java – openHABin moottori

openHAB on kirjoitettu Java-ohjelmointikielellä.

Java-ohjelmaa ei suoriteta suoraan käyttöjärjestelmässä, vaan sen ja käyttöjärjestelmän välissä toimii Java Virtual Machine eli JVM.

JVM voidaan ajatella eräänlaisena tulkkina, joka suorittaa Java-ohjelmaa käyttöjärjestelmästä riippumatta.

Juuri tämän ansiosta sama openHAB toimii:

* Raspberry Pi:ssä
* Linux-palvelimessa
* Windowsissa
* macOS:ssa.

Kirjoitushetkellä openHAB 5 käyttää Java 21 -ympäristöä. Siksi on tärkeää varmistaa, että palvelimella on käytettävissä oikea Java-versio.

Tarkista Java-komennon toiminta:

```bash
java -version
```

Jos Java on jo asennettu, näet esimerkiksi seuraavan kaltaisen tulosteen:

```text
openjdk version "21.x.x"
OpenJDK Runtime Environment
OpenJDK 64-Bit Server VM
```

Jos komentoa ei löydy tai Java-versio on liian vanha, asennamme oikean version ennen openHABin asentamista.

---

# 6.4 Miksi tarkistamme Java-version?

Moni ohje internetissä kehottaa vain suorittamaan joukon komentoja.

Tässä kirjassa pysähdymme hetkeksi miettimään, miksi tämä vaihe tehdään.

Jos Java-versio ei ole yhteensopiva openHABin kanssa, palvelu ei käynnisty oikein tai voi toimia virheellisesti.

Siksi Java-version tarkistaminen ennen asennusta on huomattavasti helpompaa kuin ongelmien selvittäminen jälkikäteen.

Tämä on hyvä esimerkki yleisestä Linux-palvelinten ylläpitoperiaatteesta:

**Tarkista ympäristö ennen kuin asennat uuden ohjelmiston.**

Samaa toimintatapaa käytämme myöhemmin myös MQTT:n, InfluxDB:n ja Grafanan yhteydessä.


Aloitetaan:

# Luku 6 – openHABin asennus

## Johdanto

Nyt olemme saavuttaneet kirjan ensimmäisen suuren virstanpylvään.

Edellisissä luvuissa Raspberry Pi:stä rakennettiin vakaa Linux-palvelin. Palvelimelle asennettiin 64-bittinen Raspberry Pi OS Lite, järjestelmä päivitettiin, verkkoyhteys tarkistettiin ja palvelimen suojaamisen perusasiat käytiin läpi.

Vasta nyt asennamme varsinaisen kotiautomaatiojärjestelmän.

Tämä järjestys on tarkoituksellinen. openHAB ei ole käyttöjärjestelmä, vaan Linux-palvelimessa toimiva sovelluspalvelu. Jos palvelimen käyttöjärjestelmä, verkko tai ylläpito eivät ole kunnossa, myöhemmin ilmenevien ongelmien syytä on vaikea paikantaa.

Tässä luvussa openHAB asennetaan sen virallisesta APT-ohjelmistovarastosta. Valmiin openHABian-järjestelmäkuvan sijasta teemme asennuksen itse, jotta samalla opimme:

* miten Linuxin ohjelmistovarasto toimii
* miten paketin aitous tarkistetaan
* miten Java-ohjelma toimii Linuxissa
* miten systemd-palvelu käynnistetään
* miten palvelun tila tarkistetaan
* miten lokitietoja tutkitaan
* miten openHABin selainkäyttöliittymä avataan.

Samoja taitoja tarvitaan myöhemmin, kun palvelimelle asennetaan esimerkiksi MQTT-välittäjä, InfluxDB ja Grafana.

---

## 6.1 Mitä openHAB oikeastaan on?

openHAB on avoimen lähdekoodin kotiautomaatioalusta. Sen tehtävänä on yhdistää eri valmistajien laitteet, anturit ja verkkopalvelut yhdeksi kokonaisuudeksi.

Kun openHAB on käynnissä, se voi esimerkiksi:

* vastaanottaa lämpötila- ja kosteustietoja
* seurata sähkön tuntihintoja
* ohjata lämmitystä
* välittää MQTT-viestejä
* suorittaa automaatiosääntöjä
* näyttää mittaustietoja käyttöliittymässä
* tallentaa historiatietoja
* lähettää ilmoituksia.

openHAB toimii Linuxissa taustapalveluna. Taustapalvelusta käytetään englanninkielistä nimitystä *service*.

Palvelun ei tarvitse näkyä tietokoneen näytöllä. Se käynnistyy palvelimen mukana, toimii jatkuvasti taustalla ja vastaa verkosta tuleviin pyyntöihin.

Tämän vuoksi Raspberry Pi:hin ei tarvita työpöytäympäristöä, näyttöä, näppäimistöä tai hiirtä. Palvelinta hallitaan SSH-yhteydellä ja openHABia tavallisella verkkoselaimella.

---

## 6.2 Tässä kirjassa käytettävä asennustapa

openHAB voidaan asentaa Linuxiin usealla tavalla:

1. openHABian-järjestelmän avulla
2. Linuxin ohjelmistovarastosta
3. käsin ladattavasta pakettitiedostosta
4. Docker-konttiin.

Tässä kirjassa käytämme openHABin virallista APT-ohjelmistovarastoa.

APT on Debianiin perustuvien Linux-järjestelmien paketinhallintajärjestelmä. Myös Raspberry Pi OS perustuu Debianiin ja käyttää APT-paketinhallintaa.

APT-asennuksen etuja ovat:

* ohjelman alkuperä voidaan tarkistaa
* tarvittavat riippuvuudet asennetaan automaattisesti
* tiedostot sijoitetaan Linuxin vakiintuneisiin hakemistoihin
* openHABista luodaan automaattisesti systemd-palvelu
* päivityksiä voidaan hallita tavallisilla APT-komennoilla
* ohjelmisto voidaan myöhemmin poistaa hallitusti.

openHABin virallinen dokumentaatio suosittelee pakettivarastoa Linux-asennuksissa, joissa käytetään esimerkiksi Debiania tai Ubuntua. Uusille käyttäjille suositellaan vakaata julkaisukanavaa.

---

## 6.3 Asennuksen vaiheet

Tässä luvussa etenemme seuraavassa järjestyksessä:

1. tarkistamme käyttöjärjestelmän arkkitehtuurin
2. tarkistamme Java-version
3. asennamme Java 21:n tarvittaessa
4. asennamme ohjelmistovaraston lisäämisessä tarvittavat työkalut
5. lataamme openHABin allekirjoitusavaimen
6. lisäämme vakaan openHAB-ohjelmistovaraston
7. päivitämme APT:n pakettiluettelon
8. tarkistamme, että openHAB-paketti löytyy
9. asennamme openHABin
10. käynnistämme palvelun
11. otamme automaattisen käynnistyksen käyttöön
12. tarkistamme palvelun tilan ja lokit
13. avaamme käyttöliittymän selaimessa
14. testaamme käynnistymisen uudelleenkäynnistyksen jälkeen.

Jokainen vaihe tehdään samalla tavalla:

* **Mitä tehdään?**
* **Komento**
* **Mitä komento tekee?**
* **Miten onnistuminen tarkistetaan?**

Älä kirjoita kaikkia tämän luvun komentoja kerralla yhtenä pitkänä komentolistana. Suorita yksi vaihe, tarkista tulos ja siirry vasta sitten seuraavaan vaiheeseen.

Jos jokin vaihe epäonnistuu, virhe on helpompi löytää, kun tiedetään tarkasti, minkä komennon jälkeen ongelma syntyi.

---

# 6.4 Tarkistetaan käyttöjärjestelmän arkkitehtuuri

openHAB 5 edellyttää 64-bittistä Java 21 -ympäristöä. Tämän vuoksi myös käyttöjärjestelmän on oltava 64-bittinen.

## Mitä tehdään?

Tarkistamme, että Raspberry Pi OS toimii 64-bittisenä.

## Komento

```bash
uname -m
```

## Mitä komento tekee?

`uname` näyttää tietoja käytössä olevasta Linux-järjestelmästä.

Valitsin:

```text
-m
```

pyytää komentoa näyttämään tietokoneen laitearkkitehtuurin.

64-bittisessä Raspberry Pi OS -järjestelmässä tulos on tavallisesti:

```text
aarch64
```

Nimi `aarch64` tarkoittaa ARM-suorittimien 64-bittistä arkkitehtuuria.

Jos tulos olisi esimerkiksi:

```text
armv7l
```

käyttöjärjestelmä olisi 32-bittinen eikä se soveltuisi openHAB 5:n nykyiseen asennukseen.

## Miten onnistuminen tarkistetaan?

Komennon tulee palauttaa:

```text
aarch64
```

Voimme tarkistaa saman asian myös Debianin paketinhallinnan näkökulmasta.

## Komento

```bash
dpkg --print-architecture
```

## Mitä komento tekee?

`dpkg` on Debian-järjestelmän pakettien käsittelyyn kuuluva työkalu.

Valitsin:

```text
--print-architecture
```

näyttää arkkitehtuurin, jota APT ja `dpkg` käyttävät ohjelmistopakettien valinnassa.

64-bittisessä ARM-järjestelmässä tulos on:

```text
arm64
```

`aarch64` ja `arm64` tarkoittavat tässä käytännössä samaa 64-bittistä ARM-arkkitehtuuria. Eri ohjelmat käyttävät siitä vain eri nimeä.

## Miten onnistuminen tarkistetaan?

Tulosten tulee olla:

```text
uname -m
aarch64
```

ja:

```text
dpkg --print-architecture
arm64
```

Jos näin on, järjestelmän arkkitehtuuri täyttää openHABin vaatimukset.

---

# 6.5 Java – openHABin suoritusympäristö

openHAB on kirjoitettu Java-ohjelmointikielellä.

Java-ohjelmaa ei suoriteta suoraan Raspberry Pi:n prosessorissa, vaan ohjelman ja käyttöjärjestelmän välissä toimii Java Virtual Machine eli JVM.

JVM voidaan ajatella suoritusympäristöksi, joka:

* lataa Java-ohjelman
* varaa sille muistia
* suorittaa ohjelmakoodia
* huolehtii osasta muistinhallintaa
* välittää ohjelman pyynnöt käyttöjärjestelmälle.

Tämän ansiosta sama Java-ohjelma voidaan suorittaa useilla käyttöjärjestelmillä ja suoritinarkkitehtuureilla.

openHAB 5 tarvitsee 64-bittisen Java 21 -ympäristön. Virallinen dokumentaatio suosittelee ensisijaisesti Linux-jakelun mukana toimitettavaa OpenJDK-pakettia. Jos Java 21:tä ei ole jakelun ohjelmistovarastossa, vaihtoehdoksi suositellaan Eclipse Temurinia.

---

## 6.5.1 Tarkistetaan, onko Java jo asennettu

## Mitä tehdään?

Tarkistamme, löytyykö palvelimelta Java ja mikä versio siitä on käytössä.

## Komento

```bash
java -version
```

## Mitä komento tekee?

Komento käynnistää järjestelmän oletusarvoisen Java-suoritusympäristön ja pyytää sitä näyttämään versionsa.

Huomaa, että Java käyttää tässä komennossa yhtä yhdysmerkkiä:

```text
-version
```

Tuloste saattaa alkaa esimerkiksi näin:

```text
openjdk version "21.0.x"
```

Tulosteen lopussa pitäisi näkyä myös maininta 64-bittisestä virtuaalikoneesta:

```text
OpenJDK 64-Bit Server VM
```

Tarkat aliversion numerot muuttuvat tietoturva- ja ylläpitopäivitysten mukana. Olennaista ei ole esimerkiksi se, onko versio `21.0.7` vai jokin uudempi Java 21:n korjausversio. Olennaista on pääversion numero `21` sekä 64-bittisyys.

## Miten onnistuminen tarkistetaan?

Java täyttää openHAB 5:n vaatimukset, kun tulosteessa näkyvät molemmat seuraavat asiat:

```text
version "21
```

ja:

```text
64-Bit Server VM
```

Jos saat virheilmoituksen:

```text
java: command not found
```

Javaa ei ole asennettu.

Jos version alussa näkyy esimerkiksi `17`, käytössä on openHAB 5:lle liian vanha Java-versio.

Siirry tällöin seuraavaan vaiheeseen.

---

## 6.5.2 Tarkistetaan Java 21 -paketin saatavuus

## Mitä tehdään?

Ennen asennusta tarkistamme, löytyykö Java 21 Raspberry Pi OS:n ohjelmistovarastosta.

## Komento

```bash
apt-cache policy openjdk-21-jdk
```

## Mitä komento tekee?

`apt-cache` näyttää APT:n pakettiluetteloihin tallennettuja tietoja.

`policy` näyttää muun muassa:

* onko paketti saatavilla
* mikä versio olisi asennettavissa
* onko jokin versio jo asennettu
* mistä ohjelmistovarastosta paketti tulee.

Paketin nimi on:

```text
openjdk-21-jdk
```

Nimen osat tarkoittavat:

* `openjdk` – avoimen lähdekoodin Java-toteutus
* `21` – Java-pääversio
* `jdk` – Java Development Kit.

JDK sisältää Java-ohjelmien suorittamiseen tarvittavan ympäristön sekä kehitystyökaluja. openHABille tärkein osa on Java-suoritusympäristö.

## Miten onnistuminen tarkistetaan?

Jos paketti on saatavilla, tulosteessa näkyy esimerkiksi:

```text
Candidate: 21...
```

Tarkka versionumero voi olla erilainen.

Jos kohdassa `Candidate` lukee:

```text
(none)
```

pakettia ei löydy tällä hetkellä käytössä olevista ohjelmistovarastoista. Tarkista silloin ensin:

```bash
sudo apt update
```

ja suorita `apt-cache policy` uudelleen.

---

## 6.5.3 Asennetaan Java 21 tarvittaessa

Jos komento `java -version` näytti jo 64-bittisen Java 21:n, tätä vaihetta ei tarvitse suorittaa uudelleen.

## Mitä tehdään?

Asennamme Raspberry Pi OS:n ohjelmistovarastosta OpenJDK 21 -paketin.

## Komento

```bash
sudo apt install openjdk-21-jdk
```

## Mitä komento tekee?

Komennon osat ovat:

```text
sudo
```

Suorittaa komennon järjestelmänvalvojan oikeuksilla.

```text
apt
```

Käynnistää Debianin ja Raspberry Pi OS:n paketinhallinnan.

```text
install
```

Pyytää APT:ta asentamaan nimetyn paketin.

```text
openjdk-21-jdk
```

On asennettavan Java 21 -paketin nimi.

APT näyttää ennen asennusta:

* asennettavat paketit
* mahdolliset lisäpaketit
* ladattavan tietomäärän
* asennuksen jälkeen tarvittavan levytilan.

APT saattaa kysyä:

```text
Do you want to continue? [Y/n]
```

Hyväksy asennus painamalla `Enter` tai kirjoittamalla:

```text
y
```

ja painamalla `Enter`.

## Miten onnistuminen tarkistetaan?

Suorita asennuksen jälkeen uudelleen:

```bash
java -version
```

Tulosteessa tulee näkyä Java 21 ja 64-bittinen virtuaalikone.

Voit tarkistaa myös Java-ohjelman sijainnin:

```bash
which java
```

Tavallinen tulos on:

```text
/usr/bin/java
```

Komento `which` näyttää sen suoritettavan tiedoston, joka käynnistyy, kun kirjoitat komentoriville `java`.

---

# 6.6 Asennetaan ohjelmistovarastoa varten tarvittavat työkalut

openHABin ohjelmistovaraston lisäämisessä tarvitaan kaksi työkalua:

* `curl`
* `gpg`.

`curl` lataa allekirjoitusavaimen openHABin palvelimelta.

`gpg` muuntaa avaimen APT:n käyttämään binääriseen avainrengasmuotoon.

## Mitä tehdään?

Asennamme työkalut, joiden avulla openHABin allekirjoitusavain voidaan ladata ja käsitellä.

## Komento

```bash
sudo apt install curl gnupg
```

## Mitä komento tekee?

APT asentaa kaksi pakettia:

```text
curl
```

on komentorivityökalu verkkosisällön lataamiseen.

```text
gnupg
```

sisältää GnuPG-työkalut, joilla voidaan käsitellä digitaalisia allekirjoituksia ja salausavaimia.

Jos paketit ovat jo asennettuina, APT ei asenna niitä turhaan uudelleen. Se ilmoittaa niiden olevan jo uusimmassa versiossa.

## Miten onnistuminen tarkistetaan?

Tarkista `curl`:

```bash
curl --version
```

Tarkista GPG:

```bash
gpg --version
```

Molempien komentojen tulee näyttää ohjelman versiotiedot virheilmoituksen sijasta.

---

# 6.7 Mikä on ohjelmistovaraston allekirjoitusavain?

Linuxin ohjelmistovaraston käyttäminen ei tarkoita vain tiedostojen lataamista internetistä. Paketinhallinnan pitää myös pystyä tarkistamaan, että ladatut paketit ovat oikeasta lähteestä eikä niitä ole muutettu matkalla.

Tätä varten käytetään digitaalista allekirjoitusta.

openHAB-projekti allekirjoittaa ohjelmistovarastonsa tiedot omalla yksityisellä avaimellaan. Palvelimelle tallennetaan allekirjoituksen tarkistamiseen tarkoitettu julkinen avain.

Kun APT myöhemmin hakee openHABin pakettiluetteloita, se tarkistaa allekirjoituksen tämän julkisen avaimen avulla.

Julkisella avaimella ei voi allekirjoittaa väärennettyjä paketteja. Sillä voidaan ainoastaan tarkistaa openHAB-projektin tekemä allekirjoitus.

---

## 6.7.1 Ladataan openHABin allekirjoitusavain

## Mitä tehdään?

Lataamme openHABin virallisen julkisen allekirjoitusavaimen ja muutamme sen APT:n käyttämään muotoon.

## Komento

```bash
curl -fsSL "https://openhab.jfrog.io/artifactory/api/gpg/key/public" \
  | gpg --dearmor > openhab.gpg
```

Komennon voi kirjoittaa myös yhdelle riville:

```bash
curl -fsSL "https://openhab.jfrog.io/artifactory/api/gpg/key/public" | gpg --dearmor > openhab.gpg
```

## Mitä komento tekee?

Komennossa yhdistetään useita toimintoja.

Ensimmäinen osa:

```bash
curl -fsSL "https://openhab.jfrog.io/artifactory/api/gpg/key/public"
```

lataa avaimen openHABin käyttämästä JFrog-palvelusta.

`curl`-valitsimet tarkoittavat:

* `-f` – komento epäonnistuu, jos palvelin palauttaa HTTP-virheen
* `-s` – hiljainen tila
* `-S` – näyttää virheilmoituksen hiljaisesta tilasta huolimatta
* `-L` – seuraa mahdollista uudelleenohjausta.

Pystyviiva:

```text
|
```

on Linuxin putki. Se ohjaa ensimmäisen komennon tulosteen suoraan seuraavan komennon syötteeksi.

Seuraava osa:

```bash
gpg --dearmor
```

muuntaa tekstimuotoisen GPG-avaimen binääriseen avainrengasmuotoon.

Lopuksi:

```text
> openhab.gpg
```

ohjaa muunnetun avaimen nykyiseen hakemistoon tiedostoksi `openhab.gpg`.

Komento ei vielä siirrä avainta järjestelmän hakemistoon. Se luo sen ensin tavallisen käyttäjän kotihakemistoon, jossa kirjoitusoikeudet ovat valmiiksi kunnossa.

## Miten onnistuminen tarkistetaan?

Tarkista, että tiedosto syntyi:

```bash
ls -l openhab.gpg
```

Tulosteessa pitäisi näkyä tiedosto, jonka koko on suurempi kuin nolla tavua.

Tarkempi tarkistus voidaan tehdä komennolla:

```bash
file openhab.gpg
```

Tulosteen pitäisi tunnistaa tiedosto GPG-avaimeksi tai OpenPGP-avaimeksi.

Voimme myös tarkistaa, ettei tiedosto ole tyhjä:

```bash
test -s openhab.gpg && echo "Avain ladattiin onnistuneesti."
```

Jos tiedosto on olemassa ja sen koko on suurempi kuin nolla, tulostuu:

```text
Avain ladattiin onnistuneesti.
```

---

## 6.7.2 Luodaan avainrengashakemisto

## Mitä tehdään?

Varmistamme, että järjestelmässä on hakemisto kolmansien osapuolten allekirjoitusavaimille.

## Komento

```bash
sudo mkdir -p /usr/share/keyrings
```

## Mitä komento tekee?

`mkdir` luo hakemiston.

Valitsin:

```text
-p
```

tarkoittaa, ettei komento anna virhettä, vaikka hakemisto olisi jo olemassa. Se luo tarvittaessa myös puuttuvat ylähakemistot.

Hakemisto:

```text
/usr/share/keyrings
```

on järjestelmän yhteiseen käyttöön tarkoitettu sijainti pakettivarastojen avainrenkaille.

## Miten onnistuminen tarkistetaan?

Suorita:

```bash
ls -ld /usr/share/keyrings
```

Tulosteessa tulee näkyä hakemisto `/usr/share/keyrings`.

Rivin ensimmäisen merkin tulee olla:

```text
d
```

Se kertoo, että kyseessä on hakemisto.

---

## 6.7.3 Siirretään avain järjestelmän avainrengashakemistoon

## Mitä tehdään?

Siirrämme juuri luodun `openhab.gpg`-tiedoston järjestelmän avainrengashakemistoon.

## Komento

```bash
sudo mv openhab.gpg /usr/share/keyrings/openhab.gpg
```

## Mitä komento tekee?

`mv` siirtää tai nimeää tiedoston uudelleen.

Tässä tapauksessa lähdetiedosto:

```text
openhab.gpg
```

siirretään kohteeseen:

```text
/usr/share/keyrings/openhab.gpg
```

Koska kohdehakemisto kuuluu järjestelmälle, siirtoon tarvitaan `sudo`-oikeudet.

## Miten onnistuminen tarkistetaan?

Suorita:

```bash
ls -l /usr/share/keyrings/openhab.gpg
```

Tiedoston tulee näkyä uudessa sijainnissa.

Alkuperäisessä hakemistossa tiedostoa ei enää pitäisi olla:

```bash
ls -l openhab.gpg
```

Tämä komento ilmoittaa tavallisesti, ettei tiedostoa löydy. Se on tässä tapauksessa normaalia, koska tiedosto siirrettiin.

---

## 6.7.4 Asetetaan avaimelle turvalliset lukuoikeudet

## Mitä tehdään?

Asetamme avaintiedostolle oikeudet, joiden avulla järjestelmänvalvoja voi muokata sitä ja muut käyttäjät voivat lukea sitä.

## Komento

```bash
sudo chmod u=rw,g=r,o=r /usr/share/keyrings/openhab.gpg
```

## Mitä komento tekee?

`chmod` muuttaa tiedoston käyttöoikeuksia.

Määritys:

```text
u=rw
```

antaa tiedoston omistajalle luku- ja kirjoitusoikeuden.

Määritys:

```text
g=r
```

antaa tiedoston ryhmälle lukuoikeuden.

Määritys:

```text
o=r
```

antaa muille käyttäjille lukuoikeuden.

Avainta pitää voida lukea, jotta APT pystyy tarkistamaan ohjelmistovaraston allekirjoituksen. Tavallisten käyttäjien ei kuitenkaan tarvitse voida muuttaa sitä.

## Miten onnistuminen tarkistetaan?

Suorita:

```bash
ls -l /usr/share/keyrings/openhab.gpg
```

Oikeuksien pitäisi näkyä rivin alussa suunnilleen näin:

```text
-rw-r--r--
```

Se tarkoittaa:

* omistaja: luku ja kirjoitus
* ryhmä: luku
* muut: luku.

openHABin virallinen Linux-asennusohje käyttää samaa avaimen lataus-, siirto- ja käyttöoikeusmenettelyä.

---

# 6.8 Lisätään openHABin vakaa ohjelmistovarasto

openHAB tarjoaa kolme tavallista julkaisukanavaa:

* `stable` – vakaa virallinen julkaisu
* `testing` – testausversiot ja julkaisuehdokkaat
* `unstable` – usein päivittyvät kehitysversiot.

Kotiautomaatiopalvelimessa toimintavarmuus on tärkeämpi kuin uusimpien ominaisuuksien kokeileminen. Tässä kirjassa käytämme siksi vakaata `stable`-kanavaa.

Testaus- tai kehitysversioiden käyttäminen tuotantokäytössä voi aiheuttaa tarpeettomia muutoksia ja yhteensopivuusongelmia.

---

## 6.8.1 Kirjoitetaan ohjelmistovaraston osoite APT:n asetuksiin

## Mitä tehdään?

Luomme APT:lle asetustiedoston, joka kertoo:

* mistä openHAB-paketit ladataan
* mitä julkaisukanavaa käytetään
* millä avaimella pakettivaraston allekirjoitus tarkistetaan.

## Komento

```bash
echo 'deb [signed-by=/usr/share/keyrings/openhab.gpg] https://openhab.jfrog.io/artifactory/openhab-linuxpkg stable main' \
  | sudo tee /etc/apt/sources.list.d/openhab.list
```

Komennon voi kirjoittaa yhdelle riville:

```bash
echo 'deb [signed-by=/usr/share/keyrings/openhab.gpg] https://openhab.jfrog.io/artifactory/openhab-linuxpkg stable main' | sudo tee /etc/apt/sources.list.d/openhab.list
```

## Mitä komento tekee?

`echo` tulostaa lainausmerkkien sisällä olevan tekstin.

Ohjelmistovaraston määrittely alkaa sanalla:

```text
deb
```

Se kertoo, että kyseessä on Debian-paketteja sisältävä ohjelmistovarasto.

Määritys:

```text
signed-by=/usr/share/keyrings/openhab.gpg
```

kertoo APT:lle, että juuri tämän varaston allekirjoitukset tarkistetaan openHABin avaimella.

Osoite:

```text
https://openhab.jfrog.io/artifactory/openhab-linuxpkg
```

on openHABin Linux-pakettivaraston osoite.

Sana:

```text
stable
```

valitsee vakaan julkaisukanavan.

Sana:

```text
main
```

valitsee varaston pääkomponentin.

Putki välittää rivin `sudo tee` -komennolle.

`tee` kirjoittaa saamansa tekstin tiedostoon:

```text
/etc/apt/sources.list.d/openhab.list
```

Tässä käytetään `tee`-komentoa tavallisen `>`-ohjauksen sijasta, koska kohdetiedoston kirjoittaminen vaatii järjestelmänvalvojan oikeudet.

Komento:

```bash
sudo echo ... > /etc/apt/sources.list.d/openhab.list
```

ei toimisi luotettavasti tarkoitetulla tavalla, koska komentotulkki käsittelisi `>`-ohjauksen tavallisen käyttäjän oikeuksilla ennen `sudo`-komennon suorittamista.

## Miten onnistuminen tarkistetaan?

Näytä tiedoston sisältö:

```bash
cat /etc/apt/sources.list.d/openhab.list
```

Tuloksen tulee olla täsmälleen:

```text
deb [signed-by=/usr/share/keyrings/openhab.gpg] https://openhab.jfrog.io/artifactory/openhab-linuxpkg stable main
```

Virallisessa ohjeessa vakaa openHAB-varasto lisätään juuri tällä määrityksellä.

---

# 6.9 Päivitetään APT:n pakettiluettelo

Ohjelmistovaraston lisääminen ei vielä asenna mitään.

APT ei myöskään automaattisesti tiedä, mitä paketteja uudessa varastossa on. Sen pitää ensin ladata varaston pakettiluettelo.

## Mitä tehdään?

Pyydämme APT:ta hakemaan päivitetyt pakettiluettelot kaikista määritellyistä ohjelmistovarastoista.

## Komento

```bash
sudo apt update
```

## Mitä komento tekee?

`apt update`:

* lukee APT:n ohjelmistovarastojen asetukset
* ottaa mukaan juuri lisätyn openHAB-varaston
* muodostaa HTTPS-yhteyden varastoihin
* lataa pakettien luettelot
* tarkistaa digitaalisen allekirjoituksen
* tallentaa tiedot paikalliseen pakettitietokantaan.

Tämä komento ei vielä päivitä eikä asenna ohjelmia. Se päivittää vain APT:n tiedon siitä, mitä ohjelmistoversioita on saatavilla.

Tulosteessa pitäisi näkyä openHABin JFrog-varaston osoite.

## Miten onnistuminen tarkistetaan?

Komennon pitää päättyä ilman virheilmoituksia.

Erityisesti tulosteessa ei saa näkyä esimerkiksi:

```text
NO_PUBKEY
```

```text
The repository is not signed
```

tai:

```text
Failed to fetch
```

Voit tarkistaa komennon paluuarvon heti sen suorittamisen jälkeen:

```bash
echo $?
```

Tulos:

```text
0
```

tarkoittaa, että edellinen komento onnistui.

Muu luku tarkoittaa, että komennon suorittamisessa tapahtui virhe.

---

# 6.10 Tarkistetaan, että openHAB-paketti löytyy

Ennen asennusta varmistamme, että APT todella löytää openHABin oikeasta ohjelmistovarastosta.

## Mitä tehdään?

Tarkistamme openHAB-paketin saatavuuden, version ja lähteen.

## Komento

```bash
apt-cache policy openhab
```

## Mitä komento tekee?

Komento näyttää openHAB-paketista:

* asennetun version
* asennettavaksi tarjottavan version
* saatavilla olevat versiot
* ohjelmistovaraston, josta versio tulee.

Koska openHABia ei ole vielä asennettu, tulosteessa näkyy tavallisesti:

```text
Installed: (none)
```

Kohdassa:

```text
Candidate:
```

pitäisi näkyä jokin openHABin vakaa versionumero.

Tarkka numero riippuu siitä, mikä vakaa openHAB-versio on asennushetkellä julkaistu.

## Miten onnistuminen tarkistetaan?

Tarkista kolme asiaa:

1. `Candidate`-kohdassa ei lue `(none)`.
2. Version lähteenä näkyy openHABin JFrog-varasto.
3. Lähdeviitteessä tai pakettiluettelossa näkyy `stable`.

Voit näyttää kaikki saatavilla olevat versiot myös komennolla:

```bash
apt list -a openhab
```

Älä kuitenkaan valitse testing- tai snapshot-versiota tätä kirjaa seuratessasi.

---

# 6.11 Asennetaan openHAB

Nyt palvelimen arkkitehtuuri on tarkistettu, Java 21 toimii, allekirjoitusavain on tallennettu ja vakaa ohjelmistovarasto on lisätty.

Varsinainen openHAB-asennus voidaan aloittaa.

## Mitä tehdään?

Asennamme APT:n avulla uusimman vakaassa ohjelmistovarastossa olevan openHAB-version.

## Komento

```bash
sudo apt install openhab
```

## Mitä komento tekee?

APT:

1. tarkistaa paketin riippuvuudet
2. lataa openHAB-paketin
3. tarkistaa paketin allekirjoituksen
4. purkaa ohjelmistotiedostot
5. luo tarvittavat hakemistot
6. luo rajoitetun `openhab`-palvelukäyttäjän
7. asentaa systemd-palvelun määrittelyn
8. suorittaa paketin asennukseen kuuluvat asetustoimet.

Asennuksen aikana APT saattaa näyttää vahvistuskysymyksen:

```text
Do you want to continue? [Y/n]
```

Hyväksy painamalla `Enter`.

### openhab-käyttäjä ei ole tavallinen kirjautumiskäyttäjä

APT-asennus luo järjestelmään palvelukäyttäjän nimeltä:

```text
openhab
```

Tämä ei ole sama asia kuin kirjan ylläpitokäyttäjä, vaikka ylläpitokäyttäjän nimeksi olisi aiemmin valittu jokin samankaltainen nimi.

Palvelukäyttäjän tarkoitus on suorittaa openHAB rajoitetuilla oikeuksilla. openHAB ei siis toimi `root`-käyttäjänä.

Tämä vähentää vahinkoja, joita ohjelmistovirhe tai väärä asetus voisi aiheuttaa koko käyttöjärjestelmälle.

## Miten onnistuminen tarkistetaan?

APT:n tulee päättää asennus ilman virheilmoitusta.

Tarkista asennettu paketti:

```bash
dpkg -l openhab
```

Onnistuneessa asennuksessa rivin alussa näkyy:

```text
ii
```

Se tarkoittaa, että paketti on asennettu ja määritetty.

Voit tarkistaa version:

```bash
dpkg-query -W -f='${Version}\n' openhab
```

Komento tulostaa asennetun openHAB-paketin version.

---

# 6.12 Tarvitaanko openhab-addons-pakettia?

openHAB voi ladata lisäosat internetistä silloin, kun ne asennetaan MainUI-käyttöliittymässä.

Tavallisessa internetiin yhdistetyssä kotipalvelimessa erillistä `openhab-addons`-pakettia ei yleensä tarvitse asentaa.

Paketti on hyödyllinen lähinnä silloin, kun:

* palvelin aiotaan irrottaa internetistä
* kaikki viralliset lisäosat halutaan saataville paikallisesti
* lisäosia pitää pystyä asentamaan ilman verkkoyhteyttä.

Virallinen dokumentaatio suosittelee `openhab-addons`-pakettia erityisesti järjestelmiin, jotka aiotaan irrottaa internetistä.

Tässä kirjassa emme asenna pakettia tässä vaiheessa. Asennamme myöhemmin vain ne lisäosat, joita järjestelmä todella tarvitsee.

Näin:

* levytilaa säästyy
* järjestelmän sisältö pysyy selkeänä
* lukija oppii, mihin tarkoitukseen kukin lisäosa asennetaan.

---

# 6.13 openHABin hakemistot

APT-asennus sijoittaa openHABin tiedostot useaan Linuxin vakiintuneeseen hakemistoon.

Tämä voi tuntua aluksi monimutkaisemmalta kuin yhden ohjelmahakemiston käyttäminen, mutta jako on tarkoituksellinen.

Tärkeimmät hakemistot ovat:

| Tarkoitus                            | Hakemisto                   |
| ------------------------------------ | --------------------------- |
| Ohjelman varsinaiset tiedostot       | `/usr/share/openhab`        |
| Käyttäjän asetustiedostot            | `/etc/openhab`              |
| openHABin muuttuvat tiedot           | `/var/lib/openhab`          |
| Lokitiedostot                        | `/var/log/openhab`          |
| Lisäosien käsin lisättävät tiedostot | `/usr/share/openhab/addons` |

Hakemistojen tehtävät ovat erilaiset.

### `/usr/share/openhab`

Sisältää openHABin varsinaisen ohjelmiston ja suoritusympäristön tiedostoja.

Näitä tiedostoja ei tavallisesti muokata käsin.

### `/etc/openhab`

Sisältää käyttäjän tekstimuotoisia asetuksia.

Myöhemmissä luvuissa tähän hakemistoon voidaan luoda esimerkiksi:

* Things-määrityksiä
* Items-määrityksiä
* sääntöjä
* skriptejä
* palveluasetuksia.

MainUI:lla tehtävä määritys tallennetaan kuitenkin pääosin openHABin tietokantaan eikä suoraan näihin tekstitiedostoihin.

### `/var/lib/openhab`

Sisältää openHABin käytön aikana muuttuvia tietoja, kuten sisäisen JSONDB-tietokannan ja välimuistitietoja.

Tämä hakemisto on erittäin tärkeä varmuuskopioinnissa.

### `/var/log/openhab`

Sisältää openHABin lokitiedostot.

Lokeihin palataan myöhemmin tässä luvussa ja useita kertoja kirjan aikana.

## Miten hakemistot tarkistetaan?

Suorita:

```bash
ls -ld /usr/share/openhab /etc/openhab /var/lib/openhab /var/log/openhab
```

Kaikkien neljän hakemiston pitäisi näkyä tulosteessa.

Virallisen dokumentaation mukaan APT-asennuksessa openHABin ohjelma-, asetus-, käyttäjädata- ja lokihakemistot sijaitsevat juuri näissä kohteissa.

---

# 6.14 Mikä on systemd?

Raspberry Pi OS käyttää palveluiden hallintaan `systemd`-järjestelmää.

systemd:

* käynnistää käyttöjärjestelmän palveluita
* valvoo niiden tilaa
* pysäyttää palveluita
* käynnistää palveluita uudelleen
* kerää palveluiden lokiviestejä
* määrittää palveluiden käynnistysjärjestyksen.

systemd-palveluita hallitaan `systemctl`-komennolla.

openHABin palvelun nimi on:

```text
openhab.service
```

Useimmissa `systemctl`-komennoissa loppuosan `.service` voi jättää pois. Tässä kirjassa käytämme kuitenkin yleensä koko nimeä, koska se kertoo selvästi, että käsittelemme palvelua.

---

# 6.15 Päivitetään systemd-palveluiden tiedot

Paketin asennus lisää järjestelmään uuden palvelumäärityksen. systemd lukee yleensä uuden määrityksen automaattisesti, mutta suorittamalla `daemon-reload`-komennon varmistamme, että palvelunhallinta on ladannut sen.

## Mitä tehdään?

Pyydämme systemd:tä lukemaan palvelumääritykset uudelleen.

## Komento

```bash
sudo systemctl daemon-reload
```

## Mitä komento tekee?

`systemctl` on systemd-palvelunhallinnan komentotyökalu.

Alikomento:

```text
daemon-reload
```

pyytää systemd:tä:

* lukemaan palvelutiedostot uudelleen
* havaitsemaan uudet palvelut
* ottamaan huomioon muuttuneet palvelumääritykset.

Komento ei käynnistä eikä pysäytä openHABia.

## Miten onnistuminen tarkistetaan?

Onnistunut `daemon-reload` ei tavallisesti tulosta mitään.

Tarkista, että systemd tuntee openHAB-palvelun:

```bash
systemctl cat openhab.service
```

Komennon tulee näyttää openHAB-palvelun systemd-määritys.

Jos tuloksena olisi:

```text
No files found for openhab.service
```

palvelumääritystä ei löydy ja openHAB-paketin asennus pitää tarkistaa.

---

# 6.16 Käynnistetään openHAB

## Mitä tehdään?

Käynnistämme openHAB-palvelun ensimmäisen kerran.

## Komento

```bash
sudo systemctl start openhab.service
```

## Mitä komento tekee?

`systemctl start` pyytää systemd:tä käynnistämään nimetyn palvelun heti.

Komento käynnistää openHABin tässä käyttöjärjestelmän käynnistysjaksossa, mutta se ei yksin takaa automaattista käynnistymistä seuraavan uudelleenkäynnistyksen yhteydessä.

Ensimmäisellä käynnistyskerralla openHAB:

* luo käyttötietohakemistoja
* valmistelee sisäisen tietokantansa
* käynnistää Java-ympäristön
* lataa openHABin ydinkomponentit
* käynnistää verkkopalvelimen
* valmistelee MainUI-käyttöliittymän.

Ensimmäinen käynnistys kestää tavallista pidempään. Raspberry Pi:n, tallennusvälineen ja openHAB-version mukaan siihen voi kulua useita minuutteja. Virallinen asennusohje varoittaa ensimmäisen käynnistyksen voivan kestää jopa noin 15 minuuttia.

## Miten onnistuminen tarkistetaan?

Tarkista ensin, onko palvelu aktiivinen:

```bash
systemctl is-active openhab.service
```

Onnistuneen käynnistyksen tulos on:

```text
active
```

Tarkempi tila näytetään komennolla:

```bash
sudo systemctl status openhab.service
```

Etsi tulosteesta rivi:

```text
Active: active (running)
```

Status-näytöstä poistutaan painamalla:

```text
q
```

Jos tila on käynnistymisen alussa vielä `activating`, odota hetki ja tarkista uudelleen.

---

# 6.17 Otetaan automaattinen käynnistys käyttöön

`start` ja `enable` tarkoittavat eri asioita.

* `start` käynnistää palvelun nyt.
* `enable` määrää palvelun käynnistymään tulevilla käynnistyskerroilla.

Palvelu voi siis olla käynnissä mutta ei automaattisesti käynnistyvä. Vastaavasti palvelu voi olla otettu automaattiseen käynnistykseen, vaikka se ei juuri nyt olisi käynnissä.

## Mitä tehdään?

Määritämme openHABin käynnistymään automaattisesti aina Raspberry Pi:n käynnistyessä.

## Komento

```bash
sudo systemctl enable openhab.service
```

## Mitä komento tekee?

systemd luo tarvittavat linkitykset, joiden perusteella openHAB käynnistetään käyttöjärjestelmän normaalin käynnistyksen yhteydessä.

Komento ei välttämättä muuta jo käynnissä olevan palvelun nykyistä tilaa. Se vaikuttaa ennen kaikkea tuleviin käynnistyksiin.

## Miten onnistuminen tarkistetaan?

Suorita:

```bash
systemctl is-enabled openhab.service
```

Tuloksen tulee olla:

```text
enabled
```

Voit käynnistää ja ottaa palvelun automaattiseen käynnistykseen myös yhdellä komennolla:

```bash
sudo systemctl enable --now openhab.service
```

Valitsin `--now` tekee molemmat asiat:

* ottaa automaattisen käynnistyksen käyttöön
* käynnistää palvelun heti.

Tässä kirjassa suoritimme komennot erikseen, jotta `start`- ja `enable`-toimintojen ero tulee ymmärretyksi.

---

# 6.18 Tarkistetaan palvelun kokonaistila

## Mitä tehdään?

Tarkistamme yhdellä komennolla sekä nykyisen käyntitilan että automaattisen käynnistyksen.

## Komennot

```bash
systemctl is-active openhab.service
systemctl is-enabled openhab.service
```

## Mitä komennot tekevät?

Ensimmäinen komento tarkistaa, onko palvelu juuri nyt käynnissä.

Toinen tarkistaa, onko palvelu määritetty käynnistymään automaattisesti.

## Miten onnistuminen tarkistetaan?

Tulosten tulee olla:

```text
active
enabled
```

Voimme yhdistää tarkistuksen selkeäksi raportiksi:

```bash
echo "Käyntitila: $(systemctl is-active openhab.service)"
echo "Automaattikäynnistys: $(systemctl is-enabled openhab.service)"
```

Tuloksen pitäisi olla:

```text
Käyntitila: active
Automaattikäynnistys: enabled
```

---

# 6.19 Tarkistetaan openHABin tiedot openhab-cli-komennolla

APT-asennukseen sisältyy `openhab-cli`-ylläpitotyökalu.

Sen avulla voidaan:

* näyttää asennuksen perustiedot
* tarkistaa hakemistot
* luoda varmuuskopioita
* palauttaa varmuuskopioita
* puhdistaa välimuistiä
* avata openHABin komentokonsoli.

Tässä vaiheessa käytämme vain tietojen näyttämiseen tarkoitettua komentoa.

## Mitä tehdään?

Pyydämme openHABia näyttämään asennuksen version, palvelukäyttäjän, hakemistot ja verkkosoitteet.

## Komento

```bash
sudo openhab-cli info
```

## Mitä komento tekee?

`openhab-cli` on openHAB-paketin mukana asennettu ylläpitotyökalu.

Alikomento:

```text
info
```

näyttää muun muassa:

* openHAB-version
* käynnissä olevan prosessin käyttäjän
* käyttäjäryhmät
* ohjelmistohakemistot
* asetushakemiston
* käyttäjätietohakemiston
* lokihakemiston
* käytettävissä olevat verkkosoitteet.

## Miten onnistuminen tarkistetaan?

Tulosteessa pitäisi näkyä esimerkiksi seuraavien kaltaiset tiedot:

```text
User: openhab
```

```text
OPENHAB_CONF     /etc/openhab
OPENHAB_USERDATA /var/lib/openhab
OPENHAB_LOGDIR   /var/log/openhab
```

Lisäksi verkkosoitteissa pitäisi näkyä portti `8080` ja mahdollisesti portti `8443`.

Virallinen dokumentaatio käyttää `openhab-cli info` -komentoa juuri asennuksen hakemistojen ja osoitteiden selvittämiseen.

---

# 6.20 Tarkistetaan, kuunteleeko openHAB verkkoporttia

Web-palvelu vastaanottaa yhteyksiä numeroidun verkkoportin kautta.

openHABin tavallinen HTTP-portti on:

```text
8080
```

HTTPS-yhteyttä varten käytetään tavallisesti porttia:

```text
8443
```

Tässä vaiheessa käytämme lähiverkossa HTTP-porttia 8080. Etäkäyttöä internetistä ei avata suoraan näihin portteihin.

## Mitä tehdään?

Tarkistamme, onko jokin palvelimen prosessi avannut portin 8080 kuuntelutilaan.

## Komento

```bash
sudo ss -ltnp | grep ':8080'
```

## Mitä komento tekee?

`ss` näyttää verkkoyhteyksiä ja kuuntelevia portteja.

Valitsimet tarkoittavat:

* `-l` – näytä kuuntelevat portit
* `-t` – näytä TCP-yhteydet
* `-n` – näytä portit numeroina
* `-p` – näytä porttia käyttävä prosessi.

Putki välittää tuloksen `grep`-komennolle.

```bash
grep ':8080'
```

suodattaa näkyviin vain rivit, joissa esiintyy portti 8080.

## Miten onnistuminen tarkistetaan?

Tulosteessa pitäisi näkyä `LISTEN` sekä portti `8080`.

Esimerkiksi:

```text
LISTEN ... *:8080 ...
```

Jos komento ei vielä tulosta mitään mutta palvelu on `active`, openHAB saattaa edelleen valmistella ensimmäistä käynnistystä. Tarkista loki ja kokeile komentoa myöhemmin uudelleen.

---

# 6.21 Tarkistetaan openHAB paikallisesti komentoriviltä

Ennen toisen tietokoneen selaimen käyttämistä testaamme yhteyden Raspberry Pi:ssä itsessään.

## Mitä tehdään?

Pyydämme palvelimelta openHABin HTTP-vastauksen paikallisen loopback-yhteyden kautta.

## Komento

```bash
curl -I http://localhost:8080
```

## Mitä komento tekee?

`localhost` tarkoittaa tätä samaa tietokonetta.

Osoite:

```text
http://localhost:8080
```

ohjaa pyynnön Raspberry Pi:n omaan porttiin 8080.

`curl`-valitsin:

```text
-I
```

pyytää vain HTTP-vastauksen otsaketiedot eikä koko verkkosivua.

Näin voimme tarkistaa nopeasti, vastaako verkkopalvelu.

## Miten onnistuminen tarkistetaan?

Tulosteessa pitäisi näkyä HTTP-tilakoodi, kuten:

```text
HTTP/1.1 200 OK
```

tai mahdollinen uudelleenohjaus:

```text
HTTP/1.1 302 Found
```

Molemmat kertovat, että portissa toimii HTTP-palvelu.

Jos saat virheen:

```text
Failed to connect
```

openHAB ei vielä kuuntele porttia 8080 tai palvelun käynnistymisessä on ongelma.

---

# 6.22 Selvitetään Raspberry Pi:n IP-osoite

openHAB avataan toisessa tietokoneessa tai puhelimessa Raspberry Pi:n lähiverkon IP-osoitteella.

## Mitä tehdään?

Selvitämme palvelimen IPv4-osoitteen.

## Komento

```bash
hostname -I
```

## Mitä komento tekee?

`hostname` käsittelee tietokoneen verkkonimeen liittyviä tietoja.

Iso valitsin:

```text
-I
```

näyttää palvelimelle määritetyt IP-osoitteet.

Tulosteessa voi olla useita osoitteita. Tavallinen lähiverkon IPv4-osoite näyttää esimerkiksi tältä:

```text
192.168.1.50
```

Oman verkkosi osoite voi olla erilainen.

## Miten onnistuminen tarkistetaan?

Tunnista tulosteesta lähiverkon IPv4-osoite.

Voit näyttää vain IPv4-osoitteet tarkemmin komennolla:

```bash
ip -4 address show
```

Etsi käytössä olevan verkkoliitännän kohdalta rivi, joka alkaa sanalla:

```text
inet
```

Ethernet-liitännän nimi voi olla esimerkiksi `eth0` tai jokin muu järjestelmän käyttämä nimi.

---

# 6.23 Avataan openHAB selaimessa

## Mitä tehdään?

Avaamme samalla lähiverkolla olevassa tietokoneessa, tabletissa tai puhelimessa verkkoselaimen ja muodostamme yhteyden Raspberry Pi:ssä toimivaan openHABiin.

## Osoite

Kirjoita selaimen osoiteriville:

```text
http://PALVELIMEN-IP-OSOITE:8080
```

Jos Raspberry Pi:n osoite olisi esimerkiksi `192.168.1.50`, osoite olisi:

```text
http://192.168.1.50:8080
```

Voit kokeilla myös palvelimen verkkonimeä:

```text
http://PALVELIMEN-NIMI.local:8080
```

Esimerkiksi:

```text
http://openhab-palvelin.local:8080
```

`.local`-nimi toimii vain, jos mDNS-nimipalvelu toimii sekä Raspberry Pi:ssä että käyttämässäsi asiakaslaitteessa.

IP-osoite on ongelmatilanteessa varmempi vaihtoehto.

## Mitä osoitteen osat tarkoittavat?

```text
http://
```

kertoo selaimelle käytettävän HTTP-protokollaa.

```text
192.168.1.50
```

on Raspberry Pi:n lähiverkon IP-osoite.

```text
:8080
```

valitsee openHABin HTTP-portin.

## Miten onnistuminen tarkistetaan?

Selaimeen avautuu openHABin ensimmäisen käyttöönoton sivu.

Ensimmäinen avautuminen voi kestää tavallista kauemmin, koska openHAB valmistelee samalla järjestelmän sisäisiä osia.

Älä avaa reitittimestä porttiohjausta porttiin 8080. Tässä vaiheessa käyttö tapahtuu vain oman lähiverkon sisällä.

Virallisen Linux-asennusohjeen mukaan openHABin hallintanäkymän pitäisi olla ensimmäisen käynnistyksen jälkeen käytettävissä portissa 8080.

---

# 6.24 Mitä ensimmäisellä käynnistyksellä tapahtuu?

Ensimmäisellä käynnistyskerralla openHAB luo ja valmistelee enemmän tietoja kuin tavallisessa käynnistyksessä.

Taustalla tapahtuu muun muassa seuraavaa:

1. Java Virtual Machine käynnistyy.
2. openHABin ydinkomponentit ladataan.
3. sisäinen tietorakenne valmistellaan
4. JSONDB-tietokanta avataan tai luodaan
5. käyttöliittymäkomponentit käynnistetään
6. HTTP-palvelin avaa portin 8080
7. lokitiedostojen kirjoittaminen alkaa.

Tämän vuoksi `systemctl start` -komento voi palautua ennen kuin selainkäyttöliittymä on täysin valmis.

Linuxin näkökulmasta prosessi voi jo olla käynnissä, vaikka openHAB vielä viimeistelee omia sisäisiä toimintojaan.

Tämä selittää tilanteen, jossa:

```bash
systemctl is-active openhab.service
```

näyttää:

```text
active
```

mutta selain ei vielä saa vastausta.

Tällöin ei pidä asentaa kaikkea uudelleen. Tarkista loki ja anna ensimmäisen käynnistyksen valmistua.

---

# 6.25 Lokien tutkiminen

Kun palvelu ei toimi odotetusti, arvailemisen sijasta luetaan lokia.

openHABin toiminnasta saadaan tietoa kahdesta tärkeästä paikasta:

1. systemd:n journal-lokista
2. openHABin omista lokitiedostoista.

---

## 6.25.1 Tarkistetaan systemd-loki

## Mitä tehdään?

Näytämme openHAB-palvelun lokiviestit tämän käyttöjärjestelmän käynnistyksen ajalta.

## Komento

```bash
sudo journalctl -u openhab.service -b
```

## Mitä komento tekee?

`journalctl` lukee systemd:n journal-lokia.

Valitsin:

```text
-u openhab.service
```

rajaa tuloksen openHAB-palveluun.

Valitsin:

```text
-b
```

rajaa tuloksen nykyisen käynnistyskerran viesteihin.

## Miten onnistuminen tarkistetaan?

Lokissa pitäisi näkyä openHABin käynnistymiseen liittyviä viestejä ilman jatkuvasti toistuvia vakavia virheitä.

Lokista poistutaan painamalla:

```text
q
```

Virallinen Linux-ohje mainitsee saman `journalctl`-komennon systemd-asennuksen palvelulokin tarkistamiseen.

---

## 6.25.2 Seurataan lokia reaaliaikaisesti

## Mitä tehdään?

Avaamme lokin seurantatilaan, jotta uudet viestit näkyvät heti niiden syntyessä.

## Komento

```bash
sudo journalctl -u openhab.service -f
```

## Mitä komento tekee?

Valitsin:

```text
-f
```

tulee sanasta *follow*. Se jättää komennon odottamaan uusia lokiviestejä.

Tätä voidaan käyttää toisessa SSH-ikkunassa samalla, kun openHAB käynnistetään uudelleen tai selainkäyttöliittymässä tehdään muutoksia.

## Miten onnistuminen tarkistetaan?

Uusien lokirivien pitäisi ilmestyä näytölle openHABin toiminnan aikana.

Seuranta lopetetaan näppäinyhdistelmällä:

```text
Ctrl+C
```

`Ctrl+C` ei pysäytä openHABia. Se lopettaa vain käynnissä olevan `journalctl`-komennon.

---

## 6.25.3 Tarkistetaan openHABin oma lokitiedosto

## Mitä tehdään?

Näytämme openHABin oman päälokin viimeiset rivit.

## Komento

```bash
sudo tail -n 50 /var/log/openhab/openhab.log
```

## Mitä komento tekee?

`tail` näyttää tiedoston lopun.

Valitsin:

```text
-n 50
```

pyytää näyttämään viimeiset 50 riviä.

Tiedosto:

```text
/var/log/openhab/openhab.log
```

sisältää openHABin omia sovellusviestejä.

## Miten onnistuminen tarkistetaan?

Komennon tulee näyttää päiväyksellä ja kellonajalla varustettuja lokirivejä.

Lokin olemassaolo voidaan tarkistaa:

```bash
ls -l /var/log/openhab/openhab.log
```

Myöhemmin tutustumme myös `events.log`-tiedostoon, joka näyttää openHABin tapahtumia ja tilamuutoksia.

---

# 6.26 openHAB-palvelun tärkeimmät hallintakomennot

Kun openHAB on asennettu, sitä hallitaan seuraavilla komennoilla.

## Palvelun tila

```bash
sudo systemctl status openhab.service
```

Näyttää, onko openHAB käynnissä ja näyttää viimeisimpiä lokirivejä.

## Palvelun käynnistäminen

```bash
sudo systemctl start openhab.service
```

Käynnistää pysäytetyn openHAB-palvelun.

## Palvelun pysäyttäminen

```bash
sudo systemctl stop openhab.service
```

Pysäyttää openHABin hallitusti.

## Palvelun käynnistäminen uudelleen

```bash
sudo systemctl restart openhab.service
```

Pysäyttää palvelun ja käynnistää sen uudelleen.

Tätä tarvitaan myöhemmin esimerkiksi joidenkin asetusten muuttamisen jälkeen.

## Asetusten lataaminen uudelleen

```bash
sudo systemctl daemon-reload
```

Lataa systemd-palvelumääritykset uudelleen.

Tämä ei käynnistä openHABia uudelleen.

## Automaattikäynnistyksen ottaminen käyttöön

```bash
sudo systemctl enable openhab.service
```

Määrittää openHABin käynnistymään palvelimen mukana.

## Automaattikäynnistyksen poistaminen

```bash
sudo systemctl disable openhab.service
```

Poistaa automaattikäynnistyksen mutta ei välttämättä pysäytä juuri nyt käynnissä olevaa palvelua.

## Tärkeä ero

Seuraavat komennot eivät ole sama asia:

```bash
sudo systemctl daemon-reload
sudo systemctl reload openhab.service
sudo systemctl restart openhab.service
```

* `daemon-reload` lataa systemd:n palvelumääritykset uudelleen.
* `reload` pyytää sovellusta lataamaan omat asetuksensa uudelleen, jos palvelu tukee toimintoa.
* `restart` käynnistää koko palveluprosessin uudelleen.

Kun openHABin täydellinen uudelleenkäynnistys tarvitaan, käytä:

```bash
sudo systemctl restart openhab.service
```

---

# 6.27 Estetään openHABin tahaton automaattinen versiopäivitys

openHAB on kotiautomaatiojärjestelmän keskeinen osa. Sen odottamaton pääversio- tai ominaisuuspäivitys voi muuttaa lisäosien, sääntöjen tai asetusten toimintaa.

Linuxin tietoturvapäivitykset kannattaa asentaa säännöllisesti, mutta openHABin versiopäivitykset on turvallisempaa tehdä hallitusti:

1. luetaan version julkaisutiedot
2. tarkistetaan Java-vaatimukset
3. tehdään varmuuskopio
4. suoritetaan päivitys
5. testataan järjestelmän toiminta.

Virallinen openHAB-ohje suosittelee paketin asettamista pitoon, jotta openHAB ei päivity vahingossa tavallisen järjestelmäpäivityksen yhteydessä.

## Mitä tehdään?

Asetamme openHAB-paketin APT:n päivityspitoon.

## Komento

```bash
sudo apt-mark hold openhab
```

## Mitä komento tekee?

`apt-mark hold` merkitsee paketin pidettäväksi nykyisessä versiossa.

Paketti säilyy asennettuna ja toimii normaalisti, mutta tavallinen:

```bash
sudo apt full-upgrade
```

ei päivitä sitä automaattisesti uudempaan versioon.

## Miten onnistuminen tarkistetaan?

Suorita:

```bash
apt-mark showhold
```

Tulosteessa tulee näkyä:

```text
openhab
```

Kun openHAB halutaan myöhemmin päivittää hallitusti, pito poistetaan komennolla:

```bash
sudo apt-mark unhold openhab
```

Päivityksen jälkeen paketti voidaan asettaa uudelleen pitoon:

```bash
sudo apt-mark hold openhab
```

Koska emme asentaneet `openhab-addons`-pakettia, sitä ei tarvitse asettaa pitoon.

---

# 6.28 Testataan automaattinen käynnistyminen

Palvelu ei ole valmis tuotantokäyttöön ennen kuin olemme todistaneet sen käynnistyvän myös Raspberry Pi:n uudelleenkäynnistyksen jälkeen.

## Mitä tehdään?

Käynnistämme koko palvelimen hallitusti uudelleen.

## Komento

```bash
sudo reboot
```

## Mitä komento tekee?

`reboot`:

1. ilmoittaa palveluille järjestelmän sammumisesta
2. pysäyttää openHABin hallitusti
3. kirjoittaa keskeneräiset levytoiminnot tallennusvälineelle
4. käynnistää Raspberry Pi:n uudelleen
5. käynnistää systemd-palvelut
6. käynnistää openHABin, koska palvelu on `enabled`-tilassa.

SSH-yhteys katkeaa uudelleenkäynnistyksen ajaksi. Tämä on normaalia.

## Miten onnistuminen tarkistetaan?

Muodosta SSH-yhteys uudelleen ja suorita:

```bash
systemctl is-active openhab.service
systemctl is-enabled openhab.service
```

Tulosten tulee olla:

```text
active
enabled
```

Tarkista lisäksi selain:

```text
http://PALVELIMEN-IP-OSOITE:8080
```

Jos käyttöliittymä avautuu ilman, että openHAB käynnistettiin käsin, automaattikäynnistys toimii.

---

# 6.29 Yleisimmät ongelmat

## Ongelma: `java: command not found`

Javaa ei ole asennettu tai Java-ohjelma ei ole järjestelmän komentopolussa.

Tarkista:

```bash
apt-cache policy openjdk-21-jdk
```

Asenna Java:

```bash
sudo apt install openjdk-21-jdk
```

Tarkista uudelleen:

```bash
java -version
```

---

## Ongelma: Java-versio on 17 tai vanhempi

openHAB 5 tarvitsee Java 21:n.

Tarkista käytössä oleva Java:

```bash
java -version
```

Tarkista vaihtoehdot:

```bash
sudo update-alternatives --config java
```

Komento näyttää järjestelmään asennetut Java-versiot ja antaa valita oletusarvoisen `java`-komennon.

Valitse Java 21:een viittaava vaihtoehto.

Tarkista valinnan jälkeen:

```bash
java -version
```

---

## Ongelma: `apt update` ilmoittaa puuttuvasta julkisesta avaimesta

Virheilmoituksessa voi näkyä esimerkiksi:

```text
NO_PUBKEY
```

Tarkista avaintiedosto:

```bash
ls -l /usr/share/keyrings/openhab.gpg
```

Tarkista ohjelmistovaraston määritys:

```bash
cat /etc/apt/sources.list.d/openhab.list
```

Varmista, että `signed-by` osoittaa täsmälleen tiedostoon:

```text
/usr/share/keyrings/openhab.gpg
```

Lataa avain tarvittaessa uudelleen tämän luvun kohdassa 6.7 kuvatulla tavalla.

---

## Ongelma: openHAB-pakettia ei löydy

Virheilmoitus voi olla:

```text
Unable to locate package openhab
```

Tarkista ensin ohjelmistovaraston tiedosto:

```bash
cat /etc/apt/sources.list.d/openhab.list
```

Päivitä pakettiluettelo:

```bash
sudo apt update
```

Tarkista paketti:

```bash
apt-cache policy openhab
```

Jos `Candidate` on edelleen `(none)`, tarkista `apt update` -komennon virheilmoitukset.

---

## Ongelma: palvelu ei käynnisty

Tarkista tila:

```bash
sudo systemctl status openhab.service
```

Tarkista journal-loki:

```bash
sudo journalctl -u openhab.service -b
```

Näytä viimeiset 100 riviä ilman sivutusta:

```bash
sudo journalctl -u openhab.service -b -n 100 --no-pager
```

Tarkista erityisesti:

* Java-versiovirheet
* käyttöoikeusvirheet
* muistin loppuminen
* portin varattuna oleminen
* rikkoutuneet asetustiedostot.

Älä poista tai asenna openHABia uudelleen ennen kuin lokista on tarkistettu varsinainen virhe.

---

## Ongelma: palvelu on aktiivinen mutta selain ei avaudu

Tarkista portti:

```bash
sudo ss -ltnp | grep ':8080'
```

Testaa paikallisesti:

```bash
curl -I http://localhost:8080
```

Tarkista IP-osoite:

```bash
hostname -I
```

Varmista myös:

* selainlaite on samassa lähiverkossa
* osoitteessa käytetään oikeaa IP-numeroa
* osoitteen lopussa on `:8080`
* ensimmäisen käynnistyksen valmistumiseen on annettu riittävästi aikaa.

---

## Ongelma: IP-osoite muuttui

Jos reititin antaa Raspberry Pi:lle osoitteen DHCP-palvelulla, osoite voi myöhemmin vaihtua.

Tämä vaikeuttaa käyttöliittymän löytämistä ja muiden järjestelmien yhteyksiä openHABiin.

Kotiautomaatiopalvelimelle kannattaa määrittää pysyvä osoite ensisijaisesti reitittimen DHCP-varauksella.

DHCP-varaus:

* säilyttää osoitteen hallinnan reitittimessä
* välttää osoiteristiriitoja
* helpottaa verkkolaitteiden ylläpitoa
* pitää Raspberry Pi:n verkkoasetukset yksinkertaisina.

Pysyvän osoitteen määritys käsitellään tarkemmin verkkoa käsittelevässä osiossa.

---

# 6.30 Asennuksen lopputarkistus

Ennen seuraavaan lukuun siirtymistä tarkista seuraavat asiat.

## Käyttöjärjestelmä

```bash
uname -m
```

Tulos:

```text
aarch64
```

## Java

```bash
java -version
```

Tulosteessa näkyvät:

```text
21
64-Bit Server VM
```

## openHAB-paketti

```bash
dpkg -l openhab
```

Rivin alussa näkyy:

```text
ii
```

## Palvelun käyntitila

```bash
systemctl is-active openhab.service
```

Tulos:

```text
active
```

## Automaattikäynnistys

```bash
systemctl is-enabled openhab.service
```

Tulos:

```text
enabled
```

## Päivityspito

```bash
apt-mark showhold
```

Tulosteessa näkyy:

```text
openhab
```

## Verkkopalvelu

```bash
curl -I http://localhost:8080
```

Tulosteessa näkyy toimiva HTTP-vastaus.

## Selainkäyttöliittymä

Selaimessa avautuu:

```text
http://PALVELIMEN-IP-OSOITE:8080
```

Kun kaikki nämä tarkistukset onnistuvat, openHAB on:

* asennettu virallisesta vakaasta ohjelmistovarastosta
* käynnissä Java 21 -ympäristössä
* käynnissä rajoitettuna Linux-palveluna
* käytettävissä lähiverkossa
* määritetty käynnistymään automaattisesti
* suojattu tahattomalta versiopäivitykseltä.

---

# Yhteenveto

Tässä luvussa emme ainoastaan asentaneet openHABia. Samalla opimme Linux-palvelimen ylläpidon keskeisiä toimintaperiaatteita.

Opimme:

* tarkistamaan suoritinarkkitehtuurin
* tarkistamaan ohjelmiston järjestelmävaatimukset
* asentamaan oikean Java-version
* lisäämään allekirjoitetun APT-ohjelmistovaraston
* ymmärtämään digitaalisen allekirjoituksen tarkoituksen
* asentamaan ohjelmiston paketinhallinnalla
* hallitsemaan systemd-palvelua
* erottamaan `start`- ja `enable`-toiminnot
* tutkimaan palvelun tilaa ja lokeja
* tarkistamaan avoimen verkkoportin
* testaamaan verkkopalvelun komentoriviltä
* estämään tahattoman openHAB-päivityksen
* varmistamaan automaattisen käynnistymisen.

Palvelin on nyt teknisesti valmis openHABin ensimmäiseen käyttöönottoon.

Seuraavassa luvussa avaamme MainUI-käyttöliittymän, luomme ensimmäisen ylläpitokäyttäjän, 
valitsemme alue- ja sijaintiasetukset ja tutustumme openHABin käyttöliittymän rakenteeseen.

