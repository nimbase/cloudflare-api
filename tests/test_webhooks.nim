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

suite "webhooks serialization":
  test "round-trips PostureWebhookListResponse":
    let obj = newPostureWebhookListResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureWebhookListResponse)) == openjson.toJson(obj)

  test "round-trips PostureCreateWebhookJobsRequest":
    let obj = newPostureCreateWebhookJobsRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreateWebhookJobsRequest)) == openjson.toJson(obj)

  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PostureErrorResponse":
    let obj = newPostureErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureErrorResponse)) == openjson.toJson(obj)

  test "round-trips RealtimekitGenericErrorResponse":
    let obj = newRealtimekitGenericErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitGenericErrorResponse)) == openjson.toJson(obj)

  test "round-trips PostureCreateWebhookRequest":
    let obj = newPostureCreateWebhookRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreateWebhookRequest)) == openjson.toJson(obj)

  test "round-trips PostureCreateWebhookJobsResponse":
    let obj = newPostureCreateWebhookJobsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureCreateWebhookJobsResponse)) == openjson.toJson(obj)

  test "round-trips RealtimekitWebhookRequest":
    let obj = newRealtimekitWebhookRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitWebhookRequest)) == openjson.toJson(obj)

  test "round-trips RealtimekitWebhookEventsSuccessResponse":
    let obj = newRealtimekitWebhookEventsSuccessResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitWebhookEventsSuccessResponse)) == openjson.toJson(obj)

  test "round-trips RealtimekitErrorResponse":
    let obj = newRealtimekitErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitErrorResponse)) == openjson.toJson(obj)

  test "round-trips RealtimekitPatchWebhookRequest":
    let obj = newRealtimekitPatchWebhookRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitPatchWebhookRequest)) == openjson.toJson(obj)

  test "round-trips PostureWebhook":
    let obj = newPostureWebhook()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureWebhook)) == openjson.toJson(obj)

  test "round-trips RealtimekitWebhookSuccessResponse":
    let obj = newRealtimekitWebhookSuccessResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitWebhookSuccessResponse)) == openjson.toJson(obj)

  test "round-trips PostureEvaluateNewWebhookRequest":
    let obj = newPostureEvaluateNewWebhookRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureEvaluateNewWebhookRequest)) == openjson.toJson(obj)

  test "round-trips PostureWebhookResponse":
    let obj = newPostureWebhookResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureWebhookResponse)) == openjson.toJson(obj)

  test "round-trips RealtimekitWebhooksListSuccessResponse":
    let obj = newRealtimekitWebhooksListSuccessResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.RealtimekitWebhooksListSuccessResponse)) == openjson.toJson(obj)

  test "round-trips PostureEvaluateNewWebhookResponse":
    let obj = newPostureEvaluateNewWebhookResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureEvaluateNewWebhookResponse)) == openjson.toJson(obj)

  test "round-trips PostureUpdateWebhookRequest":
    let obj = newPostureUpdateWebhookRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureUpdateWebhookRequest)) == openjson.toJson(obj)

suite "webhooks endpoints":
  test "GET /accounts/{account_id}/data-security/posture/webhooks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureWebhooks("test")

  test "POST /accounts/{account_id}/data-security/posture/webhooks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureWebhooks("test", newPostureCreateWebhookRequest())

  test "POST /accounts/{account_id}/data-security/posture/webhooks/evaluate":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureWebhooksEvaluate("test", newPostureEvaluateNewWebhookRequest())

  test "POST /accounts/{account_id}/data-security/posture/webhooks/jobs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureWebhooksJobs("test", newPostureCreateWebhookJobsRequest())

  test "GET /accounts/{account_id}/data-security/posture/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureWebhooksWebhookId("test", "test")

  test "PUT /accounts/{account_id}/data-security/posture/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdDataSecurityPostureWebhooksWebhookId("test", "test", newPostureUpdateWebhookRequest())

  test "DELETE /accounts/{account_id}/data-security/posture/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdDataSecurityPostureWebhooksWebhookId("test", "test")

  test "POST /accounts/{account_id}/data-security/posture/webhooks/{webhook_id}/evaluate":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureWebhooksWebhookIdEvaluate("test", "test")

  test "GET /accounts/{account_id}/realtime/kit/{app_id}/webhooks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdRealtimeKitAppIdWebhooks("test", "test")

  test "POST /accounts/{account_id}/realtime/kit/{app_id}/webhooks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdRealtimeKitAppIdWebhooks("test", "test", newRealtimekitWebhookRequest())

  test "GET /accounts/{account_id}/realtime/kit/{app_id}/webhooks/all":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdRealtimeKitAppIdWebhooksAll("test", "test")

  test "GET /accounts/{account_id}/realtime/kit/{app_id}/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdRealtimeKitAppIdWebhooksWebhookId("test", "test", "test")

  test "PUT /accounts/{account_id}/realtime/kit/{app_id}/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdRealtimeKitAppIdWebhooksWebhookId("test", "test", "test", newRealtimekitWebhookRequest())

  test "DELETE /accounts/{account_id}/realtime/kit/{app_id}/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdRealtimeKitAppIdWebhooksWebhookId("test", "test", "test")

  test "PATCH /accounts/{account_id}/realtime/kit/{app_id}/webhooks/{webhook_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.patchAccountsAccountIdRealtimeKitAppIdWebhooksWebhookId("test", "test", "test", newRealtimekitPatchWebhookRequest())

