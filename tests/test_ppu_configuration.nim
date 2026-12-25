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

suite "ppu_configuration serialization":
  test "round-trips PayPerCrawlPPUOperatorConfigurationResponse":
    let obj = newPayPerCrawlPPUOperatorConfigurationResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUOperatorConfigurationResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUOperatorConfigurationUpdate":
    let obj = newPayPerCrawlPPUOperatorConfigurationUpdate()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUOperatorConfigurationUpdate)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlApiErrorResponse":
    let obj = newPayPerCrawlApiErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlApiErrorResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUOperatorConfiguration":
    let obj = newPayPerCrawlPPUOperatorConfiguration()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUOperatorConfiguration)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUOperatorConfigurationResultResponse":
    let obj = newPayPerCrawlPPUOperatorConfigurationResultResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUOperatorConfigurationResultResponse)) == openjson.toJson(obj)

  test "round-trips PayPerCrawlPPUPublisherConfigurationResponse":
    let obj = newPayPerCrawlPPUPublisherConfigurationResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PayPerCrawlPPUPublisherConfigurationResponse)) == openjson.toJson(obj)

suite "ppu_configuration endpoints":
  test "GET /accounts/{account_id}/pay-per-use/buyer/configuration":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdPayPerUseBuyerConfiguration("test")

  test "PUT /accounts/{account_id}/pay-per-use/buyer/configuration":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdPayPerUseBuyerConfiguration("test", newPayPerCrawlPPUOperatorConfiguration())

  test "PATCH /accounts/{account_id}/pay-per-use/buyer/configuration":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.patchAccountsAccountIdPayPerUseBuyerConfiguration("test", newPayPerCrawlPPUOperatorConfigurationUpdate())

  test "GET /accounts/{account_id}/pay-per-use/publisher/configuration":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdPayPerUsePublisherConfiguration("test")

