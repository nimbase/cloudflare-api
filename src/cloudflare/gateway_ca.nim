# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdAccessGatewayCa*(client: CloudflareClient,
                                          accountId: types.AccessIdentifier): Future[types.AccessSingleResponse8] {.async.} =
  ## Gets the account's SSH Certificate Authority (CA). An account has at most one.
  ## Returns 404 with error code 12112 if the account has none.

  let res = await client.httpGET(fmt"/accounts/{accountId}/access/gateway_ca")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AccessSingleResponse8)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAccessGatewayCa*(client: CloudflareClient,
                                           accountId: types.AccessIdentifier): Future[types.AccessSingleResponse8] {.async.} =
  ## Adds a new SSH Certificate Authority (CA). An account has at most one. Returns
  ## 409 with error code 12114 if the account already has one.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/access/gateway_ca")
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.AccessSingleResponse8)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdAccessGatewayCa*(client: CloudflareClient,
                                             accountId: types.AccessIdentifier): Future[types.AccessIdResponse] {.async.} =
  ## Deletes the account's SSH Certificate Authority (CA). Succeeds, with an empty
  ## `id`, if the account has none.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/access/gateway_ca")
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.AccessIdResponse)
  else:
    raise newException(CloudflareClientError, body)
