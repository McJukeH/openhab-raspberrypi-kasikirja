# Luku 2 – Kotiautomaation suunnittelu

# Luku 2 – Kotiautomaation suunnittelu

## Johdanto

Hyvin suunniteltu kotiautomaatiojärjestelmä on helppo ottaa käyttöön, ylläpitää ja laajentaa. Huonosti suunniteltu järjestelmä taas muuttuu ajan myötä monimutkaiseksi kokonaisuudeksi, jonka toimintaa on vaikea ymmärtää ja jonka ylläpito vie tarpeettomasti aikaa.

Ennen ensimmäistäkään ohjelmiston asennusta kannattaa pysähtyä miettimään, mitä kotiautomaatiolta todella halutaan. Tässä luvussa rakennetaan perusta järjestelmälle, jota tämän kirjan seuraavat luvut lähtevät toteuttamaan.

---

# 2.1 Miksi suunnittelu kannattaa?

Moni aloittaa kotiautomaation hankkimalla yksittäisen älylampun, pistorasian tai lämpötila-anturin. Pian laitteita on useita, ja jokaisella valmistajalla on oma sovelluksensa. Tämän jälkeen huomataan, että eri järjestelmät eivät keskustele keskenään tai automaatiot ovat hajallaan useissa sovelluksissa.

Hyvällä suunnittelulla voidaan välttää esimerkiksi:

* useiden eri mobiilisovellusten käyttö
* laitevalmistajaan sitoutuminen
* vaikeasti ylläpidettävät automaatiot
* turhat laitehankinnat
* järjestelmän uudelleenrakentaminen myöhemmin.

Kotiautomaatio kannattaa nähdä pitkäaikaisena investointina. Samalla tavoin kuin talon sähköjärjestelmä suunnitellaan huolellisesti ennen rakentamista, myös kotiautomaation rakenne kannattaa miettiä etukäteen.

---

# 2.2 Mitä haluat automatisoida?

Kotiautomaatio voi kattaa lähes koko kodin. On kuitenkin hyvä aloittaa muutamasta selkeästä tavoitteesta.

Esimerkkejä:

* lämmityksen ohjaus
* valaistuksen automaatio
* energiankulutuksen seuranta
* ilmanvaihdon ohjaus
* kosteus- ja lämpötilamittaukset
* sähköhintojen hyödyntäminen
* murtohälytykset
* kameravalvonta
* kastelujärjestelmät
* ilmoitukset puhelimeen.

Kun tavoitteet ovat selvillä, myös tarvittavat laitteet on helpompi valita.

---

# 2.3 Valmistajariippumattomuus

Yksi tämän kirjan tärkeimmistä tavoitteista on rakentaa järjestelmä, joka ei ole riippuvainen yhdestä valmistajasta.

Jos kaikki laitteet ovat saman valmistajan tuotteita, käyttäjä on sidottu kyseisen valmistajan sovelluksiin, pilvipalveluihin ja tuotekehitykseen. Jos valmistaja lopettaa tuotteen tuen tai muuttaa palveluaan, koko järjestelmä voi muuttua käyttökelvottomaksi.

openHAB toimii eri valmistajien laitteiden yhteisenä alustana. Tämän ansiosta samaan järjestelmään voidaan liittää esimerkiksi:

* ESP32-laitteita
* Xiaomi BLE -antureita
* MQTT-laitteita
* Adax-lämmittimiä
* erilaisia sää- ja energiapalveluja.

---

# 2.4 Paikallinen vai pilvipohjainen automaatio?

Monet kaupalliset ratkaisut perustuvat pilvipalveluihin. Tällöin automaatiot toimivat internetin kautta, vaikka ohjattava laite olisi samassa huoneessa.

Paikallisesti toimivalla järjestelmällä on useita etuja:

* automaatiot toimivat ilman internetyhteyttä
* vasteajat ovat lyhyitä
* tietoturva paranee
* yksityisyys säilyy paremmin
* järjestelmä ei ole riippuvainen ulkopuolisista palveluista.

