# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import ./private/metaclient
import ./private/types


proc getZonesZoneIdApiGatewayConfiguration*(client: CloudflareClient): Future[types.ApiShieldConfigurationSingleResponse] {.async.} =
  ## Returns the authentication identifier characteristics configured for the zone.
  ## Header, cookie, or JWT claim values identify distinct API sessions.

  let res = await client.httpGET("/zones/{zone_id}/api_gateway/configuration")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ApiShieldConfigurationSingleResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putZonesZoneIdApiGatewayConfiguration*(client: CloudflareClient,
                                            body: types.ApiShieldConfiguration): Future[types.ApiShieldConfigurationSingleResponse] {.async.} =
  ## Replaces the zone's authentication identifier characteristics used to identify
  ## distinct API sessions.

  let res = await client.httpPUT("/zones/{zone_id}/api_gateway/configuration", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ApiShieldConfigurationSingleResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getZonesZoneIdSessionIdentifier*(client: CloudflareClient): Future[types.ApiShieldSessionIdentifierResponse] {.async.} =
  ## Returns the fields a zone uses to identify sessions, and the ETag to update
  ## them.

  let res = await client.httpGET("/zones/{zone_id}/session_identifier")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ApiShieldSessionIdentifierResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putZonesZoneIdSessionIdentifier*(client: CloudflareClient,
                                      body: types.ApiShieldSessionIdentifierUpdate): Future[types.ApiShieldSessionIdentifierResponse] {.async.} =
  ## Replaces the fields a zone uses to identify sessions. The fields are replaced as
  ## one list,
  ## since their order matters. Send `If-Match` with the ETag you read to update only
  ## if the
  ## fields are still the ones you read, or `If-None-Match: *` to only set fields on
  ## a zone
  ## that has none. Each update resets the zone's rate limiting recommendations, and
  ## new ones
  ## can take 24 hours or more to appear.

  let res = await client.httpPUT("/zones/{zone_id}/session_identifier", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ApiShieldSessionIdentifierResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteZonesZoneIdSessionIdentifier*(client: CloudflareClient): Future[types.ApiShieldSessionIdentifierResponse] {.async.} =
  ## Removes the zone's session identifier. Send `If-Match` with the ETag you read to
  ## remove it
  ## only if the fields are still the ones you read. This resets the zone's rate
  ## limiting
  ## recommendations.

  let res = await client.httpDELETE("/zones/{zone_id}/session_identifier")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.ApiShieldSessionIdentifierResponse)
  else:
    raise newException(CloudflareClientError, body)
