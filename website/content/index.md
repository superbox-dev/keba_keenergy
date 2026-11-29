---
sidebar_position: 0
sidebar_label: Integration
slug: /
title: Home Assistant integration for KEBA KeEnergy heat pumps
description: >-
  Connect heat pumps with a KEBA KeEnergy control unit (M-TEC, ino, Windhager) to Home Assistant. Monitor and control
  heating circuits, hot water, buffer tanks and photovoltaics locally via the Web HMI.
---

The **KEBA KeEnergy** integration connects Home Assistant to heat pumps with a KEBA KeEnergy control unit. It reads
the values of the control unit, the heat pumps, heating circuits, hot water tanks, buffer tanks, solar circuits,
external heat sources and photovoltaics from the local Web HMI and lets you change operating modes, target
temperatures, heating curves and more.

:::note[Unofficial integration]

This is an unofficial community integration. It is not affiliated with or supported by KEBA or the manufacturer of
your heat pump. For support, open an [issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

:::

![Dashboard with the entities of a heat pump](../../assets/dashboard.png)

## Use cases

- Monitor temperatures, pressures, operating states and the energy consumption of your heat pump.
- Track the seasonal performance factor (SPF) of heating, cooling and hot water.
- Change the operating mode of the heating circuits or the hot water tank from a dashboard or an automation.
- Set the away date range from a calendar, e.g. for holidays.
- Use the excess energy of your photovoltaics system for heating and hot water.

## Supported devices

The integration works with heat pumps that provide a KEBA KeEnergy Web HMI. It is used with these manufacturers and
devices. Windhager biomass boilers with an InfoWIN control unit are not supported.

| Manufacturer                            | Tested control unit | Tested heat pump               |
|-----------------------------------------|---------------------|--------------------------------|
| [M-TEC](https://m-tec.at/)              | AP 420/H-A          | WPS-412-XHV                    |
|                                         | AP 440/H-A          | WPS26, WPS412, AHPA618, AHPC27 |
| [ino](https://www.ino-wp.de/)           | AP 440/H-A          | Bartl 4.0                      |
| [Windhager](https://www.windhager.com/) | AP 440/H-A          | Evo 9                          |

If your device works and is not in the list, or if it does not work, please open an
[issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose).

The integration creates a device for the control unit and one for each heat pump, heating circuit, solar circuit,
hot water tank, buffer tank, external heat source, switch valve, passive cooling and photovoltaics system of your
setup. All devices are linked to the control unit.

## Prerequisites

- Home Assistant 2026.11.0 or newer.
- Network access from Home Assistant to the Web HMI of the control unit.
- The username and password of the Web HMI, if the Web HMI requires a login (newer software versions).

## Installation

[![Open the repository in the Marketplace of your Home Assistant](https://my.home-assistant.io/badges/hacs_repository.svg)][redirect-hacs]

1. Go to **Settings** → **Marketplace**.
2. Search for **KEBA KeEnergy** and select **Install**.
3. Follow the setup that starts after the installation.

[redirect-hacs]: https://my.home-assistant.io/redirect/hacs_repository/?owner=superbox-dev&repository=keba_keenergy&category=integration

## Configuration

Home Assistant discovers AP 440 control units in your network automatically. To add the **KEBA KeEnergy**
integration manually, use this My button:

[![Open your Home Assistant instance and start setting up a new integration](https://my.home-assistant.io/badges/config_flow_start.svg)][redirect-config-flow]

Or go to **Settings** → **Devices & services**, select **+ Add integration** and search for **KEBA KeEnergy**.

| Parameter               | Description                                                                                                  |
|-------------------------|--------------------------------------------------------------------------------------------------------------|
| Host                    | The hostname or IP address of the Web HMI, without protocol and port, e.g. `10.0.0.100` or `ap4400.local`.   |
| Uses an SSL certificate | Enable it if the Web HMI is only reachable with `https://`. Self-signed certificates are accepted.           |
| Username                | The username of the Web HMI. Only asked if the Web HMI requires a login.                                     |
| Password                | The password of the Web HMI. Only asked if the Web HMI requires a login.                                     |

To change the host or the credentials later, select **Reconfigure** in the menu of the integration entry. A new IP
address of a discovered control unit is updated automatically.

[redirect-config-flow]: https://my.home-assistant.io/redirect/config_flow_start/?domain=keba_keenergy

## Options

To change the options, go to **Settings** → **Devices & services** → **KEBA KeEnergy** and select **Configure**.

| Option                            | Default | Description                                                                         |
|-----------------------------------|---------|-------------------------------------------------------------------------------------|
| Scan interval                     | 20 s    | Time between two updates, at least 20 seconds.                                      |

**Update multipliers** (collapsed): one multiplier per device type of your setup, e.g. control unit, heat pump or
hot water tank. A device type with the multiplier n is only updated every n-th scan interval (1 to 180, default 1).

**Display**:

| Option                            | Default | Description                                                                         |
|-----------------------------------|---------|-------------------------------------------------------------------------------------|
| Mixer position as percentage      | Off     | Show the mixers of the heating circuits and passive cooling as percentage.          |

The mixer sensors show `Open`, `Off` or `Closed` by default, and the position in percent as attribute
`position_percent`. With the option **Mixer position as percentage**, the same sensors show the position from
`-100` to `100` % as state, so that Home Assistant draws a graph and keeps long-term statistics. After a change of
the option, adapt your automations to the new states. When you turn it off again, Home Assistant reports the
missing state class under **Developer tools** → **Statistics**, where you can delete or keep the old statistics.

## Supported functionality

The entities depend on the setup of your heat pump. Values that your control unit or software version does not
provide are not created. Changes are written to the control unit, see [Known limitations](#known-limitations).

The names and states are translated into the 12 languages of the Web HMI: Czech, Danish, Dutch, English, French,
German, Italian, Latvian, Polish, Romanian, Slovenian and Spanish. Home Assistant uses its own language, other
languages show English.

### Control unit

| Type                        | Entities                                                                        |
|-----------------------------|---------------------------------------------------------------------------------|
| Select                      | Operating mode                                                                  |
| Sensors                     | Outdoor temperature, operating mode, pending alarms                             |
| Sensors (diagnostic)        | CPU and temporary memory usage, write operations this week, flash erase counter |
| Event                       | Alarm, see [Alarms](#alarms)                                                    |
| Switches                    | Remote maintenance, Modbus server (disabled by default)                         |
| Binary sensors (diagnostic) | Remote maintenance connection, remote maintenance server (disabled by default)  |

#### Remote access

The switch **Remote maintenance** grants KEBA or your installer remote access to the control unit, also when an
automation enables it. Only enable it when you want remote support. The switch **Modbus server** enables or disables the
Modbus TCP server of the control unit, disabling it disconnects other Modbus clients (e.g. an energy manager) at once.

The binary sensor **Remote maintenance connection** shows whether the control unit is connected to the remote
maintenance server, **Remote maintenance server** whether the control unit reaches it. Whether the connection also
shows an open remote session is not known yet.

These entities are updated every minute, independent of the scan interval, and only while at least one of them is
enabled. Switching them counts as a write operation.

#### Alarms

The integration shows the pending alarms of the control unit, the same list as on its display and in the Web HMI:

- **Repair issues**: one per pending alarm, with the number, the time and the text of the control unit in the language
  of Home Assistant, if the control unit provides it. Emergencies and errors are errors, warnings and infos are
  warnings. An issue disappears as soon as the alarm is no longer pending. Alarms that must be acknowledged are
  acknowledged on the control unit.
- **Pending alarms** sensor: the number of pending alarms, the attribute `alarms` lists them with `number`, `text`,
  `priority` and `time`.
- **Alarm** event: the event types `raised` and `cleared` with the attributes `number`, `component`, `instance`,
  `priority` (`emergency`, `error`, `warning` or `info`), `acknowledgeable`, `short_text`, `long_text` and
  `timestamp`. Alarms raised or cleared while Home Assistant was not running are reported once after the start.

The time of an alarm is the local time of the control unit. The alarms are read with every update, their texts only
while alarms are pending.

### Heat pump

| Type                | Entities                                                                                                                              |
|---------------------|---------------------------------------------------------------------------------------------------------------------------------------|
| Sensors             | State and substate, expansion valve position, pressures, pump, fan and compressor speeds                                              |
| Temperature sensors | Flow, return flow, source inlet and outlet, compressor inlet and outlet, condensation and evaporation, superheat                      |
| Power sensors       | Electrical, heating and hot water power, coefficient of performance (COP)                                                             |
| Energy sensors      | Thermal and electrical energy of heating, cooling and hot water, seasonal performance factor (SPF), electrical energy from PV surplus |
| Statistics          | Operating hours, maximum runtime and activation counter, also for PV surplus                                                          |
| Binary sensors      | Compressor, request, source, source actuator, source pressure, three-phase, frequency inverter, PV surplus                            |
| Number and switch   | Compressor power limit at night                                                                                                       |

### Heating circuit

| Type                | Entities                                                                                                                                |
|---------------------|-----------------------------------------------------------------------------------------------------------------------------------------|
| Climate             | HVAC mode (auto, heat or cool, off), target room temperature, HVAC action, presets, see [Climate](#climate)                             |
| Numbers             | Target room temperatures (day, night, away, offset, PV surplus), heating and cooling limits, heating and cooling curve offset and slope |
| Selects             | Operating mode, heating curve, cooling curve                                                                                            |
| Switches            | Use PV surplus, use heating and cooling curve table                                                                                     |
| Temperature sensors | Room temperature, dew point, flow and return flow temperatures, current setpoints                                                       |
| Sensors             | Room humidity, mixer, pump speed, heat and cool request, heating and cooling curve in use with its points                               |
| Binary sensor       | Pump                                                                                                                                    |

#### Climate

- The presets are auto, day, night, party and, for heating circuits, away.
- Auto follows the schedule. Day, night and party set the HVAC mode heat, party heats with the day temperature.
- Away sets the away date range of all heating circuits and the HVAC mode heat, the away temperature applies.
- The target room temperature is the one of the operating mode, a change of the preset shows it right away. Auto uses
  the day or night temperature of the week timer of the heating or cooling circuit. A heating circuit that heats and
  cools shows the new temperature after the next update.

### Hot water tank and buffer tank

| Type              | Entities                                                                     |
|-------------------|------------------------------------------------------------------------------|
| Water heater      | Operating mode, target temperature                                           |
| Numbers           | Target and backup temperatures, PV surplus target temperature and hysteresis |
| Select and switch | Operating mode, use PV surplus                                               |
| Sensors           | Current temperatures, fresh water module and circulation return temperature  |
| Binary sensors    | Heat request, cool request, hot water flow, circulation pump                 |

### Solar circuit, external heat source, passive cooling, switch valve and photovoltaics

| Component            | Entities                                                                                                                 |
|----------------------|--------------------------------------------------------------------------------------------------------------------------|
| Solar circuit        | Collector and consumer temperatures, pump speeds, power and energy, target temperatures, operating mode, priority switch |
| External heat source | Operating mode, target temperature, statistics, use PV surplus and minimum runtime                                       |
| Passive cooling      | Temperature, switch valve position, mixer and circulation pump                                                           |
| Switch valve         | Position                                                                                                                 |
| Photovoltaics        | Excess power, daily and total energy, PV surplus                                                                         |

## Actions

### `keba_keenergy.set_away_date_range`

Sets the away period of all heating circuits.

| Field          | Description                                         |
|----------------|-----------------------------------------------------|
| `config_entry` | The KEBA KeEnergy integration entry.                |
| `start_date`   | First day of the away period, e.g. `2026-01-01`.    |
| `end_date`     | Last day of the away period, e.g. `2026-01-14`.     |

### `keba_keenergy.set_heating_curve_points`

Sets the points of a heating or cooling curve.

| Field           | Description                                                                                        |
|-----------------|----------------------------------------------------------------------------------------------------|
| `config_entry`  | The KEBA KeEnergy integration entry.                                                               |
| `heating_curve` | The name of the curve as shown in the heating or cooling curve select, e.g. `HC1` or `HC FBH`.     |
| `points`        | 1 to 16 points, each with an `outdoor` (-40 to 40 °C) and a `flow` (10 to 90 °C) temperature.      |

```yaml
action: keba_keenergy.set_heating_curve_points
data:
  config_entry: 0123456789abcdef0123456789abcdef
  heating_curve: HC1
  points:
    - outdoor: 20
      flow: 20
    - outdoor: 0
      flow: 30
    - outdoor: -20
      flow: 40
```

## Examples

The entity IDs start with `<platform>.keba_keenergy_` followed by the serial number of the control unit, the device
type and the entity key. The examples use the serial number `12345678`, replace it with the one of your device. You
find the entity ID in the entity settings.

### Set the away date range from a calendar

This [blueprint][away-range-blueprint] sets the away date range when a calendar event with a keyword in its
description starts, e.g. a holiday.

![Blueprint to set the away date range](../../assets/blueprint-set-away-mode.png)

[away-range-blueprint]: https://raw.githubusercontent.com/superbox-dev/keba_keenergy/refs/heads/main/blueprints/automation/keba_keenergy/set_away_date_range.yaml

### Temperature delta templates

A template sensor for the delta between the source input and output temperature of the heat pump:

```yaml
template:
  - sensor:
      - name: Heat pump source temperature delta
        unique_id: heat_pump_source_temperature_delta
        state: >-
          {% set input = states("sensor.keba_keenergy_12345678_heat_pump_source_input_temperature")|float(0) %}
          {% set output = states("sensor.keba_keenergy_12345678_heat_pump_source_output_temperature")|float(0) %}
          {{ (input - output)|round(2) }}
        icon: mdi:thermometer
        unit_of_measurement: °C
        device_class: temperature
        state_class: measurement
```

The same works for the flow and return flow temperature of the heat pump or of the heating circuits:

```yaml
template:
  - sensor:
      - name: Heat pump flow and return temperature delta
        unique_id: heat_pump_flow_and_return_temperature_delta
        state: >-
          {% set flow = states("sensor.keba_keenergy_12345678_heat_pump_flow_temperature")|float(0) %}
          {% set return_flow = states("sensor.keba_keenergy_12345678_heat_pump_return_flow_temperature")|float(0) %}
          {{ (flow - return_flow)|round(2) }}
        icon: mdi:thermometer
        unit_of_measurement: °C
        device_class: temperature
        state_class: measurement
```

### Notify about alarms

A notification for every raised alarm of the control unit:

```yaml
automation:
  - alias: Notify about heat pump alarms
    triggers:
      - trigger: event.received
        target:
          entity_id: event.keba_keenergy_12345678_alarm
        options:
          event_type: raised
    actions:
      - action: notify.notify
        data:
          title: "Heat pump alarm {{ trigger.to_state.attributes.number }}"
          message: "{{ trigger.to_state.attributes.long_text }}"
```

### Outdoor temperature chart

A chart of the outdoor temperature with the [Mini Graph Card](https://github.com/kalkih/mini-graph-card). The color
of the line follows the temperature.

![Outdoor temperature chart](../../assets/chart-outdoor-temperature.png)

```yaml
type: custom:mini-graph-card
name: Outdoor temperature
entities:
  - entity: sensor.keba_keenergy_12345678_outdoor_temperature
    name: Temperature
line_width: 3
hour24: true
points_per_hour: 12
show:
  labels: false
  extrema: true
color_thresholds:
  - value: -10
    color: "#0020E7"
  - value: 0
    color: "#008EE7"
  - value: 10
    color: "#00E7DD"
  - value: 20
    color: "#00E758"
  - value: 25
    color: "#BEE700"
  - value: 30
    color: "#E79700"
  - value: 35
    color: "#E73700"
```

## Data updates

The integration polls the Web HMI every 20 seconds by default, see [Options](#options). With the update multipliers,
slowly changing values, e.g. of the control unit, can be updated less often to reduce the load on the Web HMI.

The devices and entities are detected when the integration is set up. After you change the setup of your heat pump,
reload the integration. Devices that the control unit no longer provides, e.g. a removed buffer tank, are removed
with their entities.

Like the Web HMI, the integration does not create sensors that are not configured on the control unit, and shows
sensors with an invalid value (e.g. not connected) as unknown.

A value the integration doesn't know yet, e.g. a new state of a newer firmware, is shown as unknown as well. All other
entities keep working, a warning in the log names the value, please report it.

## Known limitations

- The control unit stores every change in its flash memory, which only allows a limited number of write operations.
  Avoid automations that change values very often. Only changed values are written, quick changes of numbers and
  target temperatures once. The sensor **Write operations this week** shows what was written, above 30 writes a week
  Home Assistant shows a repair issue. See [Issue #23](https://github.com/superbox-dev/keba_keenergy/issues/23).
- The HVAC action of a heating circuit follows the heat pumps, the control unit does not provide which heat pump
  supplies it. A heating circuit supplied by a buffer tank shows idle while the heat pumps are in standby.
- Only values that the Web HMI provides are supported. Missing values have to be added to the
  [KEBA KeEnergy API](https://github.com/superbox-dev/keba_keenergy_api) first.

## Troubleshooting

- **Failed to connect**: enter the hostname or IP address without protocol and port. Correct: `10.0.0.100`.
  Incorrect: `10.0.0.100:443` or `https://ap4400.local`. If the Web HMI only works with `https://`, enable
  **Uses an SSL certificate**.
- **Invalid authentication**: check that you can log in to the Web HMI in the browser with the same username and
  password.
- **Missing entities**: entities are only created for values that your control unit provides. Reload the integration
  after a change of your heat pump setup.
- **Unknown sensors**: the sensor has no valid value, e.g. it is not connected. The Web HMI shows `-` as well.

If the problem persists, [enable debug logging][debug-logs], reproduce the problem and open an
[issue](https://github.com/superbox-dev/keba_keenergy/issues/new/choose) with the log, the
[diagnostics][debug-logs] (**Download diagnostics** in the menu of the integration entry, the host, the credentials
and the serial number are removed), the Web HMI software version
(**Service** → **Systeminformationen** → **Software**) and the device hardware name
(**Service** → **Systeminformationen** → **Gerät**).

[debug-logs]: https://www.home-assistant.io/docs/configuration/troubleshooting/#debug-logs-and-diagnostics

## Removing the integration

This integration follows standard integration removal.

1. Go to **Settings** → **Devices & services** and select **KEBA KeEnergy**.
2. Select the three dots ⋮ of the entry and select **Delete**.
3. To remove the files as well, remove the integration in the Marketplace and restart Home Assistant.
