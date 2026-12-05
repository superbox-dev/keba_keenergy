# KEBA KeEnergy

[English](README.md) · [Čeština](README.cs.md) · [Dansk](README.da.md) · [Deutsch](README.de.md) ·
[Español](README.es.md) · [Français](README.fr.md) · **Italiano** · [Latviešu](README.lv.md) ·
[Nederlands](README.nl.md) · [Polski](README.pl.md) · [Română](README.ro.md) · [Slovenščina](README.sl.md)

Un'integrazione di Home Assistant per pompe di calore con un'unità di controllo KEBA KeEnergy. Espone i valori della Web
HMI come entità di Home Assistant per monitorare e controllare pompe di calore, circuiti di riscaldamento, bollitori per
acqua calda, serbatoi di accumulo, circuiti solari, fonti di calore esterne e impianti fotovoltaici. Viene usata con
pompe di calore di M-TEC, ino e Windhager.

> [!NOTE]
> Questa è un'integrazione non ufficiale. Non è affiliata né supportata da KEBA o dal produttore della tua pompa di
> calore. Per assistenza, apri una [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

![dashboard.png](assets/dashboard.png)

## Installazione

[![Apri il repository nel Marketplace del tuo Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Vai su **Impostazioni** → **Marketplace**, cerca **KEBA KeEnergy** e seleziona **Installa**.
2. Segui la configurazione che si avvia dopo l'installazione.

Richiede l'accesso di rete alla Web HMI dell'unità di controllo. Vedi la sezione
[configurazione](https://superbox-dev.github.io/keba_keenergy/#configuration) (in inglese) per tutti i parametri.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Funzionalità

- **Unità di controllo:** modalità operativa, temperatura esterna, allarmi come riparazioni ed eventi, manutenzione
  remota
- **Pompe di calore:** stati, temperature, pressioni, potenza, energia, COP e SPF
- **Circuiti di riscaldamento:** entità clima con preimpostazioni, temperature obiettivo, curve di riscaldamento e
  raffrescamento
- **Bollitori e serbatoi di accumulo:** modalità operativa, temperature obiettivo ed eccedenza fotovoltaica
- **Altri componenti:** circuiti solari, fonti di calore esterne, raffrescamento passivo, valvole deviatrici e
  fotovoltaico
- **Azioni:** impostare il periodo di assenza e i punti di una curva di riscaldamento
- **Aggiornamenti:** in locale tramite la Web HMI, ogni 20 secondi per impostazione predefinita
- **Lingue:** le 12 lingue della Web HMI

## Documentazione

**[Leggi la documentazione](https://superbox-dev.github.io/keba_keenergy/)** (in inglese) per opzioni, entità, esempi e
risoluzione dei problemi.

## Registro delle modifiche

Il [registro delle modifiche](https://superbox-dev.github.io/keba_keenergy/changelog) (in inglese) elenca le novità, le
modifiche e le correzioni di ogni versione. Consultalo prima di aggiornare.

## Partecipa

[![CI](https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml/badge.svg?branch=main)][workflow-ci]
![coverage-badge](https://raw.githubusercontent.com/superbox-dev/keba_keenergy/main/coverage-badge.svg)
![Typing: strict][typing-strict]
![Code style: Ruff][code-ruff]

Hai trovato un bug o hai un'idea? [Apri una issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).
Anche traduzioni e codice sono benvenuti, la
[guida per contribuire](https://superbox-dev.github.io/keba_keenergy/contributing) (in inglese) spiega come iniziare.

[workflow-ci]: https://github.com/superbox-dev/keba_keenergy/actions/workflows/ci.yml
[typing-strict]: https://img.shields.io/badge/typing-strict-green.svg
[code-ruff]: https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/charliermarsh/ruff/main/assets/badge/v1.json

## Donazione

<!--start-donation-->

Dedico molto tempo a questo progetto. Se ti piace, puoi sostenermi con una donazione.

[![GitHub Sponsors](https://img.shields.io/badge/GitHub-Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)][sponsors]
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)][kofi]
[![PayPal](https://img.shields.io/badge/PayPal-Donate-003087?style=for-the-badge&logo=paypal&logoColor=white)][paypal]

[sponsors]: https://github.com/sponsors/superbox-dev
[kofi]: https://ko-fi.com/superbox
[paypal]: https://www.paypal.biz/superboxdev

<!--end-donation-->
