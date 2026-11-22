#!/usr/bin/env bash

# Skrypt wg.sh
# Opis: Konfiguracja VPN przez WireGuard

# sprawdzenie roota
if [ "$EUID" -ne 0 ]; then
	echo "[-] Uruchom ten skrypt jako root lub z sudo: sudo $0"
	exit 1
fi

echo "[+] 1. Instalacja / weryfikacja pakietu wireguard"
apt-get update -y
apt-get install -y wireguard

# Zamien nazwe <Nazwa_Pliku_Konfiguracyjnego> na poprawna nazwe
echo "[+] 2. Wstawienie pliku konfiguracyjnego wybranego dostawcy VPN do folderu wireguarda"
mv <Nazwa_Pliku_Konfiguracyjnego>.conf /etc/wireguard/<Nazwa_Pliku_Konfiguracyjnego>.conf

echo "[+] 3. Nadanie dostepu oraz uprawnien dla roota"
chown root:root /etc/wireguard/proton.conf
chmod 600 /etc/wireguard/proton.conf

echo "[+] 4. Aktywacja wireguard"
wg-quick up <Nazwa_Pliku_Konfiguracyjnego>

echo "Status VPN'a"
curl ifconfig.me
wg show
