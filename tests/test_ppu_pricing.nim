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

suite "ppu_pricing serialization":
  test "round-trips PayPerCrawlApiErrorResponse":
    let obj = newPayPerCrawlApiErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlApiErrorResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUPublisherSuggestedPricingResponse":
    let obj = newPayPerCrawlPPUPublisherSuggestedPricingResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUPublisherSuggestedPricing":
    let obj = newPayPerCrawlPPUPublisherSuggestedPricing()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUPublisherSuggestedPricing)) == openjson.toJson(obj)

suite "ppu_pricing endpoints":
  test "GET /accounts/{account_id}/pay-per-use/publisher/suggested-pricing":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdPayPerUsePublisherSuggestedPricing("test")

  test "PUT /accounts/{account_id}/pay-per-use/publisher/suggested-pricing":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdPayPerUsePublisherSuggestedPricing("test", newPayPerCrawlPPUPublisherSuggestedPricing())

