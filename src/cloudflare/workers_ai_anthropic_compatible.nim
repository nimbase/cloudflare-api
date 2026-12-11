# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  PostAccountsAccountIdAiV1MessagesRequest = object
    max_tokens: float64
    messages: seq[JsonNode]
    model: string
    stream: Option[bool]
  PostAccountsAccountIdAiV1MessagesResponse* = object
    id: string
    model: string
    role: string
    `type`: string

proc postAccountsAccountIdAiV1Messages*(client: CloudflareClient,
                                        accountId: string,
                                        body: PostAccountsAccountIdAiV1MessagesRequest): Future[PostAccountsAccountIdAiV1MessagesResponse] {.async.} =
  ## Creates a message using an Anthropic Messages-compatible API backed by Workers
  ## AI and AI Gateway models. Supports both JSON and Server-Sent Events streaming
  ## responses.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai/v1/messages", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiV1MessagesResponse)
  else:
    raise newException(CloudflareClientError, body)
