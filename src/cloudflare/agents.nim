# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types

type
  GetAccountsAccountIdObservabilityAgentsSessionsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: seq[types.WorkersObservabilityAgentSession]
    result_info: types.WorkersObservabilityAgentResultInfo
    success: bool
  GetAccountsAccountIdObservabilityAgentsTracesResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: seq[types.WorkersObservabilityAgentTraceSummary]
    result_info: types.WorkersObservabilityAgentResultInfo
    success: bool
  GetAccountsAccountIdObservabilityAgentsTracesTraceIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.WorkersObservabilityAgentTraceSummary
    result_info: types.WorkersObservabilityAgentWindowInfo
    success: bool
  GetAccountsAccountIdObservabilityAgentsTracesTraceIdEventsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: seq[types.WorkersObservabilityTelemetryEvent]
    result_info: types.WorkersObservabilityAgentResultInfo
    success: bool

proc getAccountsAccountIdObservabilityAgentsSessions*(client: CloudflareClient,
                                                      accountId: types.WorkersObservabilityIdentifier,
                                                      service: string = default(string),
                                                      agent: string = default(string),
                                                      `from`: int64 = default(int64),
                                                      to: int64 = default(int64),
                                                      perPage: int64 = default(int64),
                                                      cursor: string = default(string)): Future[GetAccountsAccountIdObservabilityAgentsSessionsResponse] {.async.} =
  ## Lists Conversations (gen_ai.conversation.id) with named Agent invocations in the
  ## window, newest activity first. Read from the invocation lookup only: no status,
  ## model or token usage.

  var q = initOrderedTable[string, string]()
  q["service"] = $service
  q["agent"] = $agent
  q["from"] = $`from`
  q["to"] = $to
  q["per_page"] = $perPage
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/agents/sessions", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityAgentsSessionsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityAgentsTraces*(client: CloudflareClient,
                                                    accountId: types.WorkersObservabilityIdentifier,
                                                    service: string = default(string),
                                                    agent: string = default(string),
                                                    conversationId: string = default(string),
                                                    `from`: int64 = default(int64),
                                                    to: int64 = default(int64),
                                                    perPage: int64 = default(int64),
                                                    cursor: string = default(string)): Future[GetAccountsAccountIdObservabilityAgentsTracesResponse] {.async.} =
  ## Lists Traces with Agent activity in the window, newest activity first, including
  ## work without a Conversation ID. Optionally filter by Conversation ID. The window
  ## defaults to the last 24 hours. Each summary covers all of the Trace's Agent
  ## spans (invoke_agent, chat, execute_tool): the Agents and Conversation IDs seen,
  ## duration, token usage, models, providers, and LLM call, tool call and error
  ## counts.

  var q = initOrderedTable[string, string]()
  q["service"] = $service
  q["agent"] = $agent
  q["conversation_id"] = $conversationId
  q["from"] = $`from`
  q["to"] = $to
  q["per_page"] = $perPage
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/agents/traces", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityAgentsTracesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityAgentsTracesTraceId*(client: CloudflareClient,
                                                           accountId: types.WorkersObservabilityIdentifier,
                                                           traceId: string,
                                                           `from`: int64 = default(int64),
                                                           to: int64 = default(int64)): Future[GetAccountsAccountIdObservabilityAgentsTracesTraceIdResponse] {.async.} =
  ## Returns the summary of one Trace with Agent activity, with the same fields as
  ## the Trace list. Searches the full 7-day retention unless from or to narrow it.
  ## List the Trace's Agent spans with /agents/traces/{traceId}/events.

  var q = initOrderedTable[string, string]()
  q["from"] = $`from`
  q["to"] = $to
  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/agents/traces/{traceId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityAgentsTracesTraceIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityAgentsTracesTraceIdEvents*(client: CloudflareClient,
                                                                 accountId: types.WorkersObservabilityIdentifier,
                                                                 traceId: string,
                                                                 `from`: int64 = default(int64),
                                                                 to: int64 = default(int64),
                                                                 perPage: int64 = default(int64),
                                                                 cursor: string = default(string)): Future[GetAccountsAccountIdObservabilityAgentsTracesTraceIdEventsResponse] {.async.} =
  ## Returns a page of a Trace's Agent spans (invoke_agent, chat, execute_tool), its
  ## MCP client spans and their events, newest first. The Trace's summary doesn't
  ## count MCP client spans that aren't Agent spans, such as initialize. Trace and
  ## span IDs are the same as in the Worker's trace, and a span's parentSpanId links
  ## it into the Agent tree when its parent is among these spans. A span whose parent
  ## is elsewhere is a root, such as an Agent run started inside an MCP server's
  ## tool. Searches the full 7-day retention unless from or to narrow it. Continue
  ## with result_info.cursors.after; one page may not hold the whole tree.

  var q = initOrderedTable[string, string]()
  q["from"] = $`from`
  q["to"] = $to
  q["per_page"] = $perPage
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/agents/traces/{traceId}/events", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityAgentsTracesTraceIdEventsResponse)
  else:
    raise newException(CloudflareClientError, body)
