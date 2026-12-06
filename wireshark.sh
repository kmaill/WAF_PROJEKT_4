#!/usr/bin/env bash

# Skrypt wireshark.sh
# Opis: Instalacja i konfiguracja analizatora ruchu sieciowego

set -e

# Sprawdzenie roota
if [ "$EUID" -ne 0 ]; then
    echo "[-] Uruchom ten skrypt jako root lub z sudo: sudo $0"
    exit 1
fi

echo "[+] 1. Instalacja / weryfikacja pakietu tshark"
apt-get update -y
DEBIAN_FRONTEND=noninteractive apt-get install -y tshark

echo "[+] 2. Utworzenie katalogu na przechwycone pakiety"
mkdir -p /var/log/wireshark
chmod 700 /var/log/wireshark

echo "[+] 3. Wyswietlenie dostepnych interfejsow"
tshark -D

echo "[+] 4. Wybor interfejsu sieciowego"
read -r -p "Podaj nazwe interfejsu: " INTERFEJS

echo "[+] 5. Przechwytywanie ruchu sieciowego przez 30 sekund"
PLIK="/var/log/wireshark/capture_$(date +%Y-%m-%d_%H-%M-%S).pcapng"

umask 077
tshark -i "$INTERFEJS" -a duration:30 -w "$PLIK"

echo "[+] 6. Wyswietlenie przechwyconych pakietow"
tshark -r - -c 20 < "$PLIK" || echo "[!] Nie udalo sie wyswietlic podgladu pakietow"

echo "[+] 7. Zapis informacji do dziennika"
echo "$(date) - Przechwycono ruch na interfejsie $INTERFEJS: $PLIK" \
    >> /var/log/wireshark/wireshark.log

echo "[i] Przechwycone pakiety: $PLIK"
echo "[i] Logi: /var/log/wireshark/wireshark.log"
