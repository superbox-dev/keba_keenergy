# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · [Français](README.fr.md) · [Italiano](README.it.md) · **Latviešu** ·
[Nederlands](README.nl.md) · [Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Home Assistant integrācija siltumsūkņiem ar KEBA KeEnergy vadības bloku. Tā padara Web HMI vērtības pieejamas kā Home
Assistant entītijas, lai uzraudzītu un vadītu siltumsūkņus, apkures lokus, karstā ūdens tvertnes, bufertvertnes, saules
kolektoru lokus, ārējos siltuma avotus un fotoelektriskās sistēmas. To izmanto ar M-TEC, ino un Windhager siltumsūkņiem.

> [!NOTE]
> Šī ir neoficiāla integrācija. Tā nav saistīta ar KEBA vai jūsu siltumsūkņa ražotāju, un tie to neatbalsta. Lai saņemtu
> palīdzību, atveriet [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Instalēšana

[![Atvērt repozitoriju jūsu Home Assistant Marketplace](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Atveriet **Iestatījumi** → **Marketplace**, meklējiet **KEBA KeEnergy** un izvēlieties **Instalēt**.
2. Sekojiet iestatīšanai, kas sākas pēc instalēšanas.

Nepieciešama tīkla piekļuve vadības bloka Web HMI. Visus parametrus skatiet sadaļā
[konfigurācija](https://superbox-dev.github.io/keba_keenergy/#configuration) (angļu valodā).

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funkcijas

- **Vadības bloks:** darba režīms, āra temperatūra, trauksmes kā labojumi un notikumi, attālā apkope
- **Siltumsūkņi:** stāvokļi, temperatūras, spiedieni, jauda, enerģija, COP un SPF
- **Apkures loki:** klimata entītija ar priekšiestatījumiem, mērķa temperatūrām, apkures un dzesēšanas līknēm
- **Karstā ūdens un bufertvertnes:** darba režīms, mērķa temperatūras un saules enerģijas pārpalikums
- **Citi komponenti:** saules kolektoru loki, ārējie siltuma avoti, pasīvā dzesēšana, pārslēgšanas vārsti un
  fotoelektriskās sistēmas
- **Darbības:** prombūtnes perioda un apkures līknes punktu iestatīšana
- **Atjauninājumi:** lokāli caur Web HMI, pēc noklusējuma ik pēc 20 sekundēm
- **Valodas:** 12 Web HMI valodas

## Dokumentācija

**[Lasīt dokumentāciju](https://superbox-dev.github.io/keba_keenergy/)** (angļu valodā) par opcijām, entītijām,
piemēriem un problēmu novēršanu.

## Izmaiņu žurnāls

[Izmaiņu žurnālā](https://superbox-dev.github.io/keba_keenergy/changelog) (angļu valodā) ir uzskaitītas katras versijas
jaunās funkcijas, izmaiņas un labojumi. Izlasiet to pirms atjaunināšanas.

## Iesaistieties

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Atradāt kļūdu vai jums ir ideja? [Atveriet issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Tulkojumi un kods arī ir laipni gaidīti,
[ieguldījuma ceļvedis](https://superbox-dev.github.io/keba_keenergy/contributing) (angļu valodā) parāda, kā sākt.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Ziedojums

<!--start-donation-->

Es ieguldu šajā projektā daudz laika. Ja tas jums patīk, varat mani atbalstīt ar ziedojumu.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
