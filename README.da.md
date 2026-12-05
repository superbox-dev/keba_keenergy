# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · **Dansk** · [Deutsch](README.de.md) · [Español](README.es.md) ·
[Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) · [Nederlands](README.nl.md) ·
[Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

En Home Assistant-integration til varmepumper med en KEBA KeEnergy-styring. Den gør værdierne fra Web HMI tilgængelige
som Home Assistant-entiteter, så du kan overvåge og styre varmepumper, varmekredse, varmtvandsbeholdere,
bufferbeholdere, solvarmekredse, eksterne varmekilder og solceller. Den bruges med varmepumper fra M-TEC, ino og
Windhager.

> [!NOTE]
> Dette er en uofficiel integration. Den er ikke tilknyttet eller understøttet af KEBA eller producenten af din
> varmepumpe. Åbn et [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose) for at få hjælp.

![dashboard.png](assets/dashboard.png)

## Installation

[![Åbn repositoriet i Marketplace i din Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Gå til **Indstillinger** → **Marketplace**, søg efter **KEBA KeEnergy** og vælg **Installer**.
2. Følg opsætningen, der starter efter installationen.

Kræver netværksadgang til styringens Web HMI. Se afsnittet
[konfiguration](https://superbox-dev.github.io/keba_keenergy/#configuration) (på engelsk) for alle parametre.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funktioner

- **Styring:** driftstilstand, udetemperatur, alarmer som reparationer og hændelser, fjernvedligeholdelse
- **Varmepumper:** tilstande, temperaturer, tryk, effekt, energi, COP og SPF
- **Varmekredse:** klimaentitet med forudindstillinger, måltemperaturer, varme- og kølekurver
- **Varmtvands- og bufferbeholdere:** driftstilstand, måltemperaturer og solcelleoverskud
- **Flere komponenter:** solvarmekredse, eksterne varmekilder, passiv køling, omskifterventiler og solceller
- **Handlinger:** indstil fraværsperioden og punkterne på en varmekurve
- **Opdateringer:** lokalt via Web HMI, som standard hvert 20. sekund
- **Sprog:** de 12 sprog i Web HMI

## Dokumentation

**[Læs dokumentationen](https://superbox-dev.github.io/keba_keenergy/)** (på engelsk) for indstillinger, entiteter,
eksempler og fejlfinding.

## Ændringslog

[Ændringsloggen](https://superbox-dev.github.io/keba_keenergy/changelog) (på engelsk) viser nye funktioner, ændringer og
rettelser i hver version. Læs den, før du opdaterer.

## Bidrag

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Har du fundet en fejl eller har du en idé?
[Åbn et issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose). Oversættelser og kode er også velkomne,
[bidragsvejledningen](https://superbox-dev.github.io/keba_keenergy/contributing) (på engelsk) viser, hvordan du kommer i
gang.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donation

<!--start-donation-->

Jeg har brugt meget tid på dette projekt. Hvis du kan lide det, kan du støtte mig med en donation.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
