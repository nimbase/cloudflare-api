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

suite "finding_types serialization":
  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PostureErrorResponse":
    let obj = newPostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips PostureUpdateFindingTypeRequest":
    let obj = newPostureUpdateFindingTypeRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureUpdateFindingTypeRequest)) == openjson.toJson(obj)

  test "round-trips PostureFindingTypeResponse":
    let obj = newPostureFindingTypeResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingTypeResponse)) == openjson.toJson(obj)

  test "round-trips PostureValidateFindingTypeResponse":
    let obj = newPostureValidateFindingTypeResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureValidateFindingTypeResponse)) == openjson.toJson(obj)

  test "round-trips PosturePaginatedFindingTypeList":
    let obj = newPosturePaginatedFindingTypeList()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePaginatedFindingTypeList)) == openjson.toJson(obj)

  test "round-trips PostureCreateFindingTypeRequest":
    let obj = newPostureCreateFindingTypeRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreateFindingTypeRequest)) == openjson.toJson(obj)

  test "round-trips PostureCustomFindingTypeSingleResponse":
    let obj = newPostureCustomFindingTypeSingleResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCustomFindingTypeSingleResponse)) == openjson.toJson(obj)

  test "round-trips PosturePaginatedRemediationTypeList":
    let obj = newPosturePaginatedRemediationTypeList()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePaginatedRemediationTypeList)) == openjson.toJson(obj)

suite "finding_types endpoints":
  test "GET /accounts/{account_id}/data-security/posture/finding_types":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureFindingTypes("test", 1, 1, @["test"], @["test"], @["test"], @["test"], "test", true, "test", "test", orderCreated, directionAsc)

  test "POST /accounts/{account_id}/data-security/posture/finding_types":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingTypes("test", newPostureCreateFindingTypeRequest())

  test "POST /accounts/{account_id}/data-security/posture/finding_types/validate":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingTypesValidate("test", newPostureCreateFindingTypeRequest())

  test "GET /accounts/{account_id}/data-security/posture/finding_types/{finding_type_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureFindingTypesFindingTypeId("test", "test")

  test "PUT /accounts/{account_id}/data-security/posture/finding_types/{finding_type_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdDataSecurityPostureFindingTypesFindingTypeId("test", "test", newPostureUpdateFindingTypeRequest())

  test "DELETE /accounts/{account_id}/data-security/posture/finding_types/{finding_type_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdDataSecurityPostureFindingTypesFindingTypeId("test", "test")

  test "GET /accounts/{account_id}/data-security/posture/finding_types/{finding_type_id}/remediation_types":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureFindingTypesFindingTypeIdRemediationTypes("test", "test", "test", "test", 1, 1)

