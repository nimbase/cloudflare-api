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

suite "leaked_credential_checks serialization":
  test "round-trips WadPublicResponseCustomDetection":
    let obj = newWadPublicResponseCustomDetection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseCustomDetection)) == openjson.toJson(obj)

  test "round-trips WadPublicResponseStatus":
    let obj = newWadPublicResponseStatus()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseStatus)) == openjson.toJson(obj)

  test "round-trips WadPublicStatus":
    let obj = newWadPublicStatus()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicStatus)) == openjson.toJson(obj)

  test "round-trips WadPublicApiResponseCommon":
    let obj = newWadPublicApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips WadPublicApiResponseCommonFailure":
    let obj = newWadPublicApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicApiResponseCommonFailure)) == openjson.toJson(obj)

  test "round-trips WadPublicCustomDetection":
    let obj = newWadPublicCustomDetection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicCustomDetection)) == openjson.toJson(obj)

  test "round-trips WadPublicResponseCustomDetectionCollection":
    let obj = newWadPublicResponseCustomDetectionCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicResponseCustomDetectionCollection)) == openjson.toJson(obj)

  test "round-trips WadPublicDetectionId":
    let obj = newWadPublicDetectionId()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WadPublicDetectionId)) == openjson.toJson(obj)

suite "leaked_credential_checks endpoints":
  test "GET /zones/{zone_id}/leaked-credential-checks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdLeakedCredentialChecks("test")

  test "POST /zones/{zone_id}/leaked-credential-checks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postZonesZoneIdLeakedCredentialChecks("test", newWadPublicStatus())

  test "GET /zones/{zone_id}/leaked-credential-checks/detections":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdLeakedCredentialChecksDetections("test")

  test "POST /zones/{zone_id}/leaked-credential-checks/detections":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postZonesZoneIdLeakedCredentialChecksDetections("test", newWadPublicCustomDetection())

  test "GET /zones/{zone_id}/leaked-credential-checks/detections/{detection_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getZonesZoneIdLeakedCredentialChecksDetectionsDetectionId("test", newWadPublicDetectionId())

  test "PUT /zones/{zone_id}/leaked-credential-checks/detections/{detection_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putZonesZoneIdLeakedCredentialChecksDetectionsDetectionId("test", newWadPublicDetectionId(), newWadPublicCustomDetection())

  test "DELETE /zones/{zone_id}/leaked-credential-checks/detections/{detection_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteZonesZoneIdLeakedCredentialChecksDetectionsDetectionId("test", newWadPublicDetectionId())

