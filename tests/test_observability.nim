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

suite "observability serialization":
  test "round-trips WorkersObservabilityUsageLimit":
    let obj = newWorkersObservabilityUsageLimit()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WorkersObservabilityUsageLimit)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityConfigResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityConfigResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityConfigResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityConfigDatasetsDatasetResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityConfigDatasetsDatasetResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityConfigDatasetsDatasetResponse)) == openjson.toJson(obj)

  test "round-trips PutAccountsAccountIdObservabilityConfigDatasetsDatasetResponse":
    let obj = cloudflare.PutAccountsAccountIdObservabilityConfigDatasetsDatasetResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PutAccountsAccountIdObservabilityConfigDatasetsDatasetResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdObservabilityConfigDatasetsDatasetResponse":
    let obj = cloudflare.DeleteAccountsAccountIdObservabilityConfigDatasetsDatasetResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdObservabilityConfigDatasetsDatasetResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityConfigEffectiveResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityConfigEffectiveResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityConfigEffectiveResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityDatasetsResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityDatasetsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityDatasetsResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityUsageLimitResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityUsageLimitResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityUsageLimitResponse)) == openjson.toJson(obj)

  test "round-trips GetZonesZoneIdObservabilityTracingRulesResponse":
    let obj = cloudflare.GetZonesZoneIdObservabilityTracingRulesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetZonesZoneIdObservabilityTracingRulesResponse)) == openjson.toJson(obj)

  test "round-trips PutZonesZoneIdObservabilityTracingRulesResponse":
    let obj = cloudflare.PutZonesZoneIdObservabilityTracingRulesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PutZonesZoneIdObservabilityTracingRulesResponse)) == openjson.toJson(obj)

  test "round-trips DeleteZonesZoneIdObservabilityTracingRulesResponse":
    let obj = cloudflare.DeleteZonesZoneIdObservabilityTracingRulesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteZonesZoneIdObservabilityTracingRulesResponse)) == openjson.toJson(obj)

  test "round-trips GetZonesZoneIdObservabilityTracingSettingsResponse":
    let obj = cloudflare.GetZonesZoneIdObservabilityTracingSettingsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetZonesZoneIdObservabilityTracingSettingsResponse)) == openjson.toJson(obj)

  test "round-trips DeleteZonesZoneIdObservabilityTracingSettingsResponse":
    let obj = cloudflare.DeleteZonesZoneIdObservabilityTracingSettingsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteZonesZoneIdObservabilityTracingSettingsResponse)) == openjson.toJson(obj)

  test "round-trips PatchZonesZoneIdObservabilityTracingSettingsResponse":
    let obj = cloudflare.PatchZonesZoneIdObservabilityTracingSettingsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PatchZonesZoneIdObservabilityTracingSettingsResponse)) == openjson.toJson(obj)

suite "observability endpoints":
  test "GET /accounts/{account_id}/observability/config":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityConfig("test")

  test "GET /accounts/{account_id}/observability/config/datasets/{dataset}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityConfigDatasetsDataset("test", "test")

  test "DELETE /accounts/{account_id}/observability/config/datasets/{dataset}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdObservabilityConfigDatasetsDataset("test", "test")

  test "GET /accounts/{account_id}/observability/config/effective":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityConfigEffective("test", "test", "test", openjson.newJObject())

  test "GET /accounts/{account_id}/observability/datasets":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityDatasets("test")

  test "GET /accounts/{account_id}/observability/usage/limit":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityUsageLimit("test")

  test "GET /zones/{zone_id}/observability/tracing/rules":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdObservabilityTracingRules("test")

  test "DELETE /zones/{zone_id}/observability/tracing/rules":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteZonesZoneIdObservabilityTracingRules("test")

  test "GET /zones/{zone_id}/observability/tracing/settings":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdObservabilityTracingSettings("test")

  test "DELETE /zones/{zone_id}/observability/tracing/settings":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteZonesZoneIdObservabilityTracingSettings("test")

