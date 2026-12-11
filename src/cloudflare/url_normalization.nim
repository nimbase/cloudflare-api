# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types


proc getZonesZoneIdUrlNormalization*(client: CloudflareClient,
                                     zoneId: types.UrlNormalizationZoneId): Future[JsonNode] {.async.} =
  ## Returns the URL normalization type and scope configured for the zone.

  let res = await client.httpGET(fmt"/zones/{zoneId}/url_normalization")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putZonesZoneIdUrlNormalization*(client: CloudflareClient,
                                     zoneId: types.UrlNormalizationZoneId,
                                     body: types.UrlNormalizationUrlNormalization): Future[JsonNode] {.async.} =
  ## Sets the URL normalization type and scope for the zone and returns the updated
  ## settings. The scope selects whether to normalize incoming URLs only, both
  ## incoming URLs and URLs sent to the origin, or neither. Cloudflare's baseline URL
  ## normalization still applies when the scope is none.

  let res = await client.httpPUT(fmt"/zones/{zoneId}/url_normalization", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteZonesZoneIdUrlNormalization*(client: CloudflareClient,
                                        zoneId: types.UrlNormalizationZoneId): Future[AsyncResponse] {.async.} =
  ## Deletes the URL normalization settings for the zone.

  let res = await client.httpDELETE(fmt"/zones/{zoneId}/url_normalization")
  return res
