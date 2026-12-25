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

suite "watermarks serialization":
  test "round-trips GetAccountsAccountIdBrowserIsolationWatermarksResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserIsolationWatermarksResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserIsolationWatermarksResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserIsolationWatermarksResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserIsolationWatermarksResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserIsolationWatermarksResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse)) == openjson.toJson(obj)

  test "round-trips PutAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse":
    let obj = cloudflare.PutAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PutAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserWatermarksResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserWatermarksResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserWatermarksResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserWatermarksResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserWatermarksResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserWatermarksResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserWatermarksWatermarkIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserWatermarksWatermarkIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserWatermarksWatermarkIdResponse)) == openjson.toJson(obj)

  test "round-trips PutAccountsAccountIdBrowserWatermarksWatermarkIdResponse":
    let obj = cloudflare.PutAccountsAccountIdBrowserWatermarksWatermarkIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PutAccountsAccountIdBrowserWatermarksWatermarkIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserWatermarksWatermarkIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserWatermarksWatermarkIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserWatermarksWatermarkIdResponse)) == openjson.toJson(obj)

suite "watermarks endpoints":
  test "GET /accounts/{account_id}/browser-isolation/watermarks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserIsolationWatermarks("test", includeLogoTrue)

  test "POST /accounts/{account_id}/browser-isolation/watermarks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdBrowserIsolationWatermarks("test")

  test "GET /accounts/{account_id}/browser-isolation/watermarks/{watermarkId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserIsolationWatermarksWatermarkId("test", "test", includeLogoTrue)

  test "PUT /accounts/{account_id}/browser-isolation/watermarks/{watermarkId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdBrowserIsolationWatermarksWatermarkId("test", "test")

  test "DELETE /accounts/{account_id}/browser-isolation/watermarks/{watermarkId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserIsolationWatermarksWatermarkId("test", "test")

  test "GET /accounts/{account_id}/browser/watermarks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserWatermarks("test", includeLogoTrue)

  test "POST /accounts/{account_id}/browser/watermarks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdBrowserWatermarks("test")

  test "GET /accounts/{account_id}/browser/watermarks/{watermarkId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserWatermarksWatermarkId("test", "test", includeLogoTrue)

  test "PUT /accounts/{account_id}/browser/watermarks/{watermarkId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdBrowserWatermarksWatermarkId("test", "test")

  test "DELETE /accounts/{account_id}/browser/watermarks/{watermarkId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserWatermarksWatermarkId("test", "test")

