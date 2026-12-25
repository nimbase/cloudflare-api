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

suite "policies serialization":
  test "round-trips PosturePolicyLogResponse":
    let obj = newPosturePolicyLogResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePolicyLogResponse)) == openjson.toJson(obj)

  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PosturePolicyResponse":
    let obj = newPosturePolicyResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePolicyResponse)) == openjson.toJson(obj)

  test "round-trips PostureErrorResponse":
    let obj = newPostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips PostureApiResponseCollection":
    let obj = newPostureApiResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCollection)) == openjson.toJson(obj)

  test "round-trips PostureUpdatePolicyRequest":
    let obj = newPostureUpdatePolicyRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureUpdatePolicyRequest)) == openjson.toJson(obj)

  test "round-trips PostureDeletePolicyResponse":
    let obj = newPostureDeletePolicyResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureDeletePolicyResponse)) == openjson.toJson(obj)

  test "round-trips PostureCreatePolicyRequest":
    let obj = newPostureCreatePolicyRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreatePolicyRequest)) == openjson.toJson(obj)

suite "policies endpoints":
  test "GET /accounts/{account_id}/data-security/posture/policies":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPosturePolicies("test", "test")

  test "POST /accounts/{account_id}/data-security/posture/policies":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPosturePolicies("test", newPostureCreatePolicyRequest())

  test "GET /accounts/{account_id}/data-security/posture/policies/{policy_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPosturePoliciesPolicyId("test", "test")

  test "PUT /accounts/{account_id}/data-security/posture/policies/{policy_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdDataSecurityPosturePoliciesPolicyId("test", "test", newPostureUpdatePolicyRequest())

  test "DELETE /accounts/{account_id}/data-security/posture/policies/{policy_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdDataSecurityPosturePoliciesPolicyId("test", "test")

  test "GET /accounts/{account_id}/data-security/posture/policy_logs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPosturePolicyLogs("test", "test", "test", "test", "test", 1, 1)

