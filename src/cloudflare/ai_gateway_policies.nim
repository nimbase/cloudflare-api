# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse* = object
    result: seq[JsonNode]
      ## The policies.
    result_info: JsonNode
      ## Pagination details.
    success: bool
      ## Whether the request succeeded.
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesRequest = object
    action: JsonNode
    actor: string
    condition: string
    enabled: Option[bool]
    name: string
    resource: JsonNode
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse* = object
    result: JsonNode
      ## The policy.
    success: bool
      ## Whether the request succeeded.
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateRequest = object
    draft_ids: Option[seq[string]]
    identity: JsonNode
    model: string
    provider: string
    spent: Option[JsonNode]
  PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateResponse* = object
    result: JsonNode
      ## The decision for the test request.
    success: bool
      ## Whether the request succeeded.
  GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse* = object
    result: JsonNode
      ## The policy.
    success: bool
      ## Whether the request succeeded.
  DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse* = object
    result: JsonNode
      ## The deleted policy.
    success: bool
      ## Whether the request succeeded.
  PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdRequest = object
    action: Option[JsonNode]
    actor: Option[string]
    condition: Option[string]
    enabled: Option[bool]
    name: Option[string]
    resource: Option[JsonNode]
  PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse* = object
    result: JsonNode
      ## The policy.
    success: bool
      ## Whether the request succeeded.
  GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsageResponse* = object
    result: JsonNode
      ## The policy's usage.
    success: bool
      ## Whether the request succeeded.

proc getAccountsAccountIdAiGatewayGatewaysGatewayIdPolicies*(client: CloudflareClient,
                                                             accountId: string,
                                                             gatewayId: string,
                                                             page: int64 = 1,
                                                             perPage: int64 = 100): Future[GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse] {.async.} =
  ## Lists the policies on a gateway, oldest first.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAiGatewayGatewaysGatewayIdPolicies*(client: CloudflareClient,
                                                              accountId: string,
                                                              gatewayId: string,
                                                              body: PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesRequest): Future[PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse] {.async.} =
  ## Creates a policy on a gateway. It applies to requests within 15 minutes. A
  ## gateway can have up to 100 policies.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulate*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      gatewayId: string,
                                                                      body: PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateRequest): Future[PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateResponse] {.async.} =
  ## Shows what the gateway's policies would decide for a test request, without
  ## sending it or recording spend. Pass `draft_ids` to apply drafts over the live
  ## policies first: the result is what committing those drafts would decide.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies/simulate", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesSimulateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesId*(client: CloudflareClient,
                                                               accountId: string,
                                                               gatewayId: string,
                                                               id: string): Future[GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse] {.async.} =
  ## Retrieves a policy on a gateway.

  let res = await client.httpGET(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesId*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  gatewayId: string,
                                                                  id: string): Future[DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse] {.async.} =
  ## Deletes a policy from a gateway. It also discards the policy's draft, if any.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesId*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 gatewayId: string,
                                                                 id: string,
                                                                 body: PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdRequest): Future[PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse] {.async.} =
  ## Changes the fields you send. Each one replaces the stored field whole, and
  ## fields you leave out keep their values. The change applies to requests within 15
  ## minutes. It also discards the policy's draft, if any.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies/{id}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsage*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    gatewayId: string,
                                                                    id: string,
                                                                    start: string = default(string),
                                                                    `end`: string = default(string)): Future[GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsageResponse] {.async.} =
  ## Returns the spend and request count a policy matched in a time range, broken
  ## down by each value of the policy's actor dimensions. Costs are in USD. Without
  ## `end`, the range ends now. Without `start`, it starts at the beginning of the
  ## last `period` that starts before `end` for a `named-interval` limit, `window`
  ## seconds before `end` for a `fixed` or `sliding` limit, or 7 days before `end`
  ## for any other policy, and never more than 90 days before `end`. The range can't
  ## exceed 90 days.

  var q = initOrderedTable[string, string]()
  q["start"] = $start
  q["end"] = $`end`
  let res = await client.httpGET(fmt"/accounts/{accountId}/ai-gateway/gateways/{gatewayId}/policies/{id}/usage", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdAiGatewayGatewaysGatewayIdPoliciesIdUsageResponse)
  else:
    raise newException(CloudflareClientError, body)
