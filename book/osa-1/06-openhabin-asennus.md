# Luku 6 – openHABin asennus

## Tavoite

Tässä luvussa asennetaan openHAB Raspberry Pi OS Lite -palvelimelle käyttäen openHABin virallista APT-pakettivarastoa.

Luvun jälkeen käytössäsi on:

- toimiva openHAB-palvelin
- automaattisesti käynnistyvä openHAB-palvelu
- MainUI-verkkokäyttöliittymä
- valmis alusta seuraavia lukuja varten

Tässä kirjassa käytetään aina openHABin **vakaita (Stable)** julkaisuja.

> **Testattu käytännössä**
>
> - Raspberry Pi 4B (8 Gt)
> - Raspberry Pi OS 64-bit
> - Java OpenJDK 21
> - Linux Mint SSH-asiakkaana

---

# 6.1 Tarkistetaan Java

Ennen openHABin asentamista varmistetaan, että Java on asennettu.

```bash
java -version
```

Tuloksen tulee olla esimerkiksi:

```text
openjdk version "21..."
```

Jos Java ei ole asennettuna, palaa edelliseen lukuun ja asenna OpenJDK 21.

---

# 6.2 Lisätään openHABin allekirjoitusavain

Lisätään openHABin virallinen GPG-avain.

```bash
curl -fsSL "https://openhab.jfrog.io/artifactory/api/gpg/key/public" | gpg --dearmor > openhab.gpg

sudo mkdir -p /usr/share/keyrings

sudo mv openhab.gpg /usr/share/keyrings/

sudo chmod 644 /usr/share/keyrings/openhab.gpg
```

Mitä komennot tekevät?

- lataa openHABin allekirjoitusavaimen
- muuntaa sen APT:n käyttämään muotoon
- tallentaa avaimen järjestelmän avainhakemistoon
- antaa avaimelle oikeat käyttöoikeudet

---

# 6.3 Lisätään openHABin pakettivarasto

Lisätään openHAB Stable -pakettivarasto.

```bash
echo 'deb [signed-by=/usr/share/keyrings/openhab.gpg] https://openhab.jfrog.io/artifactory/openhab-linuxpkg stable main' | sudo tee /etc/apt/sources.list.d/openhab.list
```

Päivitetään pakettiluettelo.

```bash
sudo apt update
```

Jos virheilmoituksia ei tule, pakettivarasto on lisätty onnistuneesti.

---

# 6.4 Asennetaan openHAB

Asennetaan openHAB.

```bash
sudo apt install openhab -y
```

Asennus kestää muutamasta minuutista noin kymmeneen minuuttiin Raspberry Pi:n mallista ja muistikortin nopeudesta riippuen.

---

# 6.5 Käynnistetään openHAB

Käynnistetään openHAB-palvelu.

```bash
sudo systemctl enable openhab.service

sudo systemctl start openhab.service
```

Ensimmäinen käynnistys kestää tavallista pidempään.

Odota rauhassa muutama minuutti.

---

# 6.6 Tarkistetaan palvelun tila

Tarkistetaan, että openHAB toimii.

```bash
sudo systemctl status openhab.service
```

Jos kaikki on kunnossa, tulosteessa näkyy esimerkiksi:

```text
Active: active (running)
```

Poistu näkymästä painamalla:

```text
q
```

---

# 6.7 Tarkistetaan käynnistysloki

Mahdolliset ongelmat löytyvät helposti lokista.

```bash
sudo journalctl -u openhab -f
```

Jos kaikki toimii, näet openHABin käynnistyvän ilman virheilmoituksia.

Poistu painamalla:

```
Ctrl+C
```

---

# 6.8 Avataan MainUI

Avaa selaimella:

```
http://Raspberryn_IP:8080
```

Esimerkiksi

```
http://192.168.32.191:8080
```

Ensimmäinen käynnistys voi kestää muutaman minuutin.

Kun MainUI avautuu, openHAB on asennettu onnistuneesti.

---

# 6.9 Ensimmäinen käyttäjä

Ensimmäisellä käynnistyskerralla openHAB pyytää luomaan ylläpitokäyttäjän.

Valitse:

- käyttäjätunnus
- vahva salasana

Tätä käyttäjää käytetään myöhemmin MainUI:n hallintaan.

---

# 6.10 Vianetsintä

## MainUI ei avaudu

Tarkista palvelun tila.

```bash
sudo systemctl status openhab
```

---

## Tarkista loki

```bash
sudo journalctl -u openhab -f
```

---

## Tarkista Java

```bash
java -version
```

openHAB vaatii toimivan Java-asennuksen.

---

## Tarkista portti 8080

```bash
sudo ss -tln | grep 8080
```

Jos portti näkyy, openHAB kuuntelee verkkoa.

---

# 6.11 Mitä opimme?

Tässä luvussa

- asensimme openHABin
- lisäsimme virallisen pakettivaraston
- käynnistimme openHAB-palvelun
- tarkistimme palvelun toiminnan
- avasimme MainUI:n selaimessa

Seuraavassa luvussa asennamme Mosquitto MQTT Brokerin, jota käytetään myöhemmin ESP32-laitteiden sekä muiden MQTT-laitteiden tiedonsiirtoon.
