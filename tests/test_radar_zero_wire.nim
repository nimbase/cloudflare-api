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

suite "radar_zero_wire serialization":
  test "round-trips GetRadarZeroWireBriefingsResponse":
    let obj = cloudflare.GetRadarZeroWireBriefingsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarZeroWireBriefingsResponse)) == openjson.toJson(obj)

  test "round-trips GetRadarZeroWireBriefingsSlugResponse":
    let obj = cloudflare.GetRadarZeroWireBriefingsSlugResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetRadarZeroWireBriefingsSlugResponse)) == openjson.toJson(obj)

suite "radar_zero_wire endpoints":
  test "GET /radar/zero_wire/briefings/{slug}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getRadarZeroWireBriefingsSlug("test")

