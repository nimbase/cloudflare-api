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

suite "actions serialization":
  test "round-trips PostureAssetRemediationJobsCreateRequest":
    let obj = newPostureAssetRemediationJobsCreateRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureAssetRemediationJobsCreateRequest)) == openjson.toJson(obj)

  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PostureErrorResponse":
    let obj = newPostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips PostureAssetActionTypePaginatedListResponse":
    let obj = newPostureAssetActionTypePaginatedListResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureAssetActionTypePaginatedListResponse)) == openjson.toJson(obj)

  test "round-trips PostureCreateAssetRemediationJobsResponse":
    let obj = newPostureCreateAssetRemediationJobsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreateAssetRemediationJobsResponse)) == openjson.toJson(obj)

suite "actions endpoints":
  test "POST /accounts/{account_id}/data-security/posture/actions/jobs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureActionsJobs("test", newPostureAssetRemediationJobsCreateRequest())

