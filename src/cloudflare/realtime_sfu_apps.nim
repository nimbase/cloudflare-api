# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdCallsApps*(client: CloudflareClient,
                                    accountId: types.CallsAccountIdentifier): Future[types.CallsAppResponseCollection] {.async.} =
  ## Lists all Realtime SFU apps in the Cloudflare account. Deprecated. Use `GET
  ## /accounts/{account_id}/realtime/sfu_apps` instead (requires Realtime API token
  ## permissions rather than Calls permissions). Scheduled for removal on 2027-09-15.

  let res = await client.httpGET(fmt"/accounts/{accountId}/calls/apps")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCallsApps*(client: CloudflareClient,
                                     accountId: types.CallsAccountIdentifier,
                                     body: types.CallsAppEditableFields): Future[types.CallsAppResponseSingleWithSecret] {.async.} =
  ## Creates a Realtime SFU app. Deprecated. Use `POST
  ## /accounts/{account_id}/realtime/sfu_apps` instead (requires Realtime API token
  ## permissions rather than Calls permissions). Scheduled for removal on 2027-09-15.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/calls/apps", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.CallsAppResponseSingleWithSecret)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCallsAppsAppId*(client: CloudflareClient,
                                         appId: types.CallsIdentifier,
                                         accountId: types.CallsAccountIdentifier): Future[types.CallsAppResponseSingle] {.async.} =
  ## Fetches details for a single Realtime SFU app. Deprecated. Use `GET
  ## /accounts/{account_id}/realtime/sfu_apps/{app_id}` instead (requires Realtime
  ## API token permissions rather than Calls permissions). Scheduled for removal on
  ## 2027-09-15.

  let res = await client.httpGET(fmt"/accounts/{accountId}/calls/apps/{appId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdCallsAppsAppId*(client: CloudflareClient,
                                         appId: types.CallsIdentifier,
                                         accountId: types.CallsAccountIdentifier,
                                         body: types.CallsAppEditableFields): Future[types.CallsAppResponseSingle] {.async.} =
  ## Updates details for a single Realtime SFU app. Deprecated. Use `PUT
  ## /accounts/{account_id}/realtime/sfu_apps/{app_id}` instead (requires Realtime
  ## API token permissions rather than Calls permissions). Scheduled for removal on
  ## 2027-09-15.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/calls/apps/{appId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCallsAppsAppId*(client: CloudflareClient,
                                            appId: types.CallsIdentifier,
                                            accountId: types.CallsAccountIdentifier): Future[types.CallsAppResponseSingle] {.async.} =
  ## Deletes a Realtime SFU app. Deprecated. Use `DELETE
  ## /accounts/{account_id}/realtime/sfu_apps/{app_id}` instead (requires Realtime
  ## API token permissions rather than Calls permissions). Scheduled for removal on
  ## 2027-09-15.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/calls/apps/{appId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCallsAppsAppIdSecretsRotate*(client: CloudflareClient,
                                                       accountId: types.CallsAccountIdentifier,
                                                       appId: types.CallsIdentifier): Future[types.CallsAppSecretRotationResponse] {.async.} =
  ## Deprecated. Use `POST
  ## /accounts/{account_id}/realtime/sfu_apps/{app_id}/secrets/rotate` instead.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/calls/apps/{appId}/secrets/rotate")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppSecretRotationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRealtimeSfuApps*(client: CloudflareClient,
                                          accountId: types.CallsAccountIdentifier): Future[types.CallsAppResponseCollection] {.async.} =
  ## Lists all apps in the Cloudflare account

  let res = await client.httpGET(fmt"/accounts/{accountId}/realtime/sfu_apps")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdRealtimeSfuApps*(client: CloudflareClient,
                                           accountId: types.CallsAccountIdentifier,
                                           body: types.CallsAppEditableFields): Future[types.CallsAppResponseSingleWithSecret] {.async.} =
  ## Creates a Realtime SFU app. An app is an isolated namespace in which sessions
  ## can access the app's tracks.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/realtime/sfu_apps", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.CallsAppResponseSingleWithSecret)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRealtimeSfuAppsAppId*(client: CloudflareClient,
                                               appId: types.CallsIdentifier,
                                               accountId: types.CallsAccountIdentifier): Future[types.CallsAppResponseSingle] {.async.} =
  ## Fetches details for a single Realtime SFU app.

  let res = await client.httpGET(fmt"/accounts/{accountId}/realtime/sfu_apps/{appId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdRealtimeSfuAppsAppId*(client: CloudflareClient,
                                               appId: types.CallsIdentifier,
                                               accountId: types.CallsAccountIdentifier,
                                               body: types.CallsAppEditableFields): Future[types.CallsAppResponseSingle] {.async.} =
  ## Updates details for a single Realtime SFU app.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/realtime/sfu_apps/{appId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdRealtimeSfuAppsAppId*(client: CloudflareClient,
                                                  appId: types.CallsIdentifier,
                                                  accountId: types.CallsAccountIdentifier): Future[types.CallsAppResponseSingle] {.async.} =
  ## Deletes a Realtime SFU app.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/realtime/sfu_apps/{appId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdRealtimeSfuAppsAppIdSecretsRotate*(client: CloudflareClient,
                                                             accountId: types.CallsAccountIdentifier,
                                                             appId: types.CallsIdentifier): Future[types.CallsAppSecretRotationResponse] {.async.} =
  ## Issues a new secret without changing the app ID. Store the returned secret
  ## securely; it cannot be retrieved later. The previous secret remains valid for up
  ## to seven days. Rotating again replaces that previous secret, so do not
  ## automatically retry this request.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/realtime/sfu_apps/{appId}/secrets/rotate")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.CallsAppSecretRotationResponse)
  else:
    raise newException(CloudflareClientError, body)
