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

suite "radar_cves serialization":
  test "round-trips GetRadarCvesResponse":
    let obj = cloudflare.GetRadarCvesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesCapecsCapecIdResponse":
    let obj = cloudflare.GetRadarCvesCapecsCapecIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesCapecsCapecIdResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesCwesCweIdResponse":
    let obj = cloudflare.GetRadarCvesCwesCweIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesCwesCweIdResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesSummaryDimensionResponse":
    let obj = cloudflare.GetRadarCvesSummaryDimensionResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesSummaryDimensionResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesTimeseriesResponse":
    let obj = cloudflare.GetRadarCvesTimeseriesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesTimeseriesResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesTimeseriesGroupsDimensionResponse":
    let obj = cloudflare.GetRadarCvesTimeseriesGroupsDimensionResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesTimeseriesGroupsDimensionResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesCveIdResponse":
    let obj = cloudflare.GetRadarCvesCveIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesCveIdResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarCvesCveIdEpssResponse":
    let obj = cloudflare.GetRadarCvesCveIdEpssResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarCvesCveIdEpssResponse)) == openjson.toJson(obj)

suite "radar_cves endpoints":
  test "GET /radar/cves/capecs/{capec_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getRadarCvesCapecsCapecId("test", formatJSON)

  test "GET /radar/cves/cwes/{cwe_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getRadarCvesCwesCweId("test", formatJSON)

  test "GET /radar/cves/{cve_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getRadarCvesCveId("test", formatJSON)

  test "GET /radar/cves/{cve_id}/epss":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getRadarCvesCveIdEpss("test", "test", "test", "test", formatJSON)

