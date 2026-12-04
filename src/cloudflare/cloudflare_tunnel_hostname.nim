# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdWarpTunnelIdHostnames*(client: CloudflareClient,
                                                accountId: types.TunnelAccountId,
                                                tunnelId: types.TunnelTunnelId3,
                                                hostname: string = default(string),
                                                canonical: bool = default(bool),
                                                isDeleted: bool = false,
                                                perPage: types.TunnelPerPage = default(types.TunnelPerPage),
                                                page: types.TunnelPageNumber = default(types.TunnelPageNumber)): Future[types.TunnelHostnameRecordResponseCollection] {.async.} =
  ## Lists and filters the hostnames assigned to a device tunnel.

  var q = initOrderedTable[string, string]()
  q["hostname"] = $hostname
  q["canonical"] = $canonical
  q["is_deleted"] = $isDeleted
  q["per_page"] = $perPage
  q["page"] = $page
  let res = await client.httpGET(fmt"/accounts/{accountId}/warp/{tunnelId}/hostnames", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdWarpTunnelIdHostnames*(client: CloudflareClient,
                                                 accountId: types.TunnelAccountId,
                                                 tunnelId: types.TunnelTunnelId3,
                                                 body: types.TunnelPostHostnameRecordBody): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Assigns a hostname to a device tunnel. If the tunnel has no active hostnames,
  ## the new hostname is always canonical.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/warp/{tunnelId}/hostnames", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdWarpTunnelIdHostnamesHostnameId*(client: CloudflareClient,
                                                          accountId: types.TunnelAccountId,
                                                          tunnelId: types.TunnelTunnelId3,
                                                          hostnameId: types.TunnelHostnameRecordId): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Fetches a hostname assigned to a device tunnel.

  let res = await client.httpGET(fmt"/accounts/{accountId}/warp/{tunnelId}/hostnames/{hostnameId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdWarpTunnelIdHostnamesHostnameId*(client: CloudflareClient,
                                                             accountId: types.TunnelAccountId,
                                                             tunnelId: types.TunnelTunnelId3,
                                                             hostnameId: types.TunnelHostnameRecordId): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Deletes a hostname assigned to a device tunnel.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/warp/{tunnelId}/hostnames/{hostnameId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdWarpTunnelIdHostnamesHostnameId*(client: CloudflareClient,
                                                            accountId: types.TunnelAccountId,
                                                            tunnelId: types.TunnelTunnelId3,
                                                            hostnameId: types.TunnelHostnameRecordId,
                                                            body: types.TunnelPatchHostnameRecordBody): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Updates the hostname value or makes it canonical. To unset a canonical hostname,
  ## make a different hostname canonical instead.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/warp/{tunnelId}/hostnames/{hostnameId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdWarpConnectorTunnelIdHostnames*(client: CloudflareClient,
                                                         accountId: types.TunnelAccountId,
                                                         tunnelId: types.TunnelTunnelId3,
                                                         hostname: string = default(string),
                                                         canonical: bool = default(bool),
                                                         isDeleted: bool = false,
                                                         perPage: types.TunnelPerPage = default(types.TunnelPerPage),
                                                         page: types.TunnelPageNumber = default(types.TunnelPageNumber)): Future[types.TunnelHostnameRecordResponseCollection] {.async.} =
  ## Lists and filters the hostnames assigned to a Mesh node tunnel.

  var q = initOrderedTable[string, string]()
  q["hostname"] = $hostname
  q["canonical"] = $canonical
  q["is_deleted"] = $isDeleted
  q["per_page"] = $perPage
  q["page"] = $page
  let res = await client.httpGET(fmt"/accounts/{accountId}/warp_connector/{tunnelId}/hostnames", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdWarpConnectorTunnelIdHostnames*(client: CloudflareClient,
                                                          accountId: types.TunnelAccountId,
                                                          tunnelId: types.TunnelTunnelId3,
                                                          body: types.TunnelPostHostnameRecordBody): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Assigns a hostname to a Mesh node tunnel. If the tunnel has no active hostnames,
  ## the new hostname is always canonical.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/warp_connector/{tunnelId}/hostnames", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdWarpConnectorTunnelIdHostnamesHostnameId*(client: CloudflareClient,
                                                                   accountId: types.TunnelAccountId,
                                                                   tunnelId: types.TunnelTunnelId3,
                                                                   hostnameId: types.TunnelHostnameRecordId): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Fetches a hostname assigned to a Mesh node tunnel.

  let res = await client.httpGET(fmt"/accounts/{accountId}/warp_connector/{tunnelId}/hostnames/{hostnameId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdWarpConnectorTunnelIdHostnamesHostnameId*(client: CloudflareClient,
                                                                      accountId: types.TunnelAccountId,
                                                                      tunnelId: types.TunnelTunnelId3,
                                                                      hostnameId: types.TunnelHostnameRecordId): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Deletes a hostname assigned to a Mesh node tunnel.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/warp_connector/{tunnelId}/hostnames/{hostnameId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdWarpConnectorTunnelIdHostnamesHostnameId*(client: CloudflareClient,
                                                                     accountId: types.TunnelAccountId,
                                                                     tunnelId: types.TunnelTunnelId3,
                                                                     hostnameId: types.TunnelHostnameRecordId,
                                                                     body: types.TunnelPatchHostnameRecordBody): Future[types.TunnelHostnameRecordResponseSingle] {.async.} =
  ## Updates the hostname value or makes it canonical. To unset a canonical hostname,
  ## make a different hostname canonical instead.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/warp_connector/{tunnelId}/hostnames/{hostnameId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.TunnelHostnameRecordResponseSingle)
  else:
    raise newException(CloudflareClientError, body)
