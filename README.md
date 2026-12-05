# KEBA KeEnergy

**English** · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) · [Español](README.es.md) ·
[Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) · [Nederlands](README.nl.md) ·
[Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

A Home Assistant integration for heat pumps with a KEBA KeEnergy control unit. It exposes the values of the Web HMI
as Home Assistant entities to monitor and control heat pumps, heating circuits, hot water tanks, buffer tanks, solar
circuits, external heat sources and photovoltaics. It is used with heat pumps from M-TEC, ino and Windhager.

> [!NOTE]
> This is an unofficial integration. It is not affiliated with or supported by KEBA or the manufacturer of
> your heat pump. For support, open an [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Installation

[![Open the repository in the Marketplace of your Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Go to **Settings** → **Marketplace**, search for **KEBA KeEnergy** and select **Install**.
2. Follow the setup that starts after the installation.

Requires network access to the Web HMI of the control unit. See the
[configuration](https://superbox-dev.github.io/keba_keenergy/#configuration) section for all parameters.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Features

- **Control unit:** operating mode, outdoor temperature, alarms as repair issues and events, remote maintenance
- **Heat pumps:** states, temperatures, pressures, power, energy, COP and SPF
- **Heating circuits:** climate entity with presets, target temperatures, heating and cooling curves
- **Hot water and buffer tanks:** operating mode, target temperatures and PV surplus
- **More components:** solar circuits, external heat sources, passive cooling, switch valves and photovoltaics
- **Actions:** set the away date range and the points of a heating curve
- **Updates:** local via the Web HMI, every 20 seconds by default
- **Languages:** the 12 languages of the Web HMI

## Documentation

**[Read the documentation](https://superbox-dev.github.io/keba_keenergy/)** for options, entities, examples and
troubleshooting.

## Changelog

The [changelog](https://superbox-dev.github.io/keba_keenergy/changelog) lists the new features, changes and fixes of
every release. Check it before you update.

## Get involved

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Found a bug or have an idea? [Open an issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Translations and code are welcome too, the
[contribution guide](https://superbox-dev.github.io/keba_keenergy/contributing) shows how to start.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donation

<!--start-donation-->

I put a lot of time into this project. If you like it, you can support me with a donation.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
