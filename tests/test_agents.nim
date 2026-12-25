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

suite "agents serialization":
  test "round-trips WorkersObservabilityAgentWindowInfo":
    let obj = newWorkersObservabilityAgentWindowInfo()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WorkersObservabilityAgentWindowInfo)) == openjson.toJson(obj)

  test "round-trips WorkersObservabilityAgentTraceSummary":
    let obj = newWorkersObservabilityAgentTraceSummary()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WorkersObservabilityAgentTraceSummary)) == openjson.toJson(obj)

  test "round-trips WorkersObservabilityTelemetryEvent":
    let obj = newWorkersObservabilityTelemetryEvent()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WorkersObservabilityTelemetryEvent)) == openjson.toJson(obj)

  test "round-trips WorkersObservabilityAgentResultInfo":
    let obj = newWorkersObservabilityAgentResultInfo()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WorkersObservabilityAgentResultInfo)) == openjson.toJson(obj)

  test "round-trips WorkersObservabilityAgentSession":
    let obj = newWorkersObservabilityAgentSession()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.WorkersObservabilityAgentSession)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityAgentsSessionsResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityAgentsSessionsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityAgentsSessionsResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityAgentsTracesResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityAgentsTracesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityAgentsTracesResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityAgentsTracesTraceIdResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityAgentsTracesTraceIdResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityAgentsTracesTraceIdResponse)) == openjson.toJson(obj)

  test "round-trips GetAccountsAccountIdObservabilityAgentsTracesTraceIdEventsResponse":
    let obj = cloudflare.GetAccountsAccountIdObservabilityAgentsTracesTraceIdEventsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.GetAccountsAccountIdObservabilityAgentsTracesTraceIdEventsResponse)) == openjson.toJson(obj)

suite "agents endpoints":
  test "GET /accounts/{account_id}/observability/agents/sessions":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityAgentsSessions("test", "test", "test", 1, 1, 1, "test")

  test "GET /accounts/{account_id}/observability/agents/traces":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityAgentsTraces("test", "test", "test", "test", 1, 1, 1, "test")

  test "GET /accounts/{account_id}/observability/agents/traces/{traceId}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityAgentsTracesTraceId("test", "test", 1, 1)

  test "GET /accounts/{account_id}/observability/agents/traces/{traceId}/events":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdObservabilityAgentsTracesTraceIdEvents("test", "test", 1, 1, 1, "test")

