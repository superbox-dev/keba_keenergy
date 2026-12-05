# Copyright 2025-2026 Michael Hacker
# SPDX-License-Identifier: Apache-2.0
"""Tests for the diagnostics."""

from __future__ import annotations

import json
from http import HTTPStatus
from typing import TYPE_CHECKING
from typing import Any

import pytest
from homeassistant.const import CONF_HOST
from homeassistant.const import CONF_PASSWORD
from homeassistant.const import CONF_SSL
from homeassistant.const import CONF_USERNAME
from pytest_homeassistant.components.diagnostics import get_diagnostics_for_config_entry

from tests import next_update
from tests.const import NOW
from tests.const import SENSOR_BREAK_ALARM

if TYPE_CHECKING:
    from freezegun.api import FrozenDateTimeFactory
    from homeassistant.core import HomeAssistant
    from pytest_homeassistant.common import MockConfigEntry
    from pytest_homeassistant.typing import ClientSessionGenerator
    from syrupy.assertion import SnapshotAssertion

    from tests.conftest import FakeKebaKeEnergyAPI

pytestmark = pytest.mark.freeze_time(NOW)


@pytest.mark.parametrize(
    "entry_data",
    [{CONF_HOST: "10.0.0.100", CONF_SSL: False, CONF_USERNAME: "test", CONF_PASSWORD: "test"}],
    ids=["with_credentials"],
)
async def test_diagnostics(
    hass: HomeAssistant,
    init_integration: MockConfigEntry,
    hass_client: ClientSessionGenerator,
    snapshot: SnapshotAssertion,
) -> None:
    """Test the diagnostics of a config entry, without the credentials, the host and the serial number."""
    diagnostics: dict[str, Any] = await get_diagnostics_for_config_entry(hass, hass_client, init_integration)

    assert diagnostics == snapshot
    # Also a value added to the diagnostics later must not contain the serial number or the host.
    assert "12345678" not in json.dumps(diagnostics)
    assert "10.0.0.100" not in json.dumps(diagnostics)


async def test_diagnostics_pending_alarms(
    hass: HomeAssistant,
    fake_api: FakeKebaKeEnergyAPI,
    mock_config_entry: MockConfigEntry,
    hass_client: ClientSessionGenerator,
    snapshot: SnapshotAssertion,
) -> None:
    """Test the pending alarms of the control unit in the diagnostics."""
    fake_api.load_device("multiple_devices")
    fake_api.alarms = [SENSOR_BREAK_ALARM]
    await fake_api.setup_integration()

    diagnostics: dict[str, Any] = await get_diagnostics_for_config_entry(hass, hass_client, mock_config_entry)

    assert diagnostics["pending_alarms"] == snapshot


async def test_diagnostics_without_sw_version(
    hass: HomeAssistant,
    fake_api: FakeKebaKeEnergyAPI,
    mock_config_entry: MockConfigEntry,
    hass_client: ClientSessionGenerator,
) -> None:
    """Test the diagnostics of a control unit that does not return its software version."""
    fake_api.load_device("multiple_devices")
    del fake_api.system["version"]
    await fake_api.setup_integration()

    diagnostics: dict[str, Any] = await get_diagnostics_for_config_entry(hass, hass_client, mock_config_entry)

    assert diagnostics["device"]["sw_version"] is None


@pytest.mark.no_fail_on_keba_errors
async def test_diagnostics_failed_update(
    hass: HomeAssistant,
    freezer: FrozenDateTimeFactory,
    init_integration: MockConfigEntry,
    fake_api: FakeKebaKeEnergyAPI,
    hass_client: ClientSessionGenerator,
    snapshot: SnapshotAssertion,
) -> None:
    """Test the last update in the diagnostics after a failed update, only the types of the errors."""
    fake_api.responses = [HTTPStatus.BAD_REQUEST]

    await next_update(hass, freezer)

    diagnostics: dict[str, Any] = await get_diagnostics_for_config_entry(hass, hass_client, init_integration)

    assert diagnostics["last_update"] == snapshot
