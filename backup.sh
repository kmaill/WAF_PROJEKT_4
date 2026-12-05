#!/usr/bin/env bash

# Skrypt backup.sh
# Opis: Konfiguracja automatycznych kopii zapasowych

set -e
umask 077

# Sprawdzenie roota
if [ "$EUID" -ne 0 ]; then
    echo "[-] Uruchom ten skrypt jako root lub z sudo: sudo $0"
    exit 1
fi

KATALOG="/var/backups/waf"
LOG="/var/log/waf-backup.log"
PLIK="$KATALOG/backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

if [ "${1:-}" != "--auto" ]; then
    echo "[+] 1. Instalacja / weryfikacja pakietow"
    apt-get update -y
    apt-get install -y tar gzip cron

    echo "[+] 2. Konfiguracja uslugi cron"
    systemctl enable --now cron

    echo "[+] 3. Konfiguracja automatycznych kopii"
    install -m 700 "$0" /usr/local/sbin/waf-backup.sh

    echo "0 2 * * * root /usr/local/sbin/waf-backup.sh --auto" \
        > /etc/cron.d/waf-backup

    chmod 644 /etc/cron.d/waf-backup
fi

echo "[+] 4. Utworzenie katalogu kopii zapasowych"
mkdir -p "$KATALOG"
chmod 700 "$KATALOG"

echo "[+] 5. Tworzenie kopii zapasowej"
if tar -czf "$PLIK" -C / etc home; then
    echo "$(date) - Utworzono kopie zapasowa: $PLIK" >> "$LOG"
else
    rm -f "$PLIK"
    echo "$(date) - Blad tworzenia kopii zapasowej" >> "$LOG"
    exit 1
fi

echo "[+] 6. Usuwanie kopii starszych niz 7 dni"
find "$KATALOG" -type f -name "backup_*.tar.gz" -mmin +10080 -delete

echo "[+] 7. Wyswietlenie dostepnych kopii zapasowych"
ls -lh "$KATALOG"

echo "[i] Kopie zapasowe: $KATALOG"
echo "[i] Logi: $LOG"
echo "[i] Automatyczna kopia codziennie o godzinie 02:00"
