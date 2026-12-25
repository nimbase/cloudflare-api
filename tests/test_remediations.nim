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

suite "remediations serialization":
  test "round-trips PosturePaginatedRemediationJobList":
    let obj = newPosturePaginatedRemediationJobList()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePaginatedRemediationJobList)) == openjson.toJson(obj)

  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PostureErrorResponse":
    let obj = newPostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips PostureCreateRemediationJobResponse":
    let obj = newPostureCreateRemediationJobResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreateRemediationJobResponse)) == openjson.toJson(obj)

  test "round-trips PostureRemediationJobsCreateRequest":
    let obj = newPostureRemediationJobsCreateRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureRemediationJobsCreateRequest)) == openjson.toJson(obj)

suite "remediations endpoints":
  test "POST /accounts/{account_id}/data-security/posture/remediations/jobs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureRemediationsJobs("test", newPostureRemediationJobsCreateRequest())

