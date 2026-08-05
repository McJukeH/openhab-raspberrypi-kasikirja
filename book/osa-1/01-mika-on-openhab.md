# Luku 1 – Mikä on openHAB?

# Luku 1 – Mikä on openHAB?

## Johdanto

Kodin älylaitteiden määrä kasvaa jatkuvasti. Valaistusta, lämmitystä, ilmanvaihtoa, turvajärjestelmiä ja energiankulutusta voidaan ohjata sähköisesti, mutta eri valmistajien laitteet eivät aina keskustele keskenään. Jokaisella valmistajalla voi olla oma sovelluksensa, oma pilvipalvelunsa ja omat toimintatapansa.

Tällainen järjestelmä toimii usein hyvin niin kauan kuin käytössä on vain yhden valmistajan tuotteita. Kun kotiin hankitaan eri valmistajien laitteita, kokonaisuuden hallinnasta tulee nopeasti monimutkaista.

openHAB ratkaisee tämän ongelman kokoamalla eri valmistajien laitteet yhden yhteisen käyttöliittymän ja automaatiojärjestelmän alle.

---

# Mitä openHAB on?

openHAB (Open Home Automation Bus) on avoimen lähdekoodin kotiautomaatiojärjestelmä, jonka avulla voidaan ohjata, valvoa ja automatisoida kodin laitteita.

Järjestelmä toimii omalla palvelimella, esimerkiksi Raspberry Pi -tietokoneella, eikä sen käyttö edellytä riippuvuutta yksittäisen valmistajan pilvipalvelusta.

openHAB tukee satoja erilaisia laitteita, protokollia ja valmistajia. Se toimii eräänlaisena "tulkkina", joka mahdollistaa erilaisten järjestelmien yhteistyön.

---

# Miksi openHAB?

Moni aloittaa kotiautomaation valmistajan omalla sovelluksella. Tämä toimii hyvin pienessä järjestelmässä, mutta laitteiden määrän kasvaessa ongelmia alkaa ilmetä.

Tyypillisiä haasteita ovat:

* useita eri mobiilisovelluksia
* valmistajakohtaiset pilvipalvelut
* yhteensopivuusongelmat
* automaatioiden hajautuminen useisiin järjestelmiin
* vaikea ylläpidettävyys

openHAB tarjoaa yhden keskitetyn järjestelmän, jossa kaikki automaatiot voidaan hallita samasta paikasta.

---

# openHABin tärkeimmät ominaisuudet

openHAB tarjoaa muun muassa:

* avoimen lähdekoodin
* paikallisen toiminnan ilman pakollista pilvipalvelua
* laajan laitetuen
* monipuoliset automaatiosäännöt
* selainpohjaisen käyttöliittymän
* mobiilisovellukset
* mahdollisuuden laajentaa järjestelmää lähes rajattomasti

Näiden ominaisuuksien ansiosta openHAB soveltuu sekä pieniin että erittäin laajoihin kotiautomaatiojärjestelmiin.

---

# Miten openHAB toimii?

Yksinkertaistettuna openHAB toimii keskuksena, johon kaikki laitteet liittyvät.

Esimerkiksi:

* lämpötila-anturi lähettää mittaustiedon openHABille
* openHAB käsittelee tiedon
* automaatiosääntö tekee päätöksen
* lämmitysjärjestelmä saa ohjauskomennon

Näin eri valmistajien laitteet voivat toimia yhdessä, vaikka ne eivät keskustelisi keskenään suoraan.

---

# Mitä tässä kirjassa rakennetaan?

Tässä kirjassa rakennetaan yksi yhtenäinen kotiautomaatiojärjestelmä vaihe vaiheelta.

Järjestelmä sisältää myöhemmin esimerkiksi:

* Raspberry Pi 4 palvelimena
* openHAB
* MQTT-välityspalvelimen
* ESP32-laitteita
* Bluetooth Low Energy -antureita
* Nord Pool -sähköhintojen hyödyntämisen
* Adax-lämmityksen ohjauksen
* automaatiosääntöjä
* energiankulutuksen seurannan

Jokainen uusi luku täydentää samaa järjestelmää, joten lukija näkee koko ajan, kuinka kokonaisuus rakentuu.

---

# Mitä openHAB ei ole?

Vaikka openHAB on erittäin monipuolinen järjestelmä, se ei ole valmis "plug and play" -ratkaisu.

Sen vahvuus on joustavuus, mutta vastineeksi käyttäjän täytyy opetella järjestelmän peruskäsitteet ja toimintaperiaatteet.

Juuri tähän tämä kirja pyrkii tarjoamaan selkeän ja käytännönläheisen oppaan.

---

# Yhteenveto

openHAB on avoin, laajennettava ja valmistajariippumaton kotiautomaatiojärjestelmä, jonka avulla voidaan yhdistää eri valmistajien laitteet yhdeksi toimivaksi kokonaisuudeksi.

Tämän kirjan aikana rakennamme vaihe vaiheelta järjestelmän, joka on vakaa, helposti ylläpidettävä ja laajennettavissa tulevaisuuden tarpeisiin.

Seuraavassa luvussa perehdymme kotiautomaation suunnitteluun. Hyvin suunniteltu järjestelmä on helpompi ottaa käyttöön, ylläpitää ja laajentaa kuin järjestelmä, jota on kasvatettu ilman selkeää kokonaiskuvaa.
