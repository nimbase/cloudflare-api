# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options]
import ./private/metaclient
import ./private/types

type
  PutAccountsAccountIdAccessKeysRequest = object
    enable_post_quantum_keys: Option[types.AccessEnablePostQuantumKeys]
    key_rotation_interval_days: Option[types.AccessKeyRotationIntervalDays]
  AccessKeyConfigurationAlgorithmOption* = enum
    algorithmRS256 = "RS256"
    algorithmMLDSA44 = "ML-DSA-44"


proc getAccountsAccountIdAccessKeys*(client: CloudflareClient,
                                     accountId: types.AccessIdentifier): Future[types.AccessSingleResponse13] {.async.} =
  ## Gets the Access key rotation settings for an account.

  let res = await client.httpGET(fmt"/accounts/{accountId}/access/keys")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AccessSingleResponse13)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdAccessKeys*(client: CloudflareClient,
                                     accountId: types.AccessIdentifier,
                                     body: PutAccountsAccountIdAccessKeysRequest): Future[types.AccessSingleResponse13] {.async.} =
  ## Updates the Access key rotation settings for an account. Settings left out of
  ## the request keep their current value.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/access/keys", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AccessSingleResponse13)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdAccessKeysRotate*(client: CloudflareClient,
                                            accountId: types.AccessIdentifier,
                                            algorithm: AccessKeyConfigurationAlgorithmOption = algorithmRS256): Future[types.AccessSingleResponse13] {.async.} =
  ## Perfoms a key rotation for an account.

  var q = initOrderedTable[string, string]()
  q["algorithm"] = $algorithm
  let res = await client.httpPOST(fmt"/accounts/{accountId}/access/keys/rotate", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AccessSingleResponse13)
  else:
    raise newException(CloudflareClientError, body)
