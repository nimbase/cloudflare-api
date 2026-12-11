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

suite "zero_trust_gateway_profiles serialization":
  test "round-trips ZeroTrustGatewayProfileRequest":
    let obj = newZeroTrustGatewayProfileRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ZeroTrustGatewayProfileRequest)) == openjson.toJson(obj)

  test "round-trips ZeroTrustGatewayApiResponseCommonFailure":
    let obj = newZeroTrustGatewayApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ZeroTrustGatewayApiResponseCommonFailure)) == openjson.toJson(obj)

  test "round-trips ZeroTrustGatewayReferencesResponse":
    let obj = newZeroTrustGatewayReferencesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ZeroTrustGatewayReferencesResponse)) == openjson.toJson(obj)

  test "round-trips ZeroTrustGatewaySingleResponse8":
    let obj = newZeroTrustGatewaySingleResponse8()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ZeroTrustGatewaySingleResponse8)) == openjson.toJson(obj)

  test "round-trips ZeroTrustGatewayResponseCollection11":
    let obj = newZeroTrustGatewayResponseCollection11()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ZeroTrustGatewayResponseCollection11)) == openjson.toJson(obj)

  test "round-trips ZeroTrustGatewayEmptyResponse":
    let obj = newZeroTrustGatewayEmptyResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.ZeroTrustGatewayEmptyResponse)) == openjson.toJson(obj)

suite "zero_trust_gateway_profiles endpoints":
  test "GET /accounts/{account_id}/gateway/profiles":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdGatewayProfiles("test", @["test"], "test", orderByName, directionAsc)

  test "POST /accounts/{account_id}/gateway/profiles":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdGatewayProfiles("test", newZeroTrustGatewayProfileRequest())

  test "GET /accounts/{account_id}/gateway/profiles/{profile_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdGatewayProfilesProfileId("test", "test")

  test "PUT /accounts/{account_id}/gateway/profiles/{profile_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdGatewayProfilesProfileId("test", "test", newZeroTrustGatewayProfileRequest())

  test "DELETE /accounts/{account_id}/gateway/profiles/{profile_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdGatewayProfilesProfileId("test", "test")

  test "GET /accounts/{account_id}/gateway/profiles/{profile_id}/references":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdGatewayProfilesProfileIdReferences("test", "test")

