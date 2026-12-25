# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types

type
  IntegrationDirectionOption* = enum
    directionAsc = "asc"
    directionDesc = "desc"

  IntegrationOrderOption* = enum
    orderApplication = "application"
    orderCreated = "created"
    orderName = "name"
    orderStatus = "status"

  IntegrationStatusOption* = enum
    statusHealthy = "Healthy"
    statusInitializing = "Initializing"
    statusOffline = "Offline"
    statusUnhealthy = "Unhealthy"


proc getAccountsAccountIdOneIntegrations*(client: CloudflareClient,
                                          accountId: string,
                                          application: string = default(string),
                                          direction: IntegrationDirectionOption = directionAsc,
                                          dlpEnabled: bool = default(bool),
                                          order: IntegrationOrderOption = orderApplication,
                                          page: int64 = default(int64),
                                          pageSize: int64 = default(int64),
                                          search: string = default(string),
                                          status: IntegrationStatusOption = statusHealthy,
                                          useCases: string = default(string)): Future[types.OnePaginatedIntegrationV2ListItemList] {.async.} =
  ## Returns a paginated list of integrations for the account.

  var q = initOrderedTable[string, string]()
  q["application"] = $application
  q["direction"] = $direction
  q["dlp_enabled"] = $dlpEnabled
  q["order"] = $order
  q["page"] = $page
  q["page_size"] = $pageSize
  q["search"] = $search
  q["status"] = $status
  q["use_cases"] = $useCases
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/integrations", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedIntegrationV2ListItemList)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdOneIntegrations*(client: CloudflareClient,
                                           accountId: string,
                                           body: types.OneIntegrationV2CreateRequest): Future[types.OneIntegrationCreateResponse] {.async.} =
  ## Creates a new integration for the specified application. For other auth methods,
  ## use `GET /v2/applications/{application_id}/credential-guide` to see the required
  ## credential structure and example payloads for each vendor.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/one/integrations", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.OneIntegrationCreateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneIntegrationsId*(client: CloudflareClient,
                                            accountId: string, id: string): Future[types.OneIntegrationDetailResponse] {.async.} =
  ## Returns full integration details including use cases and permissions.

  let res = await client.httpGET(fmt"/accounts/{accountId}/one/integrations/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OneIntegrationDetailResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdOneIntegrationsId*(client: CloudflareClient,
                                               accountId: string, id: string): Future[AsyncResponse] {.async.} =
  ## Delete an integration by soft-deleting it.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/one/integrations/{id}")
  return res

proc patchAccountsAccountIdOneIntegrationsId*(client: CloudflareClient,
                                              accountId: string, id: string,
                                              body: types.OnePatchedUpdateIntegrationV2Request): Future[types.OneIntegrationUpdateResponse] {.async.} =
  ## Updates an integration's name, permissions, DLP profiles, use cases,
  ## credentials, or GitLab resources.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/one/integrations/{id}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OneIntegrationUpdateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneIntegrationsIdOauthAppsAppId*(client: CloudflareClient,
                                                          accountId: string,
                                                          appId: string,
                                                          id: string): Future[types.OneOAuthAppDetailResponse] {.async.} =
  ## Returns one third-party OAuth app authorized in the integration, with its
  ## permissions.

  let res = await client.httpGET(fmt"/accounts/{accountId}/one/integrations/{id}/oauth-apps/{appId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OneOAuthAppDetailResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneIntegrationsIdOauthAppsAppIdGlobalGrants*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      appId: string,
                                                                      id: string): Future[types.OnePaginatedOAuthUserGrantList] {.async.} =
  ## Returns the app's grants to all users, one per vendor grant.

  let res = await client.httpGET(fmt"/accounts/{accountId}/one/integrations/{id}/oauth-apps/{appId}/global-grants")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedOAuthUserGrantList)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneIntegrationsIdOauthAppsAppIdUsers*(client: CloudflareClient,
                                                               accountId: string,
                                                               appId: string,
                                                               id: string,
                                                               page: int64 = default(int64),
                                                               pageSize: int64 = default(int64),
                                                               permission: string = default(string),
                                                               resource: string = default(string),
                                                               search: string = default(string)): Future[types.OnePaginatedOAuthAppUserList] {.async.} =
  ## Returns a paginated list of users who authorized the OAuth app.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["page_size"] = $pageSize
  q["permission"] = $permission
  q["resource"] = $resource
  q["search"] = $search
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/integrations/{id}/oauth-apps/{appId}/users", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedOAuthAppUserList)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdOneIntegrationsIdPause*(client: CloudflareClient,
                                                  accountId: string, id: string): Future[types.OneIntegrationPauseResponse] {.async.} =
  ## Pauses an integration, stopping all crawlers.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/one/integrations/{id}/pause")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OneIntegrationPauseResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdOneIntegrationsIdResume*(client: CloudflareClient,
                                                   accountId: string, id: string): Future[types.OneIntegrationResumeResponse] {.async.} =
  ## Resumes a paused integration, restarting crawlers.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/one/integrations/{id}/resume")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OneIntegrationResumeResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneOauthApps*(client: CloudflareClient,
                                       accountId: string,
                                       integration: string = default(string),
                                       page: int64 = default(int64),
                                       pageSize: int64 = default(int64),
                                       search: string = default(string)): Future[types.OnePaginatedOAuthAppListItemList] {.async.} =
  ## Returns a paginated list of third-party OAuth apps authorized in the account's
  ## integrations.

  var q = initOrderedTable[string, string]()
  q["integration"] = $integration
  q["page"] = $page
  q["page_size"] = $pageSize
  q["search"] = $search
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/oauth-apps", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedOAuthAppListItemList)
  else:
    raise newException(CloudflareClientError, body)
