#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_ROOT="$(pwd)"
BOOK_DIR="$PROJECT_ROOT/book"

echo "Projektihakemisto: $PROJECT_ROOT"
echo

if [[ ! -d "$PROJECT_ROOT/.git" ]]; then
    echo "Virhe: tätä skriptiä pitää ajaa Git-repositorion juurihakemistossa."
    echo "Nykyisestä hakemistosta ei löytynyt .git-hakemistoa."
    exit 1
fi

backup_dir="$PROJECT_ROOT/backups/book-structure-$(date +%Y%m%d-%H%M%S)"

echo "Luodaan varmuuskopio nykyisestä book-hakemistosta..."

if [[ -d "$BOOK_DIR" ]]; then
    mkdir -p "$backup_dir"
    cp -a "$BOOK_DIR" "$backup_dir/"
    echo "Varmuuskopio luotu:"
    echo "$backup_dir/book"
else
    echo "Nykyistä book-hakemistoa ei löytynyt. Varmuuskopiota ei tarvittu."
fi

echo
echo "Luodaan lopullinen hakemistorakenne..."

mkdir -p \
    "$BOOK_DIR/osa-1" \
    "$BOOK_DIR/osa-2" \
    "$BOOK_DIR/osa-3" \
    "$BOOK_DIR/liitteet" \
    "$PROJECT_ROOT/examples" \
    "$PROJECT_ROOT/images" \
    "$PROJECT_ROOT/diagrams" \
    "$PROJECT_ROOT/docs" \
    "$PROJECT_ROOT/tools" \
    "$PROJECT_ROOT/releases" \
    "$PROJECT_ROOT/licenses"

move_if_found() {
    local destination="$1"
    shift

    if [[ -e "$destination" ]]; then
        echo "Säilytetään olemassa oleva: ${destination#$PROJECT_ROOT/}"
        return 0
    fi

    local source

    for source in "$@"; do
        if [[ -f "$source" ]]; then
            mv "$source" "$destination"
            echo "Siirretty: ${source#$PROJECT_ROOT/} -> ${destination#$PROJECT_ROOT/}"
            return 0
        fi
    done
}

create_if_missing() {
    local file="$1"
    local heading="$2"

    if [[ ! -e "$file" ]]; then
        printf '# %s\n' "$heading" > "$file"
        echo "Luotu: ${file#$PROJECT_ROOT/}"
    fi
}

echo
echo "Siirretään mahdolliset vanhat tiedostot oikeisiin paikkoihin..."

move_if_found "$BOOK_DIR/00-kansilehti.md" \
    "$BOOK_DIR/kansilehti.md"

move_if_found "$BOOK_DIR/01-tekijanoikeudet.md" \
    "$BOOK_DIR/tekijanoikeudet.md"

move_if_found "$BOOK_DIR/02-esipuhe.md" \
    "$BOOK_DIR/esipuhe.md"

move_if_found "$BOOK_DIR/03-lukijalle.md" \
    "$BOOK_DIR/lukijalle.md" \
    "$BOOK_DIR/04-lukijalle.md"

move_if_found "$BOOK_DIR/osa-1/01-mika-on-openhab.md" \
    "$BOOK_DIR/osat/mika-on-openhab.md" \
    "$BOOK_DIR/osat/01-mika-on-openhab.md" \
    "$BOOK_DIR/osat/10-mika-on-openhab.md" \
    "$BOOK_DIR/osa-1/mika-on-openhab.md" \
    "$BOOK_DIR/osa-1/10-mika-on-openhab.md" \
    "$BOOK_DIR/10-mika-on-openhab.md" \
    "$BOOK_DIR/mika-on-openhab.md"

move_if_found "$BOOK_DIR/osa-1/02-kotiautomaation-suunnittelu.md" \
    "$BOOK_DIR/osat/kotiautomaation-suunnittelu.md" \
    "$BOOK_DIR/osat/02-kotiautomaation-suunnittelu.md"

move_if_found "$BOOK_DIR/osa-1/03-raspberry-pi-4-palvelimena.md" \
    "$BOOK_DIR/osat/raspberry-pi-4-palvelimena.md"

move_if_found "$BOOK_DIR/osa-1/04-raspberry-pi-os-lite.md" \
    "$BOOK_DIR/osat/raspberry-pi-os-lite.md"

move_if_found "$BOOK_DIR/osa-1/05-openhabin-asennus.md" \
    "$BOOK_DIR/osat/openhabin-asennus.md"

move_if_found "$BOOK_DIR/osa-1/06-mainui.md" \
    "$BOOK_DIR/osat/mainui.md"

move_if_found "$BOOK_DIR/osa-2/01-things.md" \
    "$BOOK_DIR/osat/things.md"

move_if_found "$BOOK_DIR/osa-2/02-items.md" \
    "$BOOK_DIR/osat/items.md"

move_if_found "$BOOK_DIR/osa-2/03-rules.md" \
    "$BOOK_DIR/osat/rules.md"

move_if_found "$BOOK_DIR/osa-2/04-persistence.md" \
    "$BOOK_DIR/osat/persistence.md"

move_if_found "$BOOK_DIR/osa-2/05-mqtt.md" \
    "$BOOK_DIR/osat/mqtt.md"

