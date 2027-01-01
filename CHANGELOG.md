# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Added the values of external heat pumps to the diagnostics. ([Issue #160][issue-160])

### Fixed

- Fixed the unavailable climate entities of setups without a heat pump. ([Issue #137][issue-137])
- Fixed the failed setup on older firmware of the control unit. ([Issue #161][issue-161])

[issue-137]: https://github.com/superbox-dev/keba_keenergy/issues/137
[issue-160]: https://github.com/superbox-dev/keba_keenergy/issues/160
[issue-161]: https://github.com/superbox-dev/keba_keenergy/issues/161

<!--start-->

## [1.13.0] - 2026-12-05

### Added

- Added translations for Czech, Danish, Dutch, French, Italian, Latvian, Polish, Romanian, Slovenian and
  Spanish. ([Issue #106][issue-106])
- Added the software version, hardware variant, last update and pending alarms to the diagnostics.
  ([Issue #75][issue-75])

### Changed

- Showed the software version and hardware revision of the control unit on its device.
  ([Issue #75][issue-75])

### Fixed

- Fixed the missing points of the curve sensors after selecting another curve. ([Issue #114][issue-114])

[issue-75]: https://github.com/superbox-dev/keba_keenergy/issues/75
[issue-114]: https://github.com/superbox-dev/keba_keenergy/issues/114

## [1.12.2] - 2026-11-17

### Added

- Added descriptions to the SSL field and the update multipliers.

### Changed

- Changed the RAM sensors to the device class `data_size`.

### Fixed

- Fixed the missing long-term statistics of the mixer flow temperature of the passive cooling.
- Fixed the missing host in the title of discovered devices.
- Fixed failing updates on values the integration doesn't know. ([Issue #102][issue-102], [Issue #103][issue-103])
- Fixed the Home Assistant warning about the unit of the compressor power limit at night. ([Issue #104][issue-104])
- Fixed missing heat meter sensors of heat pumps that calculate the heat. ([Issue #102][issue-102])
- Fixed untranslated German texts and texts that differed from Home Assistant. ([Issue #106][issue-106])

[issue-102]: https://github.com/superbox-dev/keba_keenergy/issues/102
[issue-103]: https://github.com/superbox-dev/keba_keenergy/issues/103
[issue-104]: https://github.com/superbox-dev/keba_keenergy/issues/104
[issue-106]: https://github.com/superbox-dev/keba_keenergy/issues/106

## [1.12.0] - 2026-11-12

### Added

- Added the HVAC actions `defrosting` and `preheating` to the heating circuits, shown while a heat pump defrosts or
  preheats. ([Issue #84][issue-84])
- Added switches for remote maintenance and the Modbus server, and remote maintenance connectivity sensors.
  ([Issue #76][issue-76])
- Added repair issues, a sensor and an event for the pending alarms of the control unit. ([Issue #74][issue-74])
- Added an option to show the mixer positions as percentage. ([Issue #89][issue-89])

### Changed

- Required Home Assistant 2026.11.0 or newer. ([Issue #90][issue-90])
- Grouped the options into the sections update multipliers and display.
- Changed the requirement to `keba_keenergy_api` 3.0, an update reads all values with one request, the curves of
  the heating circuits separately and only those in use. ([Issue #77][issue-77])
- Changed the attributes `lower_limit` and `upper_limit` to numbers, only writable values have them.
  ([Issue #77][issue-77])
- Changed more sensors and binary sensors to use the message IDs of the control unit, unused values are unknown or
  not created. Optional components (e.g. room sensor, mixer, pump, fresh water module) are detected by their message
  ID instead of the options of the control unit. ([Issue #77][issue-77])
- Changed the names and display precision of the sensors, binary sensors and numbers. ([Issue #87][issue-87])
- Changed the sensor states to the unrounded values of the control unit, Home Assistant rounds them for the display.
  ([Issue #77][issue-77])
- Changed the unit of the energies of the solar circuits and photovoltaics to `J` and of the operating times and
  maximum runtimes of the heat pumps and external heat sources to `s`, shown in `kWh` and `h`. Existing sensors keep
  their unit. ([Issue #77][issue-77])
- Changed the display precision of the pump speeds, the room humidity and the fresh water module temperature to two
  decimals, of the CPU usage to one and of the RAM usage and the flash erase counter to none. ([Issue #77][issue-77])
- Changed the options of the curve selects to follow the curves of the control unit after every update, without a
  reload.
- Changed the name of the action `set_heating_curve_points` to `Set curve points`, it also sets cooling curves.
  ([Issue #85][issue-85])
- Changed the sensor `weekly_write_count` to reset at midnight of a new week, also without an update or a write.
- Changed the preset `away` to switch a heating circuit that is off or follows the schedule to the day operating
  mode, it heats after the end of away. A manual operating mode is kept.
- Changed the target temperature of a heating circuit to the one of the operating mode (day, night, party, away, in
  `auto` from the week timer), shown right away after a change of the preset or the HVAC mode. Circuits that heat
  and cool, or `auto` without week timers, show the selected target temperature of the control unit after the next
  update.

### Removed

- Removed the attribute `message_id` of the sensors and binary sensors, the message IDs are in the diagnostics.
  ([Issue #77][issue-77])

### Fixed

- Showed the HVAC action `heating` only while a heat pump heats, newer software versions keep the heat request on
  during the whole heating period. ([Issue #84][issue-84])
- Showed the preset `away` right away, not only after the next update.
- Showed no preset for a heating circuit that is off or in external or room control mode, instead of `home`.
- Ended the away date range also with the HVAC modes `heat` and `off`, not only with `auto` and the presets.
- Wrote the HVAC mode `heat` only if it changes, it switched the presets `sleep` and `boost` to `comfort`.
- Discarded a pending target temperature if the preset or the HVAC mode changes, it was written as offset to the
  new operating mode.
- Wrote the same away date range only once, also if it is set again before the next update.
- Added the attribute `points` to the sensor `cooling_curve`, like `heating_curve`.
- Showed the points written with `set_heating_curve_points` in `heating_curve` and `cooling_curve` right away.
- Offered the cooling modes in the select `operating_mode` of the control unit if any heat pump can cool, not only
  the first one.
- Rejected config entries of other integrations in the actions with a translated error.
- Raised a translated error for an invalid time zone of the control unit in the preset `away` and the action
  `set_away_date_range`.
- Stored the scan interval and the update multipliers of the options as integers, not as decimal numbers.
- Counted only successful writes in the sensor `weekly_write_count`.
- Showed the repair issue for frequent writes again after a restart if the weekly limit is still exceeded.
- Fixed the deprecation warnings of the climate and water heater entities in Home Assistant 2026.11.
  ([Issue #90][issue-90])

[issue-74]: https://github.com/superbox-dev/keba_keenergy/issues/74
[issue-76]: https://github.com/superbox-dev/keba_keenergy/issues/76
[issue-77]: https://github.com/superbox-dev/keba_keenergy/issues/77
[issue-84]: https://github.com/superbox-dev/keba_keenergy/issues/84
[issue-85]: https://github.com/superbox-dev/keba_keenergy/issues/85
[issue-87]: https://github.com/superbox-dev/keba_keenergy/issues/87
[issue-89]: https://github.com/superbox-dev/keba_keenergy/issues/89
[issue-90]: https://github.com/superbox-dev/keba_keenergy/issues/90

## [1.11.0] - 2026-10-28

### Added

- Added diagnostics. The host, the credentials and the serial number are redacted.
- Updated the IP address of a configured control unit when Home Assistant discovers it with a new IP address.
  A configured hostname is kept.
- Removed the devices that the control unit no longer provides (e.g. a removed buffer tank) with their entities
  when the integration is set up.
- Added a preview image to the documentation for links shared on social media.
- Added the diagnostic sensor `weekly_write_count` to the control unit with the write operations of the current week.
  The attribute `writes` shows how often each value was written, e.g. `heat_circuit_1.target_temperature_offset`.
  ([Issue #71][issue-71])
- Added the diagnostic sensor `flash_erase_counter` (disabled by default) to the control unit with the long-term
  wear of the flash memory, which also counts writes from the Web HMI and the display. ([Issue #71][issue-71])
- Added the state `source_flush` to the heat pump sensor `state` and the operating mode `flue` to the external heat
  source sensor and select `operating_mode`. The select only offers `flue` if the external heat source has emissions.
  ([Issue #72][issue-72])

### Changed

- Required `keba_keenergy_api` 2.14.0, which needs fewer requests to set up the integration.
- Moved the documentation to Docusaurus on <https://superbox-dev.github.io/keba_keenergy/>, styled after the
  integration pages of Home Assistant, with all information on one page. The domain `superbox.one` is no longer used.
- Shortened the `README.md` to the installation and moved the details to the documentation.
- Linked the GitHub release notes to the matching section of the changelog.
- Extended the issue templates with the environment and debug logs.
- Moved the static entity icons to `icons.json`. The icons are unchanged, but the entities no longer have an `icon`
  state attribute.
- Wrote the HVAC mode of a heating circuit only if it differs from the current operating mode.
- Translated the error message of failed data updates.
- Requested the time zone of the Web HMI for a preset mode change of a heating circuit only if the away date range
  changes.
- Provided the exact values of the energy, operating time and runtime sensors that are converted to kWh and hours,
  instead of rounding them to two decimals. They are still displayed with two decimals.
- Wrote the points of the `keba_keenergy.set_heating_curve_points` action only if they differ from the points of the
  heating curve.
- Showed the documentation only in the light theme with the colors of the integration pages on home-assistant.io,
  the "My Home Assistant" button to add the integration below the logo and a wider right column on smaller
  screens.
- Focused the search of the documentation with `/` instead of `Ctrl`/`Cmd` + `K`, styled the search like
  home-assistant.io and made the header translucent.

### Fixed

- Fixed entities showing a new value until the next update, although writing it to the control unit failed.
- Fixed a new value of an entity jumping back to the previous value until the next update, if the value was set
  while the integration was reading the values of the control unit.
- Fixed the error `Platform keba_keenergy does not generate unique IDs` in the log of heating circuits with
  cooling and photovoltaics, the number `excess_energy_cooling_limit_day` was defined twice.
- Fixed the missing translations of the states of the `excess_energy_mode` and `mixer_position` sensors.
- Fixed the missing state icons of the operating mode sensors since 1.10.0.
- Fixed the away date range being written to the control unit even if it did not change. ([Issue #23][issue-23])
- Fixed the target temperature of a hot water tank being written to the control unit even if it did not change.
- Fixed an error of the climate entity if a heating circuit is in the operating mode `external` or `room_control`.
- Fixed a pending change of a number, climate or water heater entity being written after the integration was
  unloaded.
- Fixed an untranslated error of the `keba_keenergy.set_heating_curve_points` action if the Web HMI is not reachable.
- Fixed an untranslated error of the `keba_keenergy.set_away_date_range` action for an invalid date.
- Fixed the weekly write counter and the repair issue for frequent write operations being shared by all control
  units. Each control unit now has its own counter and repair issue, which names the control unit. The counter is
  reset at the start of a week without a write operation. After the update, the counter starts at 0.
  ([Issue #71][issue-71])
- Fixed an error of number, climate and water heater entities if the Web HMI provides no limits.
- Fixed a second switch `Use cooling curve` for heating circuits that heat and cool. Both switches changed the same
  setting, so these heating circuits now only have the switch `Use heating curve`. The switch `Use cooling curve` of
  such a heating circuit is no longer provided and can be deleted.
- Fixed the entity ID of the switch `Use cooling curve`, which ended in `use_heating_curve` instead of
  `use_cooling_curve`. Only newly added switches get the new entity ID, existing ones keep theirs.
- Fixed the icon of the climate entity, which showed off for a heating circuit in the HVAC mode `auto`, `cool` or
  `heat_cool`. The icon is now in `icons.json`, so the climate entities no longer have an `icon` state attribute.
- Fixed the `keba_keenergy.set_heating_curve_points` action accepting an empty list of points, which wrote a heating
  curve with 7 points of 0 °C.
- Fixed an error with a traceback in the log if a delayed write of a number, climate or water heater entity failed,
  e.g. of a temperature set with a slider. It is logged as a warning now.
- Fixed values of sensors and failure inputs that the control unit reports as not in use, like the Web HMI. Sensors
  that are not configured (message ID `10`) are no longer created and their existing entities are removed when the
  integration is set up. Sensors with an invalid value (any other message ID than `0`), such as a failure of the
  binary sensor `has_compressor_failure` without a connected input, are now unknown. The climate and water heater
  entities are still created, but leave out the current temperature and humidity (e.g. `current_temperature`) if
  their sensor is not in use. The sensors and binary sensors have the message ID of the control unit as
  attribute `message_id` (`0` means in use), which is read with one more request per update. ([Issue #67][issue-67])
- Fixed the update failing while the heat pump is in the state source flush or an external heat source is in the
  operating mode flue. ([Issue #72][issue-72])
- Fixed entity names and state translations that differed from the texts of the Web HMI, e.g. `Compressor power` is
  now `Electrical power`, `Compressor speed (night)` is now `Compressor power limit (night)` and the solar circuit
  sensors `current_temperature` are now `Consumer temperature`. The control unit sensor `ram_usage` is now
  `Temporary memory usage` and the heating circuit, buffer tank and hot water tank sensors `excess_energy_mode` are
  now `PV surplus state`. The heat pump and external heat source binary sensors `consuming_excess_energy` are now
  `Using PV surplus`, so they differ from `PV surplus` of photovoltaics.
  In English, the heat pump states `Flow` / `Inflow` are now `Pre-run` / `Post-run`. The off states of the heat and
  cool request sensors only name the cause like the Web HMI, e.g. `Off (room temperature)`, the causes of `flow_off`
  and `inflow_off` were swapped. The sensors of the operating modes have the texts of the selects, e.g. `Schedule`
  instead of `Auto` for the hot water tank. Entity IDs, unique IDs and states are unchanged.
  ([Issue #72][issue-72])
- Fixed the number `min_runtime_excess_energy` of the external heat source, which showed and wrote the seconds of
  the control unit as minutes. It now converts them to minutes (0 to 180 min). Values set via Home Assistant before
  were 60 times too small and have to be set again. ([Issue #80][issue-80])

### Security

- Removed the serial number of the control unit from the debug log of the discovery and of removed devices.

[issue-67]: https://github.com/superbox-dev/keba_keenergy/issues/67
[issue-71]: https://github.com/superbox-dev/keba_keenergy/issues/71
[issue-72]: https://github.com/superbox-dev/keba_keenergy/issues/72
[issue-80]: https://github.com/superbox-dev/keba_keenergy/issues/80

## [1.10.4] - 2026-09-30

### Changed

- Required Home Assistant 2026.9.4 or newer.

### Fixed

- Fixed Home Assistant device registry deprecation warnings by linking the devices to the control unit with
  `via_device_id` instead of `via_device`.
- Fixed an error when opening the options if the control unit has no photovoltaics. ([Issue #66][issue-66])

[issue-66]: https://github.com/superbox-dev/keba_keenergy/issues/66

## [1.10.3] - 2026-07-28

### Fixed

- Required Home Assistant 2026.7.0 or newer, which includes `aiohttp` 3.14 with `encode_basic_auth()`.
  ([Issue #65][issue-65])

[issue-65]: https://github.com/superbox-dev/keba_keenergy/issues/65

## [1.10.2] - 2026-07-18

### Changed

- Updated `keba_keenergy_api` to 2.12.2. ([Issue #63][issue-63])

### Fixed

- Fixed the missing "Auto cool" option of the control unit operating mode select. ([Issue #60][issue-60])

[issue-60]: https://github.com/superbox-dev/keba_keenergy/issues/60
[issue-63]: https://github.com/superbox-dev/keba_keenergy/issues/63

## [1.10.1] - 2026-05-21

### Fixed

- Fixed the missing translation of the photovoltaics device.
- Fixed the missing API error message and improved the error logging. ([Issue #59][issue-59])
- Fixed API requests for values that the control unit or its software version does not provide. These values are
  now filtered before the first update. ([Issue #59][issue-59])

[issue-59]: https://github.com/superbox-dev/keba_keenergy/issues/59

## [1.10.0] - 2026-05-19

### Added

- Added numbers and sensors for the heating limits (day and night) of the heating circuits. ([Issue #46][issue-46])
- Added support for heating circuits with active or passive cooling: the climate entity supports the cool mode, and
  the heating circuits got the cooling curve select, the cooling curve offset and slope, the cooling limits, the
  target room cooling temperatures and the cool request sensor. ([Issue #47][issue-47])
- Added the passive cooling device with temperature, switch valve position, circulation pump speed and mixer
  sensors. ([Issue #47][issue-47])
- Added the sensor "Return flow temperature (mixer)" to the heating circuit.
- Added the photovoltaics device with the sensors "Excess power", "Daily energy" and "Total energy".
  ([Issue #55][issue-55])
- Added the entities to use the excess energy (PV surplus) of photovoltaics: "PV surplus" binary sensors, "Use PV
  surplus" switches, target temperatures, hystereses and heating and cooling limits for PV surplus, the electricity
  consumption from PV surplus and the operating hours, maximum runtime and activation counter during PV surplus.
  ([Issue #55][issue-55])
- Added the sensor "Mixer" and the binary sensor "Pump state" to the heating circuit. ([Issue #57][issue-57])
- Added attributes to the mixer position sensor. ([Issue #58][issue-58])

### Changed

- Required Python 3.14 and Home Assistant 2026.3.0 or newer.
- Updated `keba_keenergy_api` to 2.12.0.
- Hid the sensors that are not available in the heat pump setup, e.g. room temperature, room humidity, mixer, pump,
  return flow temperature, fresh water module and outdoor temperature. ([Issue #47][issue-47])
- Moved the coefficient of performance, the seasonal performance factors and other technical sensors to the
  diagnostic entity category.
- Renamed the heat pump sensor "Circulation pump" to "Circulation pump speed". Existing entity IDs are not changed.
- Updated the English and German translations.

### Fixed

- Fixed the state of the control unit "Operating mode" select being updated with a delay.
- Fixed connection failures with `.local` hostnames by using IPv4 for the HTTP client.
- Fixed duplicate entities.
- Fixed the wrong detection of the heating circuit pump. ([Issue #57][issue-57])

[issue-46]: https://github.com/superbox-dev/keba_keenergy/issues/46
[issue-47]: https://github.com/superbox-dev/keba_keenergy/issues/47
[issue-55]: https://github.com/superbox-dev/keba_keenergy/issues/55
[issue-57]: https://github.com/superbox-dev/keba_keenergy/issues/57
[issue-58]: https://github.com/superbox-dev/keba_keenergy/issues/58

## [1.9.1] - 2026-04-03

### Security

- Updated `keba_keenergy_api` to 2.10.2, which updates `aiohttp` from 3.13.3 to 3.13.4.
  ([CVE-2026-34513][CVE-2026-34513])

[CVE-2026-34513]: https://github.com/advisories/GHSA-hcc4-c3v8-rx92

## [1.9.0] - 2026-03-15

### Added

- Added the "Scan interval" option and an update multiplier option for each device type, to update the values of a
  device only every n-th scan interval. The options only show the device types of the heat pump setup.
  ([Issue #30][issue-30])
- Added the sensor "Pump speed" to the heating circuit. ([Issue #34][issue-34])
- Added reauthentication. If the Web HMI rejects the credentials, Home Assistant asks for the new credentials.
  ([Issue #35][issue-35])
- Added the reconfiguration flow to change the host and the credentials. ([Issue #35][issue-35])

### Changed

- Implemented rules of the Home Assistant [integration quality scale][qs-checklist]: `runtime-data`,
  `config-entry-unloading`, `action-setup`, `parallel-updates`, `entity-category`, `icon-translations`,
  `strict-typing` and descriptions for all config flow fields. ([Issue #35][issue-35])
- Added support for Python 3.14.
- Updated `keba_keenergy_api` to 2.10.1.

[qs-checklist]: https://developers.home-assistant.io/docs/core/integration-quality-scale/rules/
[issue-30]: https://github.com/superbox-dev/keba_keenergy/issues/30
[issue-34]: https://github.com/superbox-dev/keba_keenergy/issues/34
[issue-35]: https://github.com/superbox-dev/keba_keenergy/issues/35

## [1.8.1] - 2026-02-20

### Fixed

- Fixed the missing names of the heating curves. ([Issue #36][issue-36])

[issue-36]: https://github.com/superbox-dev/keba_keenergy/issues/36

## [1.8.0] - 2026-02-17

### Added

- Added the sensors "Target overheating", "Current overheating" and "Expansion valve position" to the heat pump.
  ([Issue #29][issue-29])
- Added the sensor "Circulation return temperature" (disabled by default) and the binary sensor "Circulation pump
  state" to the hot water tank. ([Issue #24][issue-24])
- Added the select "Heating curve", the numbers "Heating curve offset" and "Heating curve slope" and the switch "Use
  heating curve" to the heating circuit. ([Issue #24][issue-24])
- Added the `set_heating_curve_points` action to set up to 16 points of a heating curve. ([Issue #24][issue-24])
- Added the sensor "Heating curve" with the points of the heating curve as attributes. ([Issue #28][issue-28])

### Changed

- Updated `keba_keenergy_api` to 2.9.0.
- Rejected an end date before the start date in the `set_away_date_range` action.
- Translated the error messages of the actions and of failed write requests.
- Added a default display precision to the sensors without a unit.
- Improved the entity icons and disabled some rarely used entities by default.
- Updated the English and German translations.

### Fixed

- Fixed the unit of the solar circuit sensors "Heating energy" and "Daily energy", which showed J as kWh.
  ([Issue #32][issue-32])
- Fixed the translation of the switch valve position. ([Issue #31][issue-31])

[issue-24]: https://github.com/superbox-dev/keba_keenergy/issues/24
[issue-28]: https://github.com/superbox-dev/keba_keenergy/issues/28
[issue-29]: https://github.com/superbox-dev/keba_keenergy/issues/29
[issue-31]: https://github.com/superbox-dev/keba_keenergy/issues/31
[issue-32]: https://github.com/superbox-dev/keba_keenergy/issues/32

## [1.7.0] - 2026-01-31

### Added

- Added the `set_away_date_range` action to set the away period of the heating circuits. ([Issue #20][issue-20])
- Added a [blueprint][blueprint] to set the away date range from a calendar event. ([Issue #20][issue-20])
- Added a repair issue if more than 30 write operations are performed in a week, because frequent writes reduce
  the lifetime of the flash memory of the control unit. The counter is kept across restarts. ([Issue #23][issue-23])

### Changed

- Wrote values only if they changed, and wrote changes of numbers, target temperatures and the climate entity after
  a short delay, so several quick changes result in one write operation. ([Issue #23][issue-23])
- Disabled the numbers that are rarely changed by default. ([Issue #23][issue-23])
- Updated `keba_keenergy_api` to 2.8.1.
- Changed the documentation link to <https://superbox.one>.

### Fixed

- Fixed the missing English translations.

[blueprint]: https://superbox-dev.github.io/keba_keenergy/#set-the-away-date-range-from-a-calendar
[issue-20]: https://github.com/superbox-dev/keba_keenergy/issues/20
[issue-23]: https://github.com/superbox-dev/keba_keenergy/issues/23

## [1.6.1] - 2026-01-24

### Added

- Added the sensor "Target room temperature (selected)" to the heating circuit. It always shows the current target
  temperature (day, night, ...) without the offset.

### Changed

- Updated `keba_keenergy_api` to 2.8.0.

### Fixed

- Fixed the slow update of entities after a change, e.g. of the operating mode or the preset mode of the climate
  entity.
- Fixed the wrong target temperature of the climate entity. ([Issue #19][issue-19])
- Fixed the preset mode "away" of the climate entity. ([Issue #21][issue-21])

[issue-19]: https://github.com/superbox-dev/keba_keenergy/issues/19
[issue-21]: https://github.com/superbox-dev/keba_keenergy/issues/21

## [1.6.0] - 2026-01-18

### Added

- Added support for switch valves.
- Added the diagnostic binary sensors "Compressor", "Source actuator", "Source", "Source pressure", "Three-phase" and
  "Variable drive frequency" to the heat pump to show failures.

### Changed

- Read values that never change, e.g. the number of heating circuits, only once on setup.
- Skipped API requests that the KEBA software version does not support.
- Updated `keba_keenergy_api` to 2.7.0.

## [1.5.0] - 2026-01-11

### Added

- Added support for buffer tanks.
- Added the sensors "Source pump speed", "Vaporization temperature", "Condensation temperature" and "Substate" to the
  heat pump.
- Added the number "Compressor speed (night)" and the switch "Compressor speed limit (night)" to the heat pump.
- Added the switch "Priority 1 before 2" to the solar circuit.

### Changed

- Enabled more sensors by default.
- Updated `keba_keenergy_api` to 2.6.0.

### Fixed

- Fixed the authentication with umlauts in the credentials.

## [1.4.0] - 2026-01-03

### Added

- Added support for solar circuits.

### Changed

- Updated `keba_keenergy_api` to 2.4.0.

## [1.3.1] - 2025-12-09

### Fixed

- Fixed the missing heat request states of the heating circuit in the HVAC action of the climate entity.

## [1.3.0] - 2025-10-29

### Added

- Added the diagnostic sensors "CPU usage", "WebView CPU usage", "WebServer CPU usage", "Control CPU usage",
  "RAM usage" and "Free RAM" to the control unit.

### Changed

- Attached `keba_keenergy.zip` to the GitHub releases, HACS installs the integration from it.

## [1.2.2] - 2025-10-19

### Changed

- Requested only the values that the hardware and software version of the Web HMI support.
- Removed the discovery of AP 420 control units.
- Updated `keba_keenergy_api` to 2.3.1.
- Updated the English and German translations.

### Fixed

- Fixed API errors for devices that are not installed, e.g. if there is no external heat source.

## [1.2.1] - 2025-10-15

### Added

- Added the discovery of AP 420 control units and of all AP 440 control units.

### Changed

- Logged the authentication check of the config flow as debug message instead of error.

### Fixed

- Fixed requests to API endpoints that some control units, e.g. AP 420/H-A, do not support.

## [1.2.0] - 2025-10-15

### Added

- Added the username and password for Web HMIs with login, required by newer software versions.
- Added the number "Target room temperature (offset)" to the heating circuit.
- Added support for external heat sources with operating mode, target temperature, heat request, operating hours,
  maximum runtime and activation counter.
- Added the sensors "Operating hours", "Maximum runtime" and "Activation counter" to the heat pump.
- Added the flow and return flow temperature sensors of the heating circuits.
- Added the manufacturer "ino" to the device info.

### Changed

- Disabled the sensors that not all heat pumps support by default.
- Disabled the SSL certificate verification, because newer software versions of the Web HMI use self-signed
  certificates.
- Changed the device class of the operating hours to duration.
- Updated `keba_keenergy_api` to 2.2.0.
- Updated the English and German translations.

### Removed

- Removed the entities to limit the compressor speed at night, for compatibility with older software versions.

### Fixed

- Fixed the state class of sensors.

## [1.1.0] - 2025-09-30

### Added

- Added the energy management sensors to the heat pump, e.g. power, energy, electricity consumption and coefficient
  of performance.
- Added selects for the operating modes of the control unit, heating circuits and hot water tanks.
- Added the number and switch to limit the compressor speed at night.
- Added the sensors "Hot water flow", "Fresh water module temperature" and "Flow temperature setpoint".
- Added the heat request state "Off (room temperature reached)" of the heating circuit.

### Changed

- Translated the manufacturer and model name of the heat pump device.
- Logged API errors as errors instead of debug messages.
- Updated `keba_keenergy_api` to 2.0.0.
- Updated the English and German translations.

### Fixed

- Fixed the slow update after changing a number.
- Fixed the upper target temperature of the water heater.

## [1.0.1] - 2025-09-12

### Added

- Added German translations, also for the heating circuit and hot water tank devices.

### Fixed

- Fixed the wrong unit of the room humidity sensor.

## [1.0.0] - 2025-09-01

### Added

- Added the config flow with host and SSL, and the discovery of AP 440 control units.
- Added the control unit, heat pump, heating circuit and hot water tank devices.
- Added the climate entities of the heating circuits and the water heater entities of the hot water tanks.
- Added the numbers for the target temperatures of the heating circuits (day, night, holiday) and the hot water tanks.
- Added the sensors for the outdoor temperature, the operating modes, the heat pump state, temperatures, pressures
  and compressor, and the binary sensor for the heat request.

[Unreleased]: https://github.com/superbox-dev/keba_keenergy/compare/v1.13.0...HEAD
[1.13.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.12.2...v1.13.0
[1.12.2]: https://github.com/superbox-dev/keba_keenergy/compare/v1.12.0...v1.12.2
[1.12.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.11.0...v1.12.0
[1.11.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.10.4...v1.11.0
[1.10.4]: https://github.com/superbox-dev/keba_keenergy/compare/v1.10.3...v1.10.4
[1.10.3]: https://github.com/superbox-dev/keba_keenergy/compare/v1.10.2...v1.10.3
[1.10.2]: https://github.com/superbox-dev/keba_keenergy/compare/v1.10.1...v1.10.2
[1.10.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.10.0...v1.10.1
[1.10.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.9.1...v1.10.0
[1.9.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.9.0...v1.9.1
[1.9.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.8.1...v1.9.0
[1.8.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.8.0...v1.8.1
[1.8.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.7.0...v1.8.0
[1.7.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.6.1...v1.7.0
[1.6.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.6.0...v1.6.1
[1.6.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.5.0...v1.6.0
[1.5.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.4.0...v1.5.0
[1.4.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.3.1...v1.4.0
[1.3.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.3.0...v1.3.1
[1.3.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.2.2...v1.3.0
[1.2.2]: https://github.com/superbox-dev/keba_keenergy/compare/v1.2.1...v1.2.2
[1.2.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/superbox-dev/keba_keenergy/compare/v1.0.1...v1.1.0
[1.0.1]: https://github.com/superbox-dev/keba_keenergy/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/superbox-dev/keba_keenergy/releases/tag/v1.0.0

<!--end-->
