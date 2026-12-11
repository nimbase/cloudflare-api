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

suite "ai_gateway_policies serialization":
  test "round-trips GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse":
    let obj = cloudflare.GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse":
    let obj = cloudflare.PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateResponse":
    let obj = cloudflare.PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse":
    let obj = cloudflare.GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse)) == openjson.toJson(obj)

  test "round-trips PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse":
    let obj = cloudflare.PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsageResponse":
    let obj = cloudflare.GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsageResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsageResponse)) == openjson.toJson(obj)

suite "ai_gateway_policies endpoints":
  test "GET /accounts/{account_id}/ai-gateway/gateways/{gateway_id}/policies":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiGatewayGatewaysGatewayIdPolicies("test", "test", 1, 1)

  test "GET /accounts/{account_id}/ai-gateway/gateways/{gateway_id}/policies/{id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesId("test", "test", "test")

  test "DELETE /accounts/{account_id}/ai-gateway/gateways/{gateway_id}/policies/{id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesId("test", "test", "test")

  test "GET /accounts/{account_id}/ai-gateway/gateways/{gateway_id}/policies/{id}/usage":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsage("test", "test", "test", "test", "test")

