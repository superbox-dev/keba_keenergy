# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · **Français** · [Italiano](README.it.md) · [Latviešu](README.lv.md) ·
[Nederlands](README.nl.md) · [Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Une intégration Home Assistant pour les pompes à chaleur équipées d'une unité de commande KEBA KeEnergy. Elle expose les
valeurs de la Web HMI sous forme d'entités Home Assistant pour surveiller et piloter les pompes à chaleur, circuits de
chauffage, ballons d'eau chaude, ballons tampons, circuits solaires, sources de chaleur externes et installations
photovoltaïques. Elle est utilisée avec les pompes à chaleur M-TEC, ino et Windhager.

> [!NOTE]
> Ceci est une intégration non officielle. Elle n'est ni affiliée à KEBA ou au fabricant de votre pompe à chaleur, ni
> soutenue par eux. Pour obtenir de l'aide, ouvrez une
> [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Installation

[![Ouvrir le dépôt dans le Marketplace de votre Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Allez dans **Paramètres** → **Marketplace**, recherchez **KEBA KeEnergy** et sélectionnez **Installer**.
2. Suivez la configuration qui démarre après l'installation.

Nécessite un accès réseau à la Web HMI de l'unité de commande. Voir la section
[configuration](https://superbox-dev.github.io/keba_keenergy/#configuration) (en anglais) pour tous les paramètres.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Fonctionnalités

- **Unité de commande:** mode de fonctionnement, température extérieure, alarmes sous forme de réparations et
  d'événements, maintenance à distance
- **Pompes à chaleur:** états, températures, pressions, puissance, énergie, COP et SPF
- **Circuits de chauffage:** entité climat avec préréglages, températures cibles, courbes de chauffe et de
  refroidissement
- **Ballons d'eau chaude et ballons tampons:** mode de fonctionnement, températures cibles et surplus photovoltaïque
- **Autres composants:** circuits solaires, sources de chaleur externes, refroidissement passif, vannes d'inversion et
  photovoltaïque
- **Actions:** définir la période d'absence et les points d'une courbe de chauffe
- **Mises à jour:** en local via la Web HMI, toutes les 20 secondes par défaut
- **Langues:** les 12 langues de la Web HMI

## Documentation

**[Lire la documentation](https://superbox-dev.github.io/keba_keenergy/)** (en anglais) pour les options, entités,
exemples et le dépannage.

## Journal des modifications

Le [journal des modifications](https://superbox-dev.github.io/keba_keenergy/changelog) (en anglais) liste les
nouveautés, modifications et corrections de chaque version. Consultez-le avant une mise à jour.

## Participer

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Vous avez trouvé un bug ou avez une idée ?
[Ouvrez une issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose). Les traductions et le code sont
aussi les bienvenus, le [guide de contribution](https://superbox-dev.github.io/keba_keenergy/contributing) (en anglais)
explique comment commencer.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Don

<!--start-donation-->

Je consacre beaucoup de temps à ce projet. S'il vous plaît, vous pouvez me soutenir par un don.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
