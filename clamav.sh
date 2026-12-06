#!/usr/bin/env bash

# Skrypt: clamav.sh
# Opis:   Instalacja, aktualizacja i skanowanie antywirusowe ClamAV

set -euo pipefail
umask 077

# Sprawdzenie roota
if [ "$EUID" -ne 0 ]; then
    echo "[-] Uruchom ten skrypt jako root lub z sudo: sudo $0"
    exit 1
fi

LOG="/var/log/clamav-scan.log"
CEL="/home"

if [ "${1:-}" != "--auto" ]; then
    echo "[+] 1. Instalacja / weryfikacja pakietu ClamAV"
    apt-get update -y
    apt-get install -y clamav clamav-freshclam cron

    echo "[+] 2. Aktualizacja bazy sygnatur wirusow (freshclam)"
    systemctl stop clamav-freshclam || true
    freshclam || echo "[!] Ostrzezenie: freshclam zakonczyl sie kodem bledu (baza mogla byc juz aktualna)"
    systemctl enable --now clamav-freshclam

    echo "[+] 3. Konfiguracja automatycznego skanowania (cron)"
    install -m 700 "$0" /usr/local/sbin/waf-clamav.sh
    echo "0 3 * * * root /usr/local/sbin/waf-clamav.sh --auto" \
        > /etc/cron.d/waf-clamav
    chmod 644 /etc/cron.d/waf-clamav
fi

echo "[+] 4. Skanowanie katalogu $CEL"
{
    echo "=================================================="
    echo "$(date) - Rozpoczecie skanowania: $CEL"
} >> "$LOG"

set +e
clamscan -r -i "$CEL" >> "$LOG" 2>&1
SCAN_RC=$?
set -e

if [ "$SCAN_RC" -eq 0 ]; then
    echo "$(date) - Skanowanie zakonczone: brak zagrozen" >> "$LOG"
    echo "[+] Skanowanie zakonczone: nie wykryto zagrozen."
elif [ "$SCAN_RC" -eq 1 ]; then
    echo "$(date) - UWAGA: Wykryto zainfekowane pliki!" >> "$LOG"
    echo "[!] UWAGA: Wykryto zainfekowane pliki! Sprawdz log: $LOG"
else
    echo "$(date) - Blad podczas skanowania (kod: $SCAN_RC)" >> "$LOG"
    echo "[-] Blad podczas skanowania (kod: $SCAN_RC). Sprawdz log: $LOG"
    exit "$SCAN_RC"
fi

echo "[i] Ostatnie wpisy z logu ($LOG):"
tail -n 15 "$LOG"
echo "[i] Automatyczne skanowanie codziennie o godzinie 03:00"
