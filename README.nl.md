# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) ·
**Nederlands** · [Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Een Home Assistant-integratie voor warmtepompen met een KEBA KeEnergy-regeling. Ze maakt de waarden van de Web HMI
beschikbaar als Home Assistant-entiteiten om warmtepompen, verwarmingscircuits, warmwaterboilers, buffervaten,
zonnecircuits, externe warmtebronnen en zonnepanelen te bewaken en te bedienen. Ze wordt gebruikt met warmtepompen van
M-TEC, ino en Windhager.

> [!NOTE]
> Dit is een onofficiële integratie. Ze is niet verbonden aan of ondersteund door KEBA of de fabrikant van je
> warmtepomp. Open een [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose) voor ondersteuning.

![dashboard.png](assets/dashboard.png)

## Installatie

[![Open de repository in de Marketplace van je Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Ga naar **Instellingen** → **Marketplace**, zoek naar **KEBA KeEnergy** en kies **Installeren**.
2. Volg de configuratie die na de installatie start.

Vereist netwerktoegang tot de Web HMI van de regeling. Zie de sectie
[configuratie](https://superbox-dev.github.io/keba_keenergy/#configuration) (Engels) voor alle parameters.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Functies

- **Regeling:** bedrijfsmodus, buitentemperatuur, alarmen als reparaties en gebeurtenissen, onderhoud op afstand
- **Warmtepompen:** statussen, temperaturen, drukken, vermogen, energie, COP en SPF
- **Verwarmingscircuits:** klimaatentiteit met voorinstellingen, doeltemperaturen, stook- en koellijnen
- **Warmwaterboilers en buffervaten:** bedrijfsmodus, doeltemperaturen en PV-overschot
- **Meer componenten:** zonnecircuits, externe warmtebronnen, passieve koeling, omschakelkleppen en zonnepanelen
- **Acties:** de afwezigheidsperiode en de punten van een stooklijn instellen
- **Updates:** lokaal via de Web HMI, standaard elke 20 seconden
- **Talen:** de 12 talen van de Web HMI

## Documentatie

**[Lees de documentatie](https://superbox-dev.github.io/keba_keenergy/)** (Engels) voor opties, entiteiten, voorbeelden
en probleemoplossing.

## Wijzigingslogboek

Het [wijzigingslogboek](https://superbox-dev.github.io/keba_keenergy/changelog) (Engels) toont de nieuwe functies,
wijzigingen en oplossingen van elke versie. Bekijk het voordat je bijwerkt.

## Doe mee

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Een bug gevonden of een idee? [Open een issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Vertalingen en code zijn ook welkom, de [bijdragegids](https://superbox-dev.github.io/keba_keenergy/contributing)
(Engels) laat zien hoe je begint.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donatie

<!--start-donation-->

Ik steek veel tijd in dit project. Als je het goed vindt, kun je me steunen met een donatie.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
