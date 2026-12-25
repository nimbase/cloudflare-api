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

suite "api_versioning serialization":
  test "round-trips ApiVersioningApiResponseCommonFailure":
    let obj = newApiVersioningApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ApiVersioningApiResponseCommonFailure)) == openjson.toJson(obj)

  test "round-trips ApiVersioningReleaseCalendarEntry":
    let obj = newApiVersioningReleaseCalendarEntry()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ApiVersioningReleaseCalendarEntry)) == openjson.toJson(obj)

  test "round-trips ApiVersioningApiResponseCommon":
    let obj = newApiVersioningApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ApiVersioningApiResponseCommon)) == openjson.toJson(obj)

suite "api_versioning endpoints":
  test "GET /versions/calendar":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getVersionsCalendar()

