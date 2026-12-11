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

suite "ai_security_for_apps serialization":
  test "round-trips WadPublicResponseCustomTopics":
    let obj = newWadPublicResponseCustomTopics()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseCustomTopics)) == openjson.toJson(obj)

  test "round-trips WadPublicSettings":
    let obj = newWadPublicSettings()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicSettings)) == openjson.toJson(obj)

  test "round-trips WadPublicResponseSettings":
    let obj = newWadPublicResponseSettings()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseSettings)) == openjson.toJson(obj)

  test "round-trips WadPublicApiResponseCommonFailure3":
    let obj = newWadPublicApiResponseCommonFailure3()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicApiResponseCommonFailure3)) == openjson.toJson(obj)

  test "round-trips WadPublicCustomTopics":
    let obj = newWadPublicCustomTopics()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicCustomTopics)) == openjson.toJson(obj)

suite "ai_security_for_apps endpoints":
  test "GET /zones/{zone_id}/ai-security/custom-topics":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdAiSecurityCustomTopics("test")

  test "PUT /zones/{zone_id}/ai-security/custom-topics":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putZonesZoneIdAiSecurityCustomTopics("test", newWadPublicCustomTopics())

  test "GET /zones/{zone_id}/ai-security/settings":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdAiSecuritySettings("test")

  test "PUT /zones/{zone_id}/ai-security/settings":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putZonesZoneIdAiSecuritySettings("test", newWadPublicSettings())

