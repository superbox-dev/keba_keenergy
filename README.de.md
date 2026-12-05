# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · **Deutsch** · [Español](README.es.md) ·
[Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) · [Nederlands](README.nl.md) ·
[Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Eine Home-Assistant-Integration für Wärmepumpen mit einer KEBA-KeEnergy-Regelung. Sie stellt die Werte des Web HMI als
Home-Assistant-Entitäten bereit, um Wärmepumpen, Heizkreise, Warmwasserspeicher, Pufferspeicher, Solarkreise, externe
Wärmeerzeuger und Photovoltaik zu überwachen und zu steuern. Sie wird mit Wärmepumpen von M-TEC, ino und Windhager
verwendet.

> [!NOTE]
> Dies ist eine inoffizielle Integration. Sie steht in keiner Verbindung zu KEBA oder dem Hersteller deiner Wärmepumpe
> und wird von ihnen nicht unterstützt. Für Hilfe eröffne ein
> [Issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Installation

[![Das Repository im Marketplace deines Home Assistant öffnen](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Gehe zu **Einstellungen** → **Marketplace**, suche nach **KEBA KeEnergy** und wähle **Installieren**.
2. Folge der Einrichtung, die nach der Installation startet.

Benötigt Netzwerkzugriff auf das Web HMI der Regelung. Alle Parameter stehen im Abschnitt
[Konfiguration](https://superbox-dev.github.io/keba_keenergy/#configuration) (Englisch).

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funktionen

- **Regelung:** Betriebsart, Außentemperatur, Alarme als Reparaturen und Ereignisse, Fernwartung
- **Wärmepumpen:** Zustände, Temperaturen, Drücke, Leistung, Energie, COP und JAZ
- **Heizkreise:** Klima-Entität mit Voreinstellungen, Solltemperaturen, Heiz- und Kühlkurven
- **Warmwasser- und Pufferspeicher:** Betriebsart, Solltemperaturen und PV-Überschuss
- **Weitere Komponenten:** Solarkreise, externe Wärmeerzeuger, passive Kühlung, Umschaltventile und Photovoltaik
- **Aktionen:** Urlaubszeitraum und die Punkte einer Heizkurve setzen
- **Aktualisierung:** lokal über das Web HMI, standardmäßig alle 20 Sekunden
- **Sprachen:** die 12 Sprachen des Web HMI

## Dokumentation

**[Zur Dokumentation](https://superbox-dev.github.io/keba_keenergy/)** (Englisch) mit Optionen, Entitäten, Beispielen
und Fehlerbehebung.

## Änderungsprotokoll

Das [Änderungsprotokoll](https://superbox-dev.github.io/keba_keenergy/changelog) (Englisch) listet die neuen Funktionen,
Änderungen und Fehlerbehebungen jeder Version. Lies es vor einem Update.

## Mitmachen

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Einen Fehler gefunden oder eine Idee?
[Eröffne ein Issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose). Übersetzungen und Code sind
ebenfalls willkommen, der [Leitfaden für Beiträge](https://superbox-dev.github.io/keba_keenergy/contributing) (Englisch)
zeigt, wie du anfängst.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Spende

<!--start-donation-->

Ich stecke viel Zeit in dieses Projekt. Wenn es dir gefällt, kannst du mich mit einer Spende unterstützen.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
