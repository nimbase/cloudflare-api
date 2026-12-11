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

suite "wallets serialization":
  test "round-trips MonetizationWalletsActivationInput":
    let obj = newMonetizationWalletsActivationInput()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.MonetizationWalletsActivationInput)) == openjson.toJson(obj)

  test "round-trips MonetizationWalletsActivationResponse":
    let obj = newMonetizationWalletsActivationResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.MonetizationWalletsActivationResponse)) == openjson.toJson(obj)

  test "round-trips MonetizationApiResponseCommonFailure":
    let obj = newMonetizationApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.MonetizationApiResponseCommonFailure)) == openjson.toJson(obj)

suite "wallets endpoints":
  test "POST /accounts/{account_id}/wallets/activation":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdWalletsActivation("test", newMonetizationWalletsActivationInput())

