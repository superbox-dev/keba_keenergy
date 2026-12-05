# KEBA KeEnergy

[English](README.md) · **Čeština** · [Dansk](README.da.md) · [Deutsch](README.de.md) · [Español](README.es.md) ·
[Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) · [Nederlands](README.nl.md) ·
[Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Integrace Home Assistant pro tepelná čerpadla s řídicí jednotkou KEBA KeEnergy. Zpřístupňuje hodnoty Web HMI jako entity
Home Assistant pro sledování a ovládání tepelných čerpadel, topných okruhů, zásobníků teplé vody, akumulačních nádrží,
solárních okruhů, externích zdrojů tepla a fotovoltaiky. Používá se s tepelnými čerpadly M-TEC, ino a Windhager.

> [!NOTE]
> Toto je neoficiální integrace. Není spojena s firmou KEBA ani s výrobcem vašeho tepelného čerpadla a není jimi
> podporována. Pro podporu otevřete [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Instalace

[![Otevřít repozitář v Marketplace vašeho Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Přejděte do **Nastavení** → **Marketplace**, vyhledejte **KEBA KeEnergy** a zvolte **Instalovat**.
2. Pokračujte nastavením, které se spustí po instalaci.

Vyžaduje síťový přístup k Web HMI řídicí jednotky. Všechny parametry najdete v sekci
[konfigurace](https://superbox-dev.github.io/keba_keenergy/#configuration) (anglicky).

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funkce

- **Řídicí jednotka:** provozní režim, venkovní teplota, alarmy jako opravy a události, vzdálená údržba
- **Tepelná čerpadla:** stavy, teploty, tlaky, výkon, energie, COP a SPF
- **Topné okruhy:** entita klimatizace s předvolbami, cílovými teplotami, topnými a chladicími křivkami
- **Zásobníky teplé vody a akumulační nádrže:** provozní režim, cílové teploty a přebytek z FV
- **Další komponenty:** solární okruhy, externí zdroje tepla, pasivní chlazení, přepínací ventily a fotovoltaika
- **Akce:** nastavení období nepřítomnosti a bodů topné křivky
- **Aktualizace:** lokálně přes Web HMI, ve výchozím nastavení každých 20 sekund
- **Jazyky:** 12 jazyků Web HMI

## Dokumentace

**[Přečtěte si dokumentaci](https://superbox-dev.github.io/keba_keenergy/)** (anglicky) – možnosti, entity, příklady a
řešení problémů.

## Seznam změn

[Seznam změn](https://superbox-dev.github.io/keba_keenergy/changelog) (anglicky) uvádí nové funkce, změny a opravy každé
verze. Projděte si ho před aktualizací.

## Zapojte se

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Našli jste chybu nebo máte nápad? [Otevřete issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Překlady a kód jsou také vítány, [průvodce pro přispěvatele](https://superbox-dev.github.io/keba_keenergy/contributing)
(anglicky) ukazuje, jak začít.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Podpora

<!--start-donation-->

Do tohoto projektu jsem vložil hodně času. Pokud se vám líbí, můžete mě podpořit darem.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
