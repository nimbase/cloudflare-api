# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc postAccountsAccountIdWalletsActivation*(client: CloudflareClient,
                                             accountId: types.MonetizationAccountIdentifier,
                                             body: types.MonetizationWalletsActivationInput): Future[types.MonetizationWalletsActivationResponse] {.async.} =
  ## Records acceptance of the wallets terms of service and enables wallets for the
  ## account. Only accounts approved for Monetization Gateway can activate wallets;
  ## any other account is forbidden.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/wallets/activation", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.MonetizationWalletsActivationResponse)
  else:
    raise newException(CloudflareClientError, body)
