# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[json]
import ./private/metaclient


proc getVersionsCalendar*(client: CloudflareClient): Future[JsonNode] {.async.} =
  ## Returns the release calendar for the Cloudflare API versioning system. Each
  ## entry contains a date, train name, and composite version tag that clients use in
  ## the `api-version` request header. Releases are grouped into named trains; new
  ## trains occur roughly every six months but may happen more frequently when a
  ## specific need arises. A release is listed from its release date (UTC); future
  ## releases are not advertised. Requests that omit the `api-version` header fall
  ## back to the earliest release on the calendar. The list grows by one entry with
  ## each release (roughly monthly), and the `rolling` entry moves to the newest
  ## release.

  let res = await client.httpGET("/versions/calendar")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
