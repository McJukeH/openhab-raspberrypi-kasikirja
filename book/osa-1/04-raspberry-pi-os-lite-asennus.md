
# Luku 4 – Raspberry Pi OS Lite -asennus

## Johdanto

Tässä luvussa valmistellaan Raspberry Pi 4 toimimaan kotiautomaatiopalvelimena. Asennamme Raspberry Pi OS Lite (64-bit) -käyttöjärjestelmän ja määritämme tärkeimmät asetukset jo ennen ensimmäistä käynnistystä.

Käyttämällä Raspberry Pi OS Lite -versiota rakennamme puhtaan Linux-palvelimen, jonka päälle asennamme myöhemmissä luvuissa openHABin ja muut tarvittavat ohjelmistot. Näin tiedämme tarkasti, mitä palvelimelle on asennettu ja miksi.

---

# 4.1 Tarvittavat välineet

Tätä lukua varten tarvitset:

* Raspberry Pi 4 (suositus 4 tai 8 Gt RAM)
* laadukas virtalähde
* SSD-levy USB-liitännällä tai microSD-kortti (vähintään 16 Gt)
* verkkokaapeli (suositus)
* Linux Mint -tietokone
* Internet-yhteys

Vaikka Raspberry Pi voidaan liittää langattomaan verkkoon, tässä kirjassa käytetään ensisijaisesti Ethernet-yhteyttä paremman luotettavuuden vuoksi.

---

# 4.2 Raspberry Pi Imager Linux Mintiin

Raspberry Pi Imager on Raspberry Pi Foundationin ylläpitämä ohjelma, jolla käyttöjärjestelmä kirjoitetaan SSD-levylle tai microSD-kortille.

Linux Mintissä ohjelmaa ei yleensä ole valmiiksi asennettuna.

Ajantasainen asennusohje löytyy Raspberry Pi Foundationin verkkosivuilta. Kirjoitushetkellä Linux-version voi asentaa lataamalla ohjelman virallisilta sivuilta tai käyttämällä jakelun tarjoamaa pakettia, mikäli sellainen on saatavilla.

sudo apt install rpi-imager

Kun Raspberry Pi Imager on asennettu, käynnistä ohjelma.

---

# 4.3 Raspberry Pi OS Lite (64-bit)

Valitse käyttöjärjestelmäksi:

**Raspberry Pi OS Lite (64-bit)**

Tämä on komentorivipohjainen käyttöjärjestelmä ilman graafista työpöytää.

Koska openHABia hallitaan selaimella, erillistä työpöytäympäristöä ei tarvita. Kevyempi käyttöjärjestelmä käyttää vähemmän muistia ja levytilaa sekä vähentää ylläpidettävien ohjelmistojen määrää.

---

# 4.4 Tallennusmedia

Raspberry Pi Imager kysyy, mille laitteelle käyttöjärjestelmä kirjoitetaan.

Voit käyttää:

* USB-liitäntään kytkettyä SSD-levyä (suositus)
* microSD-korttia

SSD tarjoaa paremman suorituskyvyn ja pidemmän käyttöiän jatkuvassa palvelinkäytössä.

---

# 4.5 Raspberry Pi Imagerin lisäasetukset

Ennen kirjoittamista avaa Raspberry Pi Imagerin **OS Customisation** -asetukset.

Määritä ainakin seuraavat tiedot:

## Hostname

Suosittelemme nimeä:

```
openhab-pi
```

Selkeä nimi helpottaa palvelimen tunnistamista kotiverkossa.

---

## Käyttäjätunnus

Luo oma käyttäjätunnus.

Esimerkiksi:

```
openhab
```

Älä käytä liian yksinkertaista salasanaa.

---

## SSH

Ota SSH käyttöön.

Valitse kirjautuminen salasanalla.

SSH mahdollistaa palvelimen hallinnan toiselta tietokoneelta ilman näyttöä ja näppäimistöä.

---

## Aikavyöhyke

Valitse:

```
Europe/Helsinki
```

---

## Näppäimistö

Valitse:

```
fi
```

---

## Locale

Valitse:

```
fi_FI.UTF-8
```

---

## Wi-Fi

Jos Raspberry Pi liitetään Ethernet-kaapelilla, Wi-Fi-asetuksia ei tarvitse määrittää.

Jos käytät langatonta verkkoa, syötä:

* verkon nimi (SSID)
* salasana
* maa (FI)

---

Kun asetukset ovat valmiit, hyväksy ne ja aloita käyttöjärjestelmän kirjoittaminen.

---

# 4.6 Ensimmäinen käynnistys

Kun kirjoitus on valmis:

1. Irrota SSD tai microSD turvallisesti.
2. Liitä se Raspberry Pi:hin.
3. Kytke verkkokaapeli.
4. Kytke virtalähde.

Ensimmäinen käynnistys kestää yleensä hieman tavallista pidempään, koska käyttöjärjestelmä viimeistelee asetukset.

Kun Raspberry Pi on käynnistynyt, se on valmis vastaanottamaan SSH-yhteyden.

---

Jollei raspberry käynnisty, tarvitset konsolin raspberryyn, eli näytön, näppäimistön ja hiiren, aseta sen avulla tarvittavat locale ja muut 
asetukset ja asennat ssh ja lopuksi enabloi ssh

SSH antaa "Connection refused"

Mahdolliset syyt:

SSH-palvelu ei ole käynnissä.
Locale ja näppäimistöasetukset ovat tekemättä ensimmäisen käynnistyksen jälkeen.
Tarkista palvelun tila:
sudo systemctl status ssh

Käynnistä tarvittaessa:

sudo systemctl enable ssh
sudo systemctl start ssh 

# 4.7 Miten löydän Raspberry Pi:n?

Helpoin tapa on kirjautua palvelimeen sen nimellä.

Jos käytit tässä luvussa ehdotettua hostnamea, yhteys muodostetaan myöhemmin komennolla:

```bash
ssh openhab@openhab-pi.local
```

Jos tämä ei toimi, Raspberry Pi:n IP-osoitteen voi tarkistaa esimerkiksi reitittimen hallintasivulta.

Kiinteän IP-osoitteen määritämme seuraavassa luvussa.

---

# 4.8 Mitä seuraavaksi?

Tässä vaiheessa Raspberry Pi:ssä on puhdas Raspberry Pi OS Lite -käyttöjärjestelmä.

Java 21:n asentaminen
sudo apt update
sudo apt install openjdk-21-jdk -y
Tarkista asennus
java -version

Odotettu tulos:

openjdk version "21..."

Emme ole vielä asentaneet:

* openHABia
* MQTT-palvelinta
* Sambaa
* InfluxDB:tä
* Grafanaa
* muita kotiautomaation ohjelmistoja.

Palvelin toimii nyt vakaana Linux-pohjana, jonka päälle rakennamme koko kotiautomaatiojärjestelmän vaihe vaiheelta.

---

# Yhteenveto

Tässä luvussa asensimme Raspberry Pi OS Lite (64-bit) -käyttöjärjestelmän Raspberry Pi 4:lle ja määritimme tärkeimmät asetukset jo ennen ensimmäistä käynnistystä.

Palvelin on nyt valmis seuraavaan vaiheeseen. Seuraavassa luvussa muodostamme ensimmäisen SSH-yhteyden, päivitämme käyttöjärjestelmän, määritämme verkkoasetukset ja valmistelemme Linux-palvelimen openHABin asennusta varten.
