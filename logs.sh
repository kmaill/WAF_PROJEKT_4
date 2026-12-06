#!/usr/bin/env bash

# Skrypt: logs.sh
# Opis:   Zestawienie dziennikow zdarzen systemowych i oprogramowania

set -euo pipefail

# Sprawdzenie roota
if [ "$EUID" -ne 0 ]; then
    echo "[-] Uruchom ten skrypt jako root lub z sudo: sudo $0"
    exit 1
fi

echo "=================================================="
echo "  DZIENNIKI ZDARZEN SYSTEMOWYCH - $(date)"
echo "=================================================="

echo ""
echo "[+] 1. Logowania i autoryzacja (SSH / auth):"
if [ -f /var/log/auth.log ]; then
    tail -n 15 /var/log/auth.log
else
    journalctl -u ssh -n 15 --no-pager || echo "[i] Brak wpisow SSH w journalctl"
fi

echo ""
echo "[+] 2. Zapora sieciowa (UFW):"
if [ -f /var/log/ufw.log ]; then
    tail -n 15 /var/log/ufw.log
else
    journalctl -k --no-pager | grep -i "UFW" | tail -n 15 || echo "[i] Brak wpisow UFW"
fi

echo ""
echo "[+] 3. Antywirus (ClamAV):"
if [ -f /var/log/clamav-scan.log ]; then
    tail -n 15 /var/log/clamav-scan.log
else
    echo "[i] Brak logow ClamAV (/var/log/clamav-scan.log)"
fi

echo ""
echo "[+] 4. Kopie zapasowe (backup):"
if [ -f /var/log/waf-backup.log ]; then
    tail -n 15 /var/log/waf-backup.log
else
    echo "[i] Brak logow kopii zapasowych (/var/log/waf-backup.log)"
fi

echo ""
echo "[+] 5. Analiza ruchu sieciowego (Wireshark / tshark):"
if [ -f /var/log/wireshark/wireshark.log ]; then
    tail -n 15 /var/log/wireshark/wireshark.log
else
    echo "[i] Brak logow Wireshark (/var/log/wireshark/wireshark.log)"
fi

echo ""
echo "[+] 6. Ostatnie bledy systemowe (journalctl -p err):"
journalctl -p err -n 10 --no-pager || echo "[i] Brak bledow systemowych"

echo ""
echo "=================================================="
