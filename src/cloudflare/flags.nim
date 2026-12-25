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
  GetAccountsAccountIdFlagshipAppsAppIdFlagsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.FlagshipFlagsPage
    result_info: types.FlagshipResultInfo
    success: bool
  PostAccountsAccountIdFlagshipAppsAppIdFlagsRequest = object
    default_variation: string
    description: Option[string]
    enabled: bool
    key: string
    metadata: Option[JsonNode]
    public: Option[bool]
    rules: seq[types.FlagshipRule]
    `type`: Option[string]
    variations: JsonNode
  PostAccountsAccountIdFlagshipAppsAppIdFlagsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.FlagshipFlag
    success: bool
  GetAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.FlagshipFlag
    success: bool
  PutAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyRequest = object
    default_variation: string
    description: Option[string]
    enabled: bool
    key: string
    metadata: Option[JsonNode]
    public: Option[bool]
    rules: seq[types.FlagshipRule]
    `type`: Option[string]
    variations: JsonNode
  PutAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.FlagshipFlag
    success: bool
  DeleteAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.FlagshipDeleteFlagResult
    success: bool
  PatchAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyRequest = object
    default_variation: Option[string]
    description: Option[string]
    enabled: Option[bool]
    metadata: Option[JsonNode]
    public: Option[bool]
  PatchAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.FlagshipFlag
    success: bool

proc getAccountsAccountIdFlagshipAppsAppIdFlags*(client: CloudflareClient,
                                                 accountId: string,
                                                 appId: string,
                                                 limit: int64 = default(int64),
                                                 cursor: string = default(string)): Future[GetAccountsAccountIdFlagshipAppsAppIdFlagsResponse] {.async.} =
  ## Lists an app's flags ordered by key. Pass `cursor` from `result_info` to page
  ## forward; a null cursor indicates the last page.

  var q = initOrderedTable[string, string]()
  q["limit"] = $limit
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/flagship/apps/{appId}/flags", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdFlagshipAppsAppIdFlagsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdFlagshipAppsAppIdFlags*(client: CloudflareClient,
                                                  accountId: string,
                                                  appId: string,
                                                  body: PostAccountsAccountIdFlagshipAppsAppIdFlagsRequest): Future[PostAccountsAccountIdFlagshipAppsAppIdFlagsResponse] {.async.} =
  ## Creates a flag. Returns 409 if the key already exists. `type` is always inferred
  ## from variation values; legacy request-side values are ignored. Optional
  ## `metadata` can be attached at creation, and `public: true` lets anyone evaluate
  ## the flag without credentials, on the `/public/evaluate` and `/public/ofrep`
  ## routes only.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/flagship/apps/{appId}/flags", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, PostAccountsAccountIdFlagshipAppsAppIdFlagsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdFlagshipAppsAppIdFlagsFlagKey*(client: CloudflareClient,
                                                        accountId: string,
                                                        appId: string,
                                                        flagKey: string): Future[GetAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse] {.async.} =
  ## Returns the full flag definition including rules, variations, metadata, and
  ## audit fields.

  let res = await client.httpGET(fmt"/accounts/{accountId}/flagship/apps/{appId}/flags/{flagKey}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdFlagshipAppsAppIdFlagsFlagKey*(client: CloudflareClient,
                                                        accountId: string,
                                                        appId: string,
                                                        flagKey: string,
                                                        body: PutAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyRequest): Future[PutAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse] {.async.} =
  ## Replaces the entire flag definition. Omitted fields are cleared, not preserved —
  ## read before writing. The path key identifies the flag and cannot be renamed by
  ## changing the body `key`. A changelog entry is appended when the flag content
  ## actually changes; identical updates are no-ops.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/flagship/apps/{appId}/flags/{flagKey}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdFlagshipAppsAppIdFlagsFlagKey*(client: CloudflareClient,
                                                           accountId: string,
                                                           appId: string,
                                                           flagKey: string): Future[DeleteAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse] {.async.} =
  ## Deletes a flag permanently. After deletion propagates, direct evaluations return
  ## not found; typed binding accessors may return the caller-supplied default.
  ## Cannot be undone.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/flagship/apps/{appId}/flags/{flagKey}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdFlagshipAppsAppIdFlagsFlagKey*(client: CloudflareClient,
                                                          accountId: string,
                                                          appId: string,
                                                          flagKey: string,
                                                          body: PatchAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyRequest): Future[PatchAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse] {.async.} =
  ## Applies a partial update to lightweight flag fields: `enabled`, `public`,
  ## `description`, `metadata`, and `default_variation`. Only fields present in the
  ## request body are modified; omitted fields are preserved. `metadata: null` or an
  ## empty object clears metadata. `default_variation` must exist in the current
  ## `variations`. Structural changes to `variations` and `rules` use PUT. A
  ## changelog entry is appended when the flag content actually changes.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/flagship/apps/{appId}/flags/{flagKey}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdFlagshipAppsAppIdFlagsFlagKeyResponse)
  else:
    raise newException(CloudflareClientError, body)
