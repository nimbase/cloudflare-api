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

suite "brapi serialization":
  test "round-trips BrapiSerializedAXNode":
    let obj = newBrapiSerializedAXNode()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.BrapiSerializedAXNode)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingAccessibilityTreeResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingAccessibilityTreeResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingAccessibilityTreeResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingBatchResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingBatchResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingBatchResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingBatchJobIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingBatchJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingBatchJobIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserRenderingBatchJobIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserRenderingBatchJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserRenderingBatchJobIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingContentResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingContentResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingContentResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingCrawlResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingCrawlResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingCrawlResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingCrawlJobIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingCrawlJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingCrawlJobIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserRenderingCrawlJobIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserRenderingCrawlJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserRenderingCrawlJobIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingDevtoolsBrowserResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingDevtoolsBrowserResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingDevtoolsBrowserResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetIdResponse)) == openjson.toJson(obj)

  test "round-trips PutAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNewResponse":
    let obj = cloudflare.PutAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNewResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PutAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNewResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocolResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocolResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocolResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersionResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersionResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersionResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingDevtoolsSessionSessionIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsSessionSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingDevtoolsSessionSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingJsonResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingJsonResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingJsonResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingLinksResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingLinksResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingLinksResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingMarkdownResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingMarkdownResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingMarkdownResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRenderingRecordingSessionIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRenderingRecordingSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRenderingRecordingSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingScrapeResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingScrapeResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingScrapeResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingScreenshotResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingScreenshotResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingScreenshotResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingScriptResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingScriptResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingScriptResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingScriptSessionIdResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingScriptSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingScriptSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRenderingSnapshotResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRenderingSnapshotResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRenderingSnapshotResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunAccessibilityTreeResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunAccessibilityTreeResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunAccessibilityTreeResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunBatchResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunBatchResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunBatchResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunBatchJobIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunBatchJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunBatchJobIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserRunBatchJobIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserRunBatchJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserRunBatchJobIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunContentResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunContentResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunContentResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunCrawlResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunCrawlResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunCrawlResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunCrawlJobIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunCrawlJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunCrawlJobIdResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserRunCrawlJobIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserRunCrawlJobIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserRunCrawlJobIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunDevtoolsBrowserResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunDevtoolsBrowserResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunDevtoolsBrowserResponse)) == openjson.toJson(obj)

  test "round-trips DeleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdResponse":
    let obj = cloudflare.DeleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DeleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetIdResponse)) == openjson.toJson(obj)

  test "round-trips PutAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNewResponse":
    let obj = cloudflare.PutAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNewResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PutAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNewResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocolResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocolResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocolResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersionResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersionResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersionResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunDevtoolsSessionSessionIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunDevtoolsSessionSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunDevtoolsSessionSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunJsonResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunJsonResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunJsonResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunLinksResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunLinksResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunLinksResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunMarkdownResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunMarkdownResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunMarkdownResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdBrowserRunRecordingSessionIdResponse":
    let obj = cloudflare.GetAccountsAccountIdBrowserRunRecordingSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdBrowserRunRecordingSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunScrapeResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunScrapeResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunScrapeResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunScreenshotResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunScreenshotResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunScreenshotResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunScriptResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunScriptResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunScriptResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunScriptSessionIdResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunScriptSessionIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunScriptSessionIdResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdBrowserRunSnapshotResponse":
    let obj = cloudflare.PostAccountsAccountIdBrowserRunSnapshotResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdBrowserRunSnapshotResponse)) == openjson.toJson(obj)

suite "brapi endpoints":
  test "GET /accounts/{account_id}/browser-rendering/batch/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingBatchJobId("test", "test", statusQueued, "test", 1)

  test "DELETE /accounts/{account_id}/browser-rendering/batch/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserRenderingBatchJobId("test", "test")

  test "POST /accounts/{account_id}/browser-rendering/crawl":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdBrowserRenderingCrawl("test", 1.0)

  test "GET /accounts/{account_id}/browser-rendering/crawl/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingCrawlJobId("test", "test", 1.0, statusQueued, 1.0, 1.0)

  test "DELETE /accounts/{account_id}/browser-rendering/crawl/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserRenderingCrawlJobId("test", "test")

  test "DELETE /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionId("test", "test")

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJson("test", "test", 1.0)

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/activate/{target_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetId("test", "test", "test")

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/close/{target_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetId("test", "test", "test")

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/list":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonList("test", "test", 1.0)

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/list/{target_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetId("test", "test", "test")

  test "PUT /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/new":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNew("test", "test", "test", 1.0)

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/protocol":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocol("test", "test")

  test "GET /accounts/{account_id}/browser-rendering/devtools/browser/{session_id}/json/version":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersion("test", "test")

  test "GET /accounts/{account_id}/browser-rendering/devtools/session":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsSession("test", 1.0, 1.0)

  test "GET /accounts/{account_id}/browser-rendering/devtools/session/{session_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingDevtoolsSessionSessionId("test", "test")

  test "GET /accounts/{account_id}/browser-rendering/recording/{session_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingRecordingSessionId("test", "test")

  test "GET /accounts/{account_id}/browser-rendering/recording/{session_id}/network":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRenderingRecordingSessionIdNetwork("test", "test", "test", "test")

  test "GET /accounts/{account_id}/browser-run/batch/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunBatchJobId("test", "test", statusQueued, "test", 1)

  test "DELETE /accounts/{account_id}/browser-run/batch/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserRunBatchJobId("test", "test")

  test "POST /accounts/{account_id}/browser-run/crawl":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdBrowserRunCrawl("test", 1.0)

  test "GET /accounts/{account_id}/browser-run/crawl/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunCrawlJobId("test", "test", 1.0, statusQueued, 1.0, 1.0)

  test "DELETE /accounts/{account_id}/browser-run/crawl/{job_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserRunCrawlJobId("test", "test")

  test "DELETE /accounts/{account_id}/browser-run/devtools/browser/{session_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionId("test", "test")

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJson("test", "test", 1.0)

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/activate/{target_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetId("test", "test", "test")

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/close/{target_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetId("test", "test", "test")

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/list":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonList("test", "test", 1.0)

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/list/{target_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetId("test", "test", "test")

  test "PUT /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/new":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNew("test", "test", "test", 1.0)

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/protocol":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocol("test", "test")

  test "GET /accounts/{account_id}/browser-run/devtools/browser/{session_id}/json/version":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersion("test", "test")

  test "GET /accounts/{account_id}/browser-run/devtools/session":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsSession("test", 1.0, 1.0)

  test "GET /accounts/{account_id}/browser-run/devtools/session/{session_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunDevtoolsSessionSessionId("test", "test")

  test "GET /accounts/{account_id}/browser-run/recording/{session_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunRecordingSessionId("test", "test")

  test "GET /accounts/{account_id}/browser-run/recording/{session_id}/network":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdBrowserRunRecordingSessionIdNetwork("test", "test", "test", "test")