move_if_found "$BOOK_DIR/osa-3/01-esp32.md" \
    "$BOOK_DIR/osat/esp32.md"

move_if_found "$BOOK_DIR/osa-3/02-xiaomi-ble.md" \
    "$BOOK_DIR/osat/xiaomi-ble.md"

move_if_found "$BOOK_DIR/osa-3/03-nord-pool.md" \
    "$BOOK_DIR/osat/nord-pool.md"

move_if_found "$BOOK_DIR/osa-3/04-adax.md" \
    "$BOOK_DIR/osat/adax.md"

move_if_found "$BOOK_DIR/osa-3/05-valmis-esimerkkijarjestelma.md" \
    "$BOOK_DIR/osat/valmis-esimerkkijarjestelma.md"

echo
echo "Luodaan puuttuvat kirjatiedostot..."

create_if_missing "$BOOK_DIR/00-kansilehti.md" \
    "openHAB Raspberry Pi 4"

create_if_missing "$BOOK_DIR/01-tekijanoikeudet.md" \
    "Tekijänoikeudet"

create_if_missing "$BOOK_DIR/02-esipuhe.md" \
    "Esipuhe"

create_if_missing "$BOOK_DIR/03-lukijalle.md" \
    "Lukijalle"

create_if_missing "$BOOK_DIR/osa-1/01-mika-on-openhab.md" \
    "Luku 1 – Mikä on openHAB?"

create_if_missing "$BOOK_DIR/osa-1/02-kotiautomaation-suunnittelu.md" \
    "Luku 2 – Kotiautomaation suunnittelu"

create_if_missing "$BOOK_DIR/osa-1/03-raspberry-pi-4-palvelimena.md" \
    "Luku 3 – Raspberry Pi 4 palvelimena"

create_if_missing "$BOOK_DIR/osa-1/04-raspberry-pi-os-lite.md" \
    "Luku 4 – Raspberry Pi OS Lite"

create_if_missing "$BOOK_DIR/osa-1/05-openhabin-asennus.md" \
    "Luku 5 – openHABin asennus"

create_if_missing "$BOOK_DIR/osa-1/06-mainui.md" \
    "Luku 6 – MainUI"

create_if_missing "$BOOK_DIR/osa-2/01-things.md" \
    "Luku 7 – Things"

create_if_missing "$BOOK_DIR/osa-2/02-items.md" \
    "Luku 8 – Items"

create_if_missing "$BOOK_DIR/osa-2/03-rules.md" \
    "Luku 9 – Rules"

create_if_missing "$BOOK_DIR/osa-2/04-persistence.md" \
    "Luku 10 – Persistence"

create_if_missing "$BOOK_DIR/osa-2/05-mqtt.md" \
    "Luku 11 – MQTT"

create_if_missing "$BOOK_DIR/osa-3/01-esp32.md" \
    "Luku 12 – ESP32"

create_if_missing "$BOOK_DIR/osa-3/02-xiaomi-ble.md" \
    "Luku 13 – Xiaomi BLE"

create_if_missing "$BOOK_DIR/osa-3/03-nord-pool.md" \
    "Luku 14 – Nord Pool"

create_if_missing "$BOOK_DIR/osa-3/04-adax.md" \
    "Luku 15 – Adax"

create_if_missing "$BOOK_DIR/osa-3/05-valmis-esimerkkijarjestelma.md" \
    "Luku 16 – Valmis esimerkkijärjestelmä"

create_if_missing "$BOOK_DIR/liitteet/a-komentorivi.md" \
    "Liite A – Komentorivi"

create_if_missing "$BOOK_DIR/liitteet/b-vianetsinta.md" \
    "Liite B – Vianetsintä"

create_if_missing "$BOOK_DIR/liitteet/c-sanasto.md" \
    "Liite C – Sanasto"

create_if_missing "$BOOK_DIR/liitteet/d-lahteet.md" \
    "Liite D – Lähteet"

echo
echo "Käsitellään mahdollinen vanha book/osat-hakemisto..."

if [[ -d "$BOOK_DIR/osat" ]]; then
    if find "$BOOK_DIR/osat" -mindepth 1 -print -quit | grep -q .; then
        echo
        echo "HUOMIO:"
        echo "Hakemistoon book/osat jäi tiedostoja, joita skripti ei tunnistanut."
        echo "Niitä ei poistettu."
        echo
        find "$BOOK_DIR/osat" -maxdepth 2 -type f -printf '  %P\n'
    else
        rmdir "$BOOK_DIR/osat"
        echo "Tyhjä vanha hakemisto poistettu: book/osat"
    fi
fi

echo
echo "Valmis hakemistorakenne:"
echo

find "$BOOK_DIR" -maxdepth 2 \
    \( -type d -o -type f \) \
    | sort \
    | sed "s|$PROJECT_ROOT/||"

echo
echo "Tarkista muutokset komennoilla:"
echo
echo "  git status"
echo "  git diff --stat"
echo
echo "Kun rakenne näyttää oikealta:"
echo
echo "  git add ."
echo '  git commit -m "Korjattu kirjan lopullinen hakemistorakenne"'
echo "  git push"
