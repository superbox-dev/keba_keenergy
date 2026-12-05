# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) ·
[Nederlands](README.nl.md) · [Polski](README.pl.md) · [Română](README.ro.md) · **Slovenščina**

Integracija Home Assistant za toplotne črpalke s krmilno enoto KEBA KeEnergy. Vrednosti iz Web HMI ponudi kot entitete
Home Assistant za nadzor in upravljanje toplotnih črpalk, ogrevalnih krogov, hranilnikov tople vode, zalogovnikov,
solarnih krogov, zunanjih virov toplote in fotovoltaike. Uporablja se s toplotnimi črpalkami M-TEC, ino in Windhager.

> [!NOTE]
> To je neuradna integracija. Ni povezana s podjetjem KEBA ali proizvajalcem vaše toplotne črpalke in je ti ne
> podpirajo. Za pomoč odprite [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Namestitev

[![Odpri repozitorij v Marketplace vašega Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Pojdite v **Nastavitve** → **Marketplace**, poiščite **KEBA KeEnergy** in izberite **Namesti**.
2. Sledite nastavitvi, ki se zažene po namestitvi.

Zahteva omrežni dostop do Web HMI krmilne enote. Vse parametre najdete v razdelku
[konfiguracija](https://superbox-dev.github.io/keba_keenergy/#configuration) (v angleščini).

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funkcije

- **Krmilna enota:** način delovanja, zunanja temperatura, alarmi kot popravila in dogodki, oddaljeno vzdrževanje
- **Toplotne črpalke:** stanja, temperature, tlaki, moč, energija, COP in SPF
- **Ogrevalni krogi:** entiteta klime s prednastavitvami, ciljnimi temperaturami, ogrevalnimi in hladilnimi krivuljami
- **Hranilniki tople vode in zalogovniki:** način delovanja, ciljne temperature in presežek fotovoltaike
- **Druge komponente:** solarni krogi, zunanji viri toplote, pasivno hlajenje, preklopni ventili in fotovoltaika
- **Dejanja:** nastavitev obdobja odsotnosti in točk ogrevalne krivulje
- **Posodobitve:** lokalno prek Web HMI, privzeto vsakih 20 sekund
- **Jeziki:** 12 jezikov Web HMI

## Dokumentacija

**[Preberite dokumentacijo](https://superbox-dev.github.io/keba_keenergy/)** (v angleščini) o možnostih, entitetah,
primerih in odpravljanju težav.

## Dnevnik sprememb

[Dnevnik sprememb](https://superbox-dev.github.io/keba_keenergy/changelog) (v angleščini) navaja nove funkcije,
spremembe in popravke vsake različice. Preberite ga pred posodobitvijo.

## Sodelujte

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Ste našli napako ali imate idejo? [Odprite issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Dobrodošli so tudi prevodi in koda, [vodnik za sodelovanje](https://superbox-dev.github.io/keba_keenergy/contributing)
(v angleščini) pokaže, kako začeti.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donacija

<!--start-donation-->

V ta projekt vlagam veliko časa. Če vam je všeč, me lahko podprete z donacijo.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
