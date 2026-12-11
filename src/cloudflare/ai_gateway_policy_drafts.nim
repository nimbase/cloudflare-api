# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  GetAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse* = object
    result: seq[JsonNode]
      ## The drafts.
    result_info: JsonNode
      ## Pagination details.
    success: bool
      ## Whether the request succeeded.
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsRequest = object
    action: JsonNode
    actor: string
    condition: string
    enabled: Option[bool]
    name: string
    resource: JsonNode
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse* = object
    result: JsonNode
      ## The policy.
    success: bool
      ## Whether the request succeeded.
  DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse* = object
    result: JsonNode
    success: bool
      ## Whether the request succeeded.
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsCommitRequest = object
    ids: Option[seq[string]]
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsCommitResponse* = object
    result: JsonNode
    success: bool
      ## Whether the request succeeded.
  GetAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse* = object
    result: JsonNode
      ## The policy.
    success: bool
      ## Whether the request succeeded.
  PutAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdRequest = object
    action: JsonNode
    actor: string
    condition: string
    enabled: bool
    name: string
    resource: JsonNode
  PutAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse* = object
    result: JsonNode
      ## The policy.
    success: bool
      ## Whether the request succeeded.
  DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse* = object
    result: JsonNode
    success: bool
      ## Whether the request succeeded.

proc getAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDrafts*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 gatewayId: string,
                                                                 page: int64 = 1,
                                                                 perPage: int64 = 100): Future[GetAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse] {.async.} =
  ## Lists the drafts on a gateway, oldest first. The dashboard and the API share
  ## them.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDrafts*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  gatewayId: string,
                                                                  body: PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsRequest): Future[PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse] {.async.} =
  ## Saves a draft of a new policy. It applies to no requests until committed. A
  ## gateway can have up to 100 drafts.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDrafts*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    gatewayId: string): Future[DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse] {.async.} =
  ## Discards every draft on a gateway, including drafts saved in the dashboard. Live
  ## policies are unchanged.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsCommit*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        gatewayId: string,
                                                                        body: PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsCommitRequest): Future[PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsCommitResponse] {.async.} =
  ## Makes drafts live, oldest first: the drafts in `ids`, or every draft on the
  ## gateway, including drafts saved in the dashboard, when `ids` is left out. A
  ## draft that fails stays a draft and is listed in `failed`; the rest still commit.
  ## Committed changes apply to requests within 15 minutes. Refuses, committing
  ## nothing, when the gateway would have more than 100 policies.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts/commit", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsCommitResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsId*(client: CloudflareClient,
                                                                   accountId: string,
                                                                   gatewayId: string,
                                                                   id: string): Future[GetAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse] {.async.} =
  ## Retrieves a draft on a gateway.

  let res = await client.httpGET(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsId*(client: CloudflareClient,
                                                                   accountId: string,
                                                                   gatewayId: string,
                                                                   id: string,
                                                                   body: PutAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdRequest): Future[PutAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse] {.async.} =
  ## Saves a draft of a live policy, or replaces an existing draft. Every field is
  ## required.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts/{id}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsId*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      gatewayId: string,
                                                                      id: string): Future[DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse] {.async.} =
  ## Discards a draft. The live policy, if any, is unchanged.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policy_drafts/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPolicyDraftsIdResponse)
  else:
    raise newException(CloudflareClientError, body)
