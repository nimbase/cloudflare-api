# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient

type
  GetRadarCvesResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesCapecsCapecIdResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesCwesCweIdResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesSummaryDimensionResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesTimeseriesResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesTimeseriesGroupsDimensionResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesCveIdResponse* = object
    result: JsonNode
    success: bool
  GetRadarCvesCveIdEpssResponse* = object
    result: JsonNode
    success: bool
  RadarCveSortByOption* = enum
    sortByPUBLISHED = "PUBLISHED"
    sortBySCORE = "SCORE"

  RadarCveSortOrderOption* = enum
    sortOrderASC = "ASC"
    sortOrderDESC = "DESC"

  RadarCveFormatOption* = enum
    formatJSON = "JSON"
    formatCSV = "CSV"

  RadarCveNormalizationOption* = enum
    normalizationRAWVALUES = "RAW_VALUES"
    normalizationPERCENTAGE = "PERCENTAGE"

  RadarCveAggIntervalOption* = enum
    aggInterval1h = "1h"
    aggInterval1d = "1d"
    aggInterval1w = "1w"
    aggInterval1M = "1M"
    aggInterval1y = "1y"


proc getRadarCves*(client: CloudflareClient, query: string = default(string),
                   severity: seq[string] = default(seq[string]),
                   state: seq[string] = default(seq[string]),
                   kev: bool = default(bool), assigner: seq[string] = @[],
                   cvssSource: seq[string] = @[],
                   scoreMin: float64 = default(float64),
                   scoreMax: float64 = default(float64),
                   dateRange: string = default(string),
                   dateStart: string = default(string),
                   dateEnd: string = default(string),
                   sortBy: RadarCveSortByOption = sortByPUBLISHED,
                   sortOrder: RadarCveSortOrderOption = sortOrderASC,
                   limit: int64 = 20, offset: int64 = default(int64),
                   format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesResponse] {.async.} =
  ## Retrieves CVEs, newest first by default, from the CVE List and NVD, with CISA
  ## KEV entries. Filters work as in the CVE stats, plus a lead CVSS score range and
  ## a published date range. `totalCount` is how many CVEs match.

  var q = initOrderedTable[string, string]()
  q["query"] = $query
  q["severity"] = $severity
  q["state"] = $state
  q["kev"] = $kev
  for v in assigner: q["assigner"] = $v
  for v in cvssSource: q["cvssSource"] = $v
  q["scoreMin"] = $scoreMin
  q["scoreMax"] = $scoreMax
  q["dateRange"] = $dateRange
  q["dateStart"] = $dateStart
  q["dateEnd"] = $dateEnd
  q["sortBy"] = $sortBy
  q["sortOrder"] = $sortOrder
  q["limit"] = $limit
  q["offset"] = $offset
  q["format"] = $format
  let res = await client.httpGET("/radar/cves", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesCapecsCapecId*(client: CloudflareClient, capecId: string,
                                format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesCapecsCapecIdResponse] {.async.} =
  ## Retrieves everything MITRE's CAPEC catalog says about an attack pattern, synced
  ## weekly. Fields MITRE gives nothing for are left out.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  let res = await client.httpGET(fmt"/radar/cves/capecs/{capecId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesCapecsCapecIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesCwesCweId*(client: CloudflareClient, cweId: string,
                            format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesCwesCweIdResponse] {.async.} =
  ## Retrieves everything MITRE's CWE catalog keeps about a weakness, category,
  ## grouping or view, synced weekly: what CVE details show, plus background details,
  ## technical nuance, notes, references and every observed example. Fields MITRE
  ## gives nothing for are left out.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  let res = await client.httpGET(fmt"/radar/cves/cwes/{cweId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesCwesCweIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesSummaryDimension*(client: CloudflareClient,
                                   dimension: Dimension, name: seq[string] = @[],
                                   dateRange: seq[string] = @[],
                                   dateStart: seq[string] = @[],
                                   dateEnd: seq[string] = @[],
                                   severity: seq[string] = default(seq[string]),
                                   state: seq[string] = default(seq[string]),
                                   kev: bool = default(bool),
                                   assigner: seq[string] = @[],
                                   cvssSource: seq[string] = @[],
                                   limitPerGroup: int64 = default(int64),
                                   normalization: RadarCveNormalizationOption = normalizationRAWVALUES,
                                   format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesSummaryDimensionResponse] {.async.} =
  ## Retrieves the distribution of CVEs published in the date range by the specified
  ## dimension. Single-valued dimensions group the rest under `other`. `meta.totals`
  ## has the CVEs each series counts, what percentages divide by. A CVE counts once
  ## in each of its `cwe`, `vendor` and `cvss_version` values, so with
  ## `normalization=PERCENTAGE` their percentages can add up to more than 100%, and
  ## `meta.normalization` is `OVERLAPPED_PERCENTAGE`. They only accept the `severity`
  ## and `kev` filters.

  var q = initOrderedTable[string, string]()
  for v in name: q["name"] = $v
  for v in dateRange: q["dateRange"] = $v
  for v in dateStart: q["dateStart"] = $v
  for v in dateEnd: q["dateEnd"] = $v
  q["severity"] = $severity
  q["state"] = $state
  q["kev"] = $kev
  for v in assigner: q["assigner"] = $v
  for v in cvssSource: q["cvssSource"] = $v
  q["limitPerGroup"] = $limitPerGroup
  q["normalization"] = $normalization
  q["format"] = $format
  let res = await client.httpGET(fmt"/radar/cves/summary/{dimension}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesSummaryDimensionResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesTimeseries*(client: CloudflareClient,
                             aggInterval: RadarCveAggIntervalOption = aggInterval1h,
                             name: seq[string] = @[],
                             dateRange: seq[string] = @[],
                             dateStart: seq[string] = @[],
                             dateEnd: seq[string] = @[],
                             severity: seq[string] = default(seq[string]),
                             state: seq[string] = default(seq[string]),
                             kev: bool = default(bool),
                             assigner: seq[string] = @[],
                             cvssSource: seq[string] = @[],
                             format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesTimeseriesResponse] {.async.} =
  ## Retrieves the number of CVEs published over time, by publication date (UTC).
  ## Counts published CVEs unless filtered by state. `1h` intervals cover up to the
  ## last 7 days.

  var q = initOrderedTable[string, string]()
  q["aggInterval"] = $aggInterval
  for v in name: q["name"] = $v
  for v in dateRange: q["dateRange"] = $v
  for v in dateStart: q["dateStart"] = $v
  for v in dateEnd: q["dateEnd"] = $v
  q["severity"] = $severity
  q["state"] = $state
  q["kev"] = $kev
  for v in assigner: q["assigner"] = $v
  for v in cvssSource: q["cvssSource"] = $v
  q["format"] = $format
  let res = await client.httpGET("/radar/cves/timeseries", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesTimeseriesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesTimeseriesGroupsDimension*(client: CloudflareClient,
                                            dimension: Dimension,
                                            aggInterval: RadarCveAggIntervalOption = aggInterval1h,
                                            name: seq[string] = @[],
                                            dateRange: seq[string] = @[],
                                            dateStart: seq[string] = @[],
                                            dateEnd: seq[string] = @[],
                                            severity: seq[string] = default(seq[string]),
                                            state: seq[string] = default(seq[string]),
                                            kev: bool = default(bool),
                                            assigner: seq[string] = @[],
                                            cvssSource: seq[string] = @[],
                                            limitPerGroup: int64 = default(int64),
                                            normalization: RadarCveNormalizationOption = normalizationRAWVALUES,
                                            format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesTimeseriesGroupsDimensionResponse] {.async.} =
  ## Retrieves the distribution of CVEs published over time by the specified
  ## dimension, for the dimension’s top items in the date range. Single-valued
  ## dimensions group the rest under `other`; percentages divide by the CVEs
  ## published in each interval. A CVE counts once in each of its `cwe`, `vendor` and
  ## `cvss_version` values, so with `normalization=PERCENTAGE` their percentages can
  ## add up to more than 100%, and `meta.normalization` is `OVERLAPPED_PERCENTAGE`.
  ## They only accept the `severity` and `kev` filters.

  var q = initOrderedTable[string, string]()
  q["aggInterval"] = $aggInterval
  for v in name: q["name"] = $v
  for v in dateRange: q["dateRange"] = $v
  for v in dateStart: q["dateStart"] = $v
  for v in dateEnd: q["dateEnd"] = $v
  q["severity"] = $severity
  q["state"] = $state
  q["kev"] = $kev
  for v in assigner: q["assigner"] = $v
  for v in cvssSource: q["cvssSource"] = $v
  q["limitPerGroup"] = $limitPerGroup
  q["normalization"] = $normalization
  q["format"] = $format
  let res = await client.httpGET(fmt"/radar/cves/timeseries_groups/{dimension}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesTimeseriesGroupsDimensionResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesCveId*(client: CloudflareClient, cveId: string,
                        format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesCveIdResponse] {.async.} =
  ## Retrieves a CVE from the CVE List and NVD, with its CVSS scores, CWE weaknesses
  ## and their CAPEC attack patterns, affected products, references, CISA's KEV entry
  ## and SSVC decision, and FIRST's EPSS score. A CVE that isn't published here yet
  ## is a 404, whose `errors[0].state` is the CVE Program's state for the ID when
  ## known: `RESERVED` until its CNA publishes it, `PUBLISHED` until it is ingested,
  ## or `REJECTED`.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  let res = await client.httpGET(fmt"/radar/cves/{cveId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesCveIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getRadarCvesCveIdEpss*(client: CloudflareClient, cveId: string,
                            dateRange: string = default(string),
                            dateStart: string = default(string),
                            dateEnd: string = default(string),
                            format: RadarCveFormatOption = formatJSON): Future[GetRadarCvesCveIdEpssResponse] {.async.} =
  ## Retrieves FIRST's EPSS score and percentile for a CVE over time, since FIRST's
  ## history starts (2021-04-14), updated daily. Rather than a point per day,
  ## `scores` has the points where the score or percentile changed: each holds until
  ## the next one. `events` marks days FIRST changed every score at once, with a new
  ## model or a broad shift.

  var q = initOrderedTable[string, string]()
  q["dateRange"] = $dateRange
  q["dateStart"] = $dateStart
  q["dateEnd"] = $dateEnd
  q["format"] = $format
  let res = await client.httpGET(fmt"/radar/cves/{cveId}/epss", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetRadarCvesCveIdEpssResponse)
  else:
    raise newException(CloudflareClientError, body)
