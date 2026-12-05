# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) ·
[Nederlands](README.nl.md) · **Polski** · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Integracja Home Assistant dla pomp ciepła ze sterownikiem KEBA KeEnergy. Udostępnia wartości z Web HMI jako encje Home
Assistant do monitorowania i sterowania pompami ciepła, obiegami grzewczymi, zasobnikami ciepłej wody, zbiornikami
buforowymi, obiegami solarnymi, zewnętrznymi źródłami ciepła i fotowoltaiką. Jest używana z pompami ciepła M-TEC, ino i
Windhager.

> [!NOTE]
> To jest nieoficjalna integracja. Nie jest powiązana z firmą KEBA ani producentem Twojej pompy ciepła i nie jest przez
> nich wspierana. Aby uzyskać pomoc, otwórz [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Instalacja

[![Otwórz repozytorium w Marketplace swojego Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Przejdź do **Ustawienia** → **Marketplace**, wyszukaj **KEBA KeEnergy** i wybierz **Zainstaluj**.
2. Postępuj zgodnie z konfiguracją, która uruchomi się po instalacji.

Wymaga dostępu sieciowego do Web HMI sterownika. Wszystkie parametry opisano w sekcji
[konfiguracja](https://superbox-dev.github.io/keba_keenergy/#configuration) (po angielsku).

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funkcje

- **Sterownik:** tryb pracy, temperatura zewnętrzna, alarmy jako naprawy i zdarzenia, zdalna konserwacja
- **Pompy ciepła:** stany, temperatury, ciśnienia, moc, energia, COP i SPF
- **Obiegi grzewcze:** encja klimatu z ustawieniami wstępnymi, temperaturami docelowymi, krzywymi grzania i chłodzenia
- **Zasobniki ciepłej wody i zbiorniki buforowe:** tryb pracy, temperatury docelowe i nadwyżka z PV
- **Inne komponenty:** obiegi solarne, zewnętrzne źródła ciepła, chłodzenie pasywne, zawory przełączające i fotowoltaika
- **Akcje:** ustawianie okresu nieobecności i punktów krzywej grzewczej
- **Aktualizacje:** lokalnie przez Web HMI, domyślnie co 20 sekund
- **Języki:** 12 języków Web HMI

## Dokumentacja

**[Przeczytaj dokumentację](https://superbox-dev.github.io/keba_keenergy/)** (po angielsku) – opcje, encje, przykłady i
rozwiązywanie problemów.

## Lista zmian

[Lista zmian](https://superbox-dev.github.io/keba_keenergy/changelog) (po angielsku) zawiera nowe funkcje, zmiany i
poprawki każdej wersji. Sprawdź ją przed aktualizacją.

## Dołącz

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Znalazłeś błąd lub masz pomysł? [Otwórz issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Tłumaczenia i kod również są mile widziane,
[przewodnik dla współtwórców](https://superbox-dev.github.io/keba_keenergy/contributing) (po angielsku) pokazuje, jak
zacząć.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Darowizna

<!--start-donation-->

Poświęcam temu projektowi dużo czasu. Jeśli Ci się podoba, możesz mnie wesprzeć darowizną.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