Pilvipalveluita voidaan silti hyödyntää silloin, kun niistä on todellista hyötyä. Esimerkiksi sääennusteet ja Nord Pool -sähkön hinnat ovat palveluja, joiden tiedot saadaan internetin kautta, mutta niiden perusteella tehtävät automaatiot voidaan suorittaa paikallisesti openHABissa.

---

# 2.5 Verkon suunnittelu

Kotiautomaation luotettavuus riippuu myös kotiverkosta.

Suositeltavia ratkaisuja ovat:

* Raspberry Pi liitetään verkkoon Ethernet-kaapelilla.
* Palvelimelle määritetään kiinteä IP-osoite.
* Reititin ja palvelin sijoitetaan paikkaan, jossa niiden virransyöttö on mahdollisimman luotettava.
* Järjestelmästä otetaan säännölliset varmuuskopiot.

Hyvin suunniteltu verkko vähentää merkittävästi myöhempää vianetsintää.

---

# 2.6 Tässä kirjassa rakennettava järjestelmä

Kirjan aikana rakennetaan vaihe vaiheelta yksi yhtenäinen kotiautomaatiojärjestelmä.

Järjestelmä koostuu muun muassa seuraavista osista:

* Raspberry Pi 4
* Raspberry Pi OS Lite
* openHAB
* MQTT-välityspalvelin
* ESP32-laitteet
* Xiaomi BLE -lämpötila- ja kosteusanturit
* Nord Pool -sähköhintojen hyödyntäminen
* Adax-lämmityksen ohjaus
* energiankulutuksen seuranta
* selain- ja mobiilikäyttöliittymä.

Jokainen seuraava luku täydentää tätä kokonaisuutta.

---

# 2.7 Kirjoittajan kokemuksia

Olen kokeillut useita kotiautomaatiojärjestelmiä, joista yksi oli Home Assistant. Se tarjoaa erittäin laajan laitetuen ja aktiivisen käyttäjäyhteisön, ja se on monelle erinomainen valinta.

Omassa käytössäni tärkeimmäksi tavoitteeksi nousi kuitenkin järjestelmän pitkäaikainen vakaus. Huomasin, että ohjelmistopäivitysten yhteydessä jotkin aiemmin toimineet integraatiot saattoivat vaatia muutoksia tai lakata toimimasta. Tämä lisäsi ylläpidon tarvetta enemmän kuin itse halusin.

Kotiautomaatiojärjestelmän pitäisi mielestäni toimia samalla luotettavuudella kuin kodin sähkö- tai lämmitysjärjestelmä. Sen tehtävänä on helpottaa arkea, ei lisätä ylläpitotyötä.

Tämän vuoksi päädyin rakentamaan oman järjestelmäni openHABin ympärille. Valinta perustui omaan käyttökokemukseeni ja siihen, että openHAB on tarjonnut vakaan perustan kotiautomaatiolle.

Tämä ei tarkoita, että openHAB olisi kaikille paras mahdollinen ratkaisu. Jokaisella järjestelmällä on omat vahvuutensa, ja sopivin vaihtoehto riippuu käyttäjän tarpeista. Tässä kirjassa keskitymme openHABiin, koska se on osoittautunut omassa käytössäni luotettavaksi, avoimeksi ja pitkäikäiseksi ratkaisuksi.

---

# Yhteenveto

Hyvä kotiautomaatio alkaa suunnittelusta, ei ohjelmiston asentamisesta. Kun tavoitteet, laitteet ja järjestelmän rakenne mietitään etukäteen, lopputuloksena on kokonaisuus, joka on helpompi ottaa käyttöön, ylläpitää ja laajentaa.

Seuraavassa luvussa rakennamme tämän suunnitelman perustan asentamalla Raspberry Pi 4:n käyttöjärjestelmineen palvelimeksi, jonka päälle openHAB-järjestelmä rakennetaan.
