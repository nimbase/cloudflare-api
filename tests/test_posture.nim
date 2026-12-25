# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[asyncdispatch]
import unittest
import pkg/openparser/json as openjson
import cloudflare
import ./common

suite "posture serialization":
  test "round-trips TeamsDevicesV4ResponseMessage":
    let obj = newTeamsDevicesV4ResponseMessage()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.TeamsDevicesV4ResponseMessage)) == openjson.toJson(obj)

  test "round-trips TeamsDevicesDevicePostureCheckResultInfo":
    let obj = newTeamsDevicesDevicePostureCheckResultInfo()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.TeamsDevicesDevicePostureCheckResultInfo)) == openjson.toJson(obj)

  test "round-trips TeamsDevicesDevicePostureCheck":
    let obj = newTeamsDevicesDevicePostureCheck()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.TeamsDevicesDevicePostureCheck)) == openjson.toJson(obj)

  test "round-trips TeamsDevicesDevicePostureErrorResponse":
    let obj = newTeamsDevicesDevicePostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.TeamsDevicesDevicePostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips TeamsDevicesDevicePostureLog":
    let obj = newTeamsDevicesDevicePostureLog()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.TeamsDevicesDevicePostureLog)) == openjson.toJson(obj)

  test "round-trips TeamsDevicesDevicePostureLogResultInfo":
    let obj = newTeamsDevicesDevicePostureLogResultInfo()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.TeamsDevicesDevicePostureLogResultInfo)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdDevicesLogsPostureResponse":
    let obj = cloudflare.GetAccountsAccountIdDevicesLogsPostureResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdDevicesLogsPostureResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheckResponse":
    let obj = cloudflare.GetAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheckResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheckResponse)) == openjson.toJson(obj)

suite "posture endpoints":
  test "GET /accounts/{account_id}/devices/logs/posture":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDevicesLogsPosture("test", "test", "test", "test", "test", @["test"], true, 1, 1)

  test "GET /accounts/{account_id}/devices/physical-devices/{device_id}/posture/check":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheck("test", "test", postureCategoryClient, true, true, 1, 1)

