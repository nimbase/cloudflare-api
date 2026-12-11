# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  PostAccountsAccountIdAiV1ChatCompletionsRequest = object
    messages: seq[JsonNode]
    model: string
    stream: Option[bool]
  PostAccountsAccountIdAiV1ChatCompletionsResponse* = object
    choices: seq[JsonNode]
    created: float64
    id: string
    model: string
    `object`: string
  PostAccountsAccountIdAiV1EmbeddingsRequest = object
    input: JsonNode
    model: string
  PostAccountsAccountIdAiV1EmbeddingsResponse* = object
    data: seq[JsonNode]
    model: string
    `object`: string
  PostAccountsAccountIdAiV1ResponsesRequest = object
    input: Option[JsonNode]
    model: Option[string]
    previous_response_id: Option[string]
    store: Option[bool]
    stream: Option[bool]
  PostAccountsAccountIdAiV1ResponsesResponse* = object
    created: float64
    id: string
    model: string
    `object`: string

proc postAccountsAccountIdAiV1ChatCompletions*(client: CloudflareClient,
                                               accountId: string,
                                               body: PostAccountsAccountIdAiV1ChatCompletionsRequest): Future[PostAccountsAccountIdAiV1ChatCompletionsResponse] {.async.} =
  ## Creates a chat completion using an OpenAI-compatible API backed by Workers AI
  ## models. Supports both JSON and Server-Sent Events streaming responses.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai/v1/chat/completions", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiV1ChatCompletionsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAiV1Embeddings*(client: CloudflareClient,
                                          accountId: string,
                                          body: PostAccountsAccountIdAiV1EmbeddingsRequest): Future[PostAccountsAccountIdAiV1EmbeddingsResponse] {.async.} =
  ## Generates vector embeddings for the provided input text using an
  ## OpenAI-compatible API backed by Workers AI models.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai/v1/embeddings", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiV1EmbeddingsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAiV1Responses*(client: CloudflareClient,
                                         accountId: string,
                                         body: PostAccountsAccountIdAiV1ResponsesRequest): Future[PostAccountsAccountIdAiV1ResponsesResponse] {.async.} =
  ## Creates a model response using an OpenAI Responses-compatible API backed by
  ## Workers AI models. Supports both JSON and Server-Sent Events streaming
  ## responses.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai/v1/responses", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiV1ResponsesResponse)
  else:
    raise newException(CloudflareClientError, body)
