# WAF_PROJEKT_4

## Opis
Zestaw skryptów pod bezpieczną konfigurację środowiska pracy na Ubuntu Server 26.04.1 LTS.

## Rzeczy potrzebne do projektu
- Obraz ISO Ubuntu Server 26.04.1 LTS ze strony https://ubuntu.com/download/server
- Cokolwiek do tworzenia maszyn wirtualnych, np. Oracle VirtualBox na Windows

## Zawartość repozytorium
- `ufw.sh` – konfiguracja zapory sieciowej UFW (blokowanie ruchu przychodzącego, limitowanie SSH, logowanie)
- `wg.sh` – konfiguracja połączenia VPN przez WireGuard
- `wireshark.sh` – instalacja `tshark` i przechwytywanie ruchu sieciowego do plików `.pcapng`
- `clamav.sh` – instalacja antywirusa ClamAV, aktualizacja bazy sygnatur i automatyczne skanowanie (cron)
- `backup.sh` – automatyczne kopie zapasowe `/etc` i `/home` (cron, retencja 7 dni)
- `logs.sh` – podgląd dzienników zdarzeń systemowych i używanych narzędzi

## Konfiguracja VPN
Aby korzystac z VPN nalezy utworzyc konto u dowolnego dostawcy VPN i przy konfiguracji WireGuard
utworzyc plik .conf dla GNU/Linux. Na podstawy projektu wykorzystana bedzie darmowa wersja Proton VPN.
W pliku wg.sh nalezy wpisac w podanym miejscu nazwe pliku konfiguracyjnego.

## Uruchamiania skryptów
Po sklonowaniu trzeba nadać uprawnienia plikom, np.:
```bash
chmod +x *.sh
```

Następnie uruchomić wybrane skrypty:
```bash
sudo ./ufw.sh
sudo ./wg.sh
sudo ./clamav.sh
sudo ./wireshark.sh
sudo ./backup.sh
sudo ./logs.sh
```
