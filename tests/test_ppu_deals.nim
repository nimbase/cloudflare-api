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

suite "ppu_deals serialization":
  test "round-trips PayPerCrawlPPUDealActionRequest":
    let obj = newPayPerCrawlPPUDealActionRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUDealActionRequest)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUDealsResponse":
    let obj = newPayPerCrawlPPUDealsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUDealsResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlApiErrorResponse":
    let obj = newPayPerCrawlApiErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlApiErrorResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUDealResponse":
    let obj = newPayPerCrawlPPUDealResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUDealResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUDealRequest":
    let obj = newPayPerCrawlPPUDealRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUDealRequest)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUPublisherCatalogResponse":
    let obj = newPayPerCrawlPPUPublisherCatalogResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUPublisherCatalogResponse)) == openjson.toJson(obj)

suite "ppu_deals endpoints":
  test "GET /accounts/{account_id}/pay-per-use/deals":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdPayPerUseDeals("test", 1, 1)

  test "POST /accounts/{account_id}/pay-per-use/deals":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdPayPerUseDeals("test", newPayPerCrawlPPUDealRequest())

  test "GET /accounts/{account_id}/pay-per-use/deals/{deal_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdPayPerUseDealsDealId("test", "test")

  test "POST /accounts/{account_id}/pay-per-use/deals/{deal_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdPayPerUseDealsDealId("test", "test", newPayPerCrawlPPUDealActionRequest())

  test "GET /accounts/{account_id}/pay-per-use/publishers":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdPayPerUsePublishers("test", "test", 1)

