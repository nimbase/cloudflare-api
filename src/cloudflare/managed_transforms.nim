# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types


proc getZonesZoneIdManagedHeaders*(client: CloudflareClient,
                                   zoneId: types.ManagedTransformsZoneId): Future[JsonNode] {.async.} =
  ## Lists the available Managed Transforms for a zone, including their enabled
  ## state, grouped by request and response headers.

  let res = await client.httpGET(fmt"/zones/{zoneId}/managed_headers")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteZonesZoneIdManagedHeaders*(client: CloudflareClient,
                                      zoneId: types.ManagedTransformsZoneId): Future[AsyncResponse] {.async.} =
  ## Disables all Managed Transforms for a zone.

  let res = await client.httpDELETE(fmt"/zones/{zoneId}/managed_headers")
  return res

proc patchZonesZoneIdManagedHeaders*(client: CloudflareClient,
                                     zoneId: types.ManagedTransformsZoneId,
                                     body: types.ManagedTransformsManagedTransformsPatch): Future[JsonNode] {.async.} =
  ## Updates the enabled state of one or more Managed Transforms for a zone. Returns
  ## the available Managed Transforms and their updated state, grouped by request and
  ## response headers.

  let res = await client.httpPATCH(fmt"/zones/{zoneId}/managed_headers", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
