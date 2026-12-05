# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) ·
[Nederlands](README.nl.md) · [Polski](README.pl.md) · **Română** · [Slovenščina](README.sl.md)

O integrare Home Assistant pentru pompe de căldură cu unitate de control KEBA KeEnergy. Expune valorile din Web HMI ca
entități Home Assistant pentru a monitoriza și controla pompe de căldură, circuite de încălzire, boilere de apă caldă,
rezervoare tampon, circuite solare, surse de căldură externe și sisteme fotovoltaice. Este folosită cu pompe de căldură
M-TEC, ino și Windhager.

> [!NOTE]
> Aceasta este o integrare neoficială. Nu este afiliată cu KEBA sau cu producătorul pompei tale de căldură și nu este
> susținută de aceștia. Pentru ajutor, deschide un
> [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Instalare

[![Deschide depozitul în Marketplace-ul din Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Mergi la **Setări** → **Marketplace**, caută **KEBA KeEnergy** și selectează **Instalează**.
2. Urmează configurarea care pornește după instalare.

Necesită acces de rețea la Web HMI al unității de control. Vezi secțiunea
[configurare](https://superbox-dev.github.io/keba_keenergy/#configuration) (în engleză) pentru toți parametrii.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funcționalități

- **Unitate de control:** mod de funcționare, temperatură exterioară, alarme ca reparații și evenimente, mentenanță la
  distanță
- **Pompe de căldură:** stări, temperaturi, presiuni, putere, energie, COP și SPF
- **Circuite de încălzire:** entitate climat cu presetări, temperaturi țintă, curbe de încălzire și răcire
- **Boilere de apă caldă și rezervoare tampon:** mod de funcționare, temperaturi țintă și surplus fotovoltaic
- **Alte componente:** circuite solare, surse de căldură externe, răcire pasivă, vane de comutare și sisteme
  fotovoltaice
- **Acțiuni:** setarea perioadei de absență și a punctelor unei curbe de încălzire
- **Actualizări:** local prin Web HMI, implicit la fiecare 20 de secunde
- **Limbi:** cele 12 limbi ale Web HMI

## Documentație

**[Citește documentația](https://superbox-dev.github.io/keba_keenergy/)** (în engleză) pentru opțiuni, entități, exemple
și depanare.

## Jurnal de modificări

[Jurnalul de modificări](https://superbox-dev.github.io/keba_keenergy/changelog) (în engleză) listează noutățile,
modificările și remedierile fiecărei versiuni. Verifică-l înainte de actualizare.

## Implică-te

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Ai găsit o eroare sau ai o idee? [Deschide un issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Traducerile și codul sunt de asemenea binevenite,
[ghidul de contribuție](https://superbox-dev.github.io/keba_keenergy/contributing) (în engleză) arată cum să începi.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donație

<!--start-donation-->

Investesc mult timp în acest proiect. Dacă îți place, mă poți susține cu o donație.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
