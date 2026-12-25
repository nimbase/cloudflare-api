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

suite "findings serialization":
  test "round-trips PostureFindingInstanceResponse":
    let obj = newPostureFindingInstanceResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingInstanceResponse)) == openjson.toJson(obj)

  test "round-trips PostureTuneFindingSeverityRequest":
    let obj = newPostureTuneFindingSeverityRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureTuneFindingSeverityRequest)) == openjson.toJson(obj)

  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PostureErrorResponse":
    let obj = newPostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips PosturePaginatedFindingInstanceList":
    let obj = newPosturePaginatedFindingInstanceList()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePaginatedFindingInstanceList)) == openjson.toJson(obj)

  test "round-trips PostureFindingBulkActionRequest":
    let obj = newPostureFindingBulkActionRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingBulkActionRequest)) == openjson.toJson(obj)

  test "round-trips PostureFindingResponse":
    let obj = newPostureFindingResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingResponse)) == openjson.toJson(obj)

  test "round-trips PosturePaginatedFindingList":
    let obj = newPosturePaginatedFindingList()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePaginatedFindingList)) == openjson.toJson(obj)

  test "round-trips PostureFindingInstanceBulkActionRequest":
    let obj = newPostureFindingInstanceBulkActionRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingInstanceBulkActionRequest)) == openjson.toJson(obj)

suite "findings endpoints":
  test "POST /accounts/{account_id}/data-security/posture/findings/ignore":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsIgnore("test", newPostureFindingBulkActionRequest())

  test "POST /accounts/{account_id}/data-security/posture/findings/unignore":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsUnignore("test", newPostureFindingBulkActionRequest())

  test "GET /accounts/{account_id}/data-security/posture/findings/{finding_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureFindingsFindingId("test", "test")

  test "POST /accounts/{account_id}/data-security/posture/findings/{finding_id}/instances/archive":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsFindingIdInstancesArchive("test", "test", newPostureFindingInstanceBulkActionRequest())

  test "POST /accounts/{account_id}/data-security/posture/findings/{finding_id}/instances/unarchive":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsFindingIdInstancesUnarchive("test", "test", newPostureFindingInstanceBulkActionRequest())

  test "GET /accounts/{account_id}/data-security/posture/findings/{finding_id}/instances/{instance_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureFindingsFindingIdInstancesInstanceId("test", "test", "test")

  test "POST /accounts/{account_id}/data-security/posture/findings/{finding_id}/reset_finding_severity":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsFindingIdResetFindingSeverity("test", "test")

  test "POST /accounts/{account_id}/data-security/posture/findings/{finding_id}/tune_finding_severity":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsFindingIdTuneFindingSeverity("test", "test", newPostureTuneFindingSeverityRequest())

