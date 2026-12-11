# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient

type
  GetRadarZeroWireBriefingsResponse* = object
    result: JsonNode
    success: bool
  GetRadarZeroWireBriefingsSlugResponse* = object
    result: JsonNode
    success: bool

proc getRadarZeroWireBriefings*(client: CloudflareClient,
                                query: string = default(string),
                                tag: seq[string] = @[],
                                cve: string = default(string),
                                mainAction: seq[string] = default(seq[string]),
                                limit: int64 = 20,
                                offset: int64 = default(int64)): Future[GetRadarZeroWireBriefingsResponse] {.async.} =
  ## Retrieves Cloudforce One's published Zero Wire vulnerability briefings, latest
  ## update first: what each threat is, why it matters and what to do. `totalCount`
  ## is how many briefings match the query and filters.

  var q = initOrderedTable[string, string]()
  q["query"] = $query
  for v in tag: q["tag"] = $v
  q["cve"] = $cve
  q["mainAction"] = $mainAction
  q["limit"] = $limit
  q["offset"] = $offset
  let res = await client.httpGET("/radar/zero_wire/briefings", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarZeroWireBriefingsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarZeroWireBriefingsSlug*(client: CloudflareClient, slug: string): Future[GetRadarZeroWireBriefingsSlugResponse] {.async.} =
  ## Retrieves a published Zero Wire briefing: its risk, recommended steps,
  ## Cloudflare product coverage, dated updates and sources.

  let res = await client.httpGET(fmt"/radar/zero_wire/briefings/{slug}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarZeroWireBriefingsSlugResponse)
  else:
    raise newException(CloudflareClientError, body)
