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

suite "content_scanning serialization":
  test "round-trips WadPublicResponseStatus2":
    let obj = newWadPublicResponseStatus2()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseStatus2)) == openjson.toJson(obj)

  test "round-trips WadPublicCustomScanId":
    let obj = newWadPublicCustomScanId()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicCustomScanId)) == openjson.toJson(obj)

  test "round-trips WadPublicResponseCustomScanCollection":
    let obj = newWadPublicResponseCustomScanCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseCustomScanCollection)) == openjson.toJson(obj)

  test "round-trips WadPublicApiResponseCommonFailure2":
    let obj = newWadPublicApiResponseCommonFailure2()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicApiResponseCommonFailure2)) == openjson.toJson(obj)

  test "round-trips WadPublicApiResponseCommon2":
    let obj = newWadPublicApiResponseCommon2()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicApiResponseCommon2)) == openjson.toJson(obj)

suite "content_scanning endpoints":
  test "POST /zones/{zone_id}/content-upload-scan/disable":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postZonesZoneIdContentUploadScanDisable("test")

  test "POST /zones/{zone_id}/content-upload-scan/enable":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postZonesZoneIdContentUploadScanEnable("test")

  test "GET /zones/{zone_id}/content-upload-scan/payloads":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdContentUploadScanPayloads("test")

  test "POST /zones/{zone_id}/content-upload-scan/payloads":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postZonesZoneIdContentUploadScanPayloads("test")

  test "DELETE /zones/{zone_id}/content-upload-scan/payloads/{expression_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteZonesZoneIdContentUploadScanPayloadsExpressionId("test", newWadPublicCustomScanId())

  test "GET /zones/{zone_id}/content-upload-scan/settings":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdContentUploadScanSettings("test")

