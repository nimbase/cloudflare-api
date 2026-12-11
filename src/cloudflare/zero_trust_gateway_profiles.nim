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
  ZeroTrustGatewayProfileOrderByOption* = enum
    orderByName = "name"
    orderByCreatedAt = "created_at"
    orderByUpdatedAt = "updated_at"

  ZeroTrustGatewayProfileDirectionOption* = enum
    directionAsc = "asc"
    directionDesc = "desc"


proc getAccountsAccountIdGatewayProfiles*(client: CloudflareClient,
                                          accountId: types.ZeroTrustGatewayIdentifier2,
                                          filter: seq[string] = @[],
                                          search: string = default(string),
                                          orderBy: ZeroTrustGatewayProfileOrderByOption = orderByName,
                                          direction: ZeroTrustGatewayProfileDirectionOption = directionAsc): Future[types.ZeroTrustGatewayResponseCollection11] {.async.} =
  ## List the Zero Trust Gateway profiles the caller can read in an account.
  ## Returns all matching profiles in a single response.

  var q = initOrderedTable[string, string]()
  for v in filter: q["filter"] = $v
  q["search"] = $search
  q["order_by"] = $orderBy
  q["direction"] = $direction
  let res = await client.httpGET(fmt"/accounts/{accountId}/gateway/profiles", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ZeroTrustGatewayResponseCollection11)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdGatewayProfiles*(client: CloudflareClient,
                                           accountId: types.ZeroTrustGatewayIdentifier2,
                                           body: types.ZeroTrustGatewayProfileRequest): Future[types.ZeroTrustGatewaySingleResponse8] {.async.} =
  ## Create a reusable policy expression. The API derives its section and
  ## compatible filters from the expression. Reference the returned profile ID
  ## in a rule with `expand("<profile_id>")` in the matching `traffic`,
  ## `identity`, or `device_posture` field. Profile names must be unique
  ## within the account, ignoring case.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/gateway/profiles", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ZeroTrustGatewaySingleResponse8)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdGatewayProfilesProfileId*(client: CloudflareClient,
                                                   profileId: types.ZeroTrustGatewayUuid6,
                                                   accountId: types.ZeroTrustGatewayIdentifier2): Future[types.ZeroTrustGatewaySingleResponse8] {.async.} =
  ## Get a single Zero Trust Gateway profile.

  let res = await client.httpGET(fmt"/accounts/{accountId}/gateway/profiles/{profileId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ZeroTrustGatewaySingleResponse8)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdGatewayProfilesProfileId*(client: CloudflareClient,
                                                   profileId: types.ZeroTrustGatewayUuid6,
                                                   accountId: types.ZeroTrustGatewayIdentifier2,
                                                   body: types.ZeroTrustGatewayProfileRequest): Future[types.ZeroTrustGatewaySingleResponse8] {.async.} =
  ## Replace a profile's name, description, and expression. Supply both name
  ## and expression; omitting description clears it. Names must remain unique
  ## within the account, ignoring case.
  ##
  ## Expression changes apply to all rules referencing the profile. The API
  ## rejects changes that make any referencing rule invalid, and rejects
  ## changes to the derived section while rules reference the profile.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/gateway/profiles/{profileId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ZeroTrustGatewaySingleResponse8)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdGatewayProfilesProfileId*(client: CloudflareClient,
                                                      profileId: types.ZeroTrustGatewayUuid6,
                                                      accountId: types.ZeroTrustGatewayIdentifier2): Future[types.ZeroTrustGatewayEmptyResponse] {.async.} =
  ## Delete a profile. Remove all rule references first; deleting a profile
  ## that is still referenced returns `409`.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/gateway/profiles/{profileId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ZeroTrustGatewayEmptyResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdGatewayProfilesProfileIdReferences*(client: CloudflareClient,
                                                             profileId: types.ZeroTrustGatewayUuid6,
                                                             accountId: types.ZeroTrustGatewayIdentifier2): Future[types.ZeroTrustGatewayReferencesResponse] {.async.} =
  ## List the rules that reference a profile and that the caller can read.
  ## The total count includes all referencing rules, including rules the
  ## caller cannot read, so it may exceed the returned array's length.

  let res = await client.httpGET(fmt"/accounts/{accountId}/gateway/profiles/{profileId}/references")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ZeroTrustGatewayReferencesResponse)
  else:
    raise newException(CloudflareClientError, body)
