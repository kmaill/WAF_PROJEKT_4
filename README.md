# WAF_PROJEKT_4

## Opis
Zestaw skryptów pod bezpieczną konfigurację środowiska pracy na Ubuntu Server 26.04.1 LTS.

## Rzeczy potrzebne do projektu
- Obraz ISO Ubuntu Server 26.04.1 LTS ze strony https://ubuntu.com/download/server
- Cokolwiek do tworzenia maszyn wirtualnych, np. Oracle VirtualBox na Windows

## Konfiguracja VPN
Aby korzystac z VPN nalezy utworzyc konto u dowolnego dostawcy VPN i przy konfiguracji WireGuard
utworzyc plik .conf dla GNU/Linux. Na podstawy projektu wykorzystana bedzie darmowa wersja Proton VPN.
W pliku wg.sh nalezy wpisac w podanym miejscu nazwe pliku konfiguracyjnego.

## Uruchamiania skryptów
Po sklonowaniu trzeba nadać uprawnienia plikom, np.:
```bash
chmod +x ufw.sh
```

Następnie normalnie uruchomić:
```bash
sudo ./ufw.sh
sudo ./wg.sh
```
