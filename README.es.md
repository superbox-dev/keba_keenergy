# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) · **Español** ·
[Français](README.fr.md) · [Italiano](README.it.md) · [Latviešu](README.lv.md) · [Nederlands](README.nl.md) ·
[Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Una integración de Home Assistant para bombas de calor con una unidad de control KEBA KeEnergy. Expone los valores de la
Web HMI como entidades de Home Assistant para supervisar y controlar bombas de calor, circuitos de calefacción,
depósitos de agua caliente, depósitos de inercia, circuitos solares, fuentes de calor externas y energía fotovoltaica.
Se usa con bombas de calor de M-TEC, ino y Windhager.

> [!NOTE]
> Esta es una integración no oficial. No está afiliada ni respaldada por KEBA ni por el fabricante de tu bomba de calor.
> Para obtener ayuda, abre un [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Instalación

[![Abrir el repositorio en el Marketplace de tu Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Ve a **Ajustes** → **Marketplace**, busca **KEBA KeEnergy** y selecciona **Instalar**.
2. Sigue la configuración que se inicia tras la instalación.

Requiere acceso de red a la Web HMI de la unidad de control. Consulta la sección
[configuración](https://superbox-dev.github.io/keba_keenergy/#configuration) (en inglés) para ver todos los parámetros.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funciones

- **Unidad de control:** modo de funcionamiento, temperatura exterior, alarmas como reparaciones y eventos,
  mantenimiento remoto
- **Bombas de calor:** estados, temperaturas, presiones, potencia, energía, COP y SPF
- **Circuitos de calefacción:** entidad de clima con preajustes, temperaturas objetivo, curvas de calefacción y
  refrigeración
- **Depósitos de agua caliente y de inercia:** modo de funcionamiento, temperaturas objetivo y excedente fotovoltaico
- **Más componentes:** circuitos solares, fuentes de calor externas, refrigeración pasiva, válvulas de conmutación y
  energía fotovoltaica
- **Acciones:** establecer el periodo de ausencia y los puntos de una curva de calefacción
- **Actualizaciones:** locales a través de la Web HMI, cada 20 segundos por defecto
- **Idiomas:** los 12 idiomas de la Web HMI

## Documentación

**[Lee la documentación](https://superbox-dev.github.io/keba_keenergy/)** (en inglés) para opciones, entidades, ejemplos
y solución de problemas.

## Registro de cambios

El [registro de cambios](https://superbox-dev.github.io/keba_keenergy/changelog) (en inglés) enumera las nuevas
funciones, cambios y correcciones de cada versión. Consúltalo antes de actualizar.

## Participa

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

¿Has encontrado un error o tienes una idea?
[Abre un issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose). Las traducciones y el código también
son bienvenidos, la [guía de contribución](https://superbox-dev.github.io/keba_keenergy/contributing) (en inglés)
explica cómo empezar.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donación

<!--start-donation-->

Dedico mucho tiempo a este proyecto. Si te gusta, puedes apoyarme con una donación.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
