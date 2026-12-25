# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient
import ./private/types

type
  PostAccountsAccountIdZerotrustRoutesHostnameRequest = object
    comment: Option[types.TunnelHostnameComment]
    hostname: Option[types.TunnelHostname]
    match_type: Option[JsonNode]
    tunnel_id: Option[types.TunnelTunnelId3]
  PatchAccountsAccountIdZerotrustRoutesHostnameHostnameRouteIdRequest = object
    comment: Option[types.TunnelHostnameComment]
    hostname: Option[types.TunnelHostname]
    match_type: Option[types.TunnelHostnameRouteMatchType]
    tunnel_id: Option[types.TunnelTunnelId3]

proc getAccountsAccountIdZerotrustRoutesHostname*(client: CloudflareClient,
                                                  accountId: types.TunnelAccountId,
                                                  id: types.TunnelHostnameRouteId = default(types.TunnelHostnameRouteId),
                                                  hostname: types.TunnelHostname = default(types.TunnelHostname),
                                                  matchType: types.TunnelHostnameRouteMatchType = default(types.TunnelHostnameRouteMatchType),
                                                  hostnameSuffix: string = default(string),
                                                  tunnelId: types.TunnelTunnelId3 = default(types.TunnelTunnelId3),
                                                  comment: types.TunnelHostnameQueryComment = default(types.TunnelHostnameQueryComment),
                                                  existedAt: types.TunnelExistedAt = default(types.TunnelExistedAt),
                                                  isDeleted: bool = false,
                                                  perPage: types.TunnelPerPage = default(types.TunnelPerPage),
                                                  page: types.TunnelPageNumber = default(types.TunnelPageNumber)): Future[types.TunnelHostnameRouteResponseCollection] {.async.} =
  ## Lists and filters hostname routes in an account.

  var q = initOrderedTable[string, string]()
  q["id"] = $id
  q["hostname"] = $hostname
  q["match_type"] = $matchType
  q["hostname_suffix"] = $hostnameSuffix
  q["tunnel_id"] = $tunnelId
  q["comment"] = $comment
  q["existed_at"] = $existedAt
  q["is_deleted"] = $isDeleted
  q["per_page"] = $perPage
  q["page"] = $page
  let res = await client.httpGET(fmt"/accounts/{accountId}/zerotrust/routes/hostname", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRouteResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdZerotrustRoutesHostname*(client: CloudflareClient,
                                                   accountId: types.TunnelAccountId,
                                                   body: PostAccountsAccountIdZerotrustRoutesHostnameRequest): Future[types.TunnelHostnameRouteResponseSingle] {.async.} =
  ## Create a hostname route. If `match_type` is omitted, the route matches the
  ## hostname and all of its subdomains (`suffix`).

  let res = await client.httpPOST(fmt"/accounts/{accountId}/zerotrust/routes/hostname", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRouteResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdZerotrustRoutesHostnameResolveHostname*(client: CloudflareClient,
                                                                 accountId: types.TunnelAccountId,
                                                                 hostname: string): Future[types.TunnelHostnameRouteResolutionResponse] {.async.} =
  ## Returns matching Tunnel hostname routes in precedence order: exact first, then
  ## longest suffix. Does not perform DNS resolution.

  let res = await client.httpGET(fmt"/accounts/{accountId}/zerotrust/routes/hostname/resolve/{hostname}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRouteResolutionResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdZerotrustRoutesHostnameHostnameRouteId*(client: CloudflareClient,
                                                                 accountId: types.TunnelAccountId,
                                                                 hostnameRouteId: types.TunnelHostnameRouteId): Future[types.TunnelHostnameRouteResponseSingle] {.async.} =
  ## Get a hostname route.

  let res = await client.httpGET(fmt"/accounts/{accountId}/zerotrust/routes/hostname/{hostnameRouteId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRouteResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdZerotrustRoutesHostnameHostnameRouteId*(client: CloudflareClient,
                                                                    accountId: types.TunnelAccountId,
                                                                    hostnameRouteId: types.TunnelHostnameRouteId): Future[types.TunnelHostnameRouteResponseSingle] {.async.} =
  ## Delete a hostname route.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/zerotrust/routes/hostname/{hostnameRouteId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRouteResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdZerotrustRoutesHostnameHostnameRouteId*(client: CloudflareClient,
                                                                   accountId: types.TunnelAccountId,
                                                                   hostnameRouteId: types.TunnelHostnameRouteId,
                                                                   body: PatchAccountsAccountIdZerotrustRoutesHostnameHostnameRouteIdRequest): Future[types.TunnelHostnameRouteResponseSingle] {.async.} =
  ## Updates a hostname route in place. If `match_type` is omitted, the existing
  ## match type is preserved.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/zerotrust/routes/hostname/{hostnameRouteId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRouteResponseSingle)
  else:
    raise newException(CloudflareClientError, body)
