# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdPayPerUseBuyerUsageStats*(client: CloudflareClient,
                                                   accountId: string,
                                                   since: string, until: string,
                                                   publisherId: string = default(string),
                                                   page: int64 = 1,
                                                   perPage: int64 = 100): Future[types.PayPerCrawlPPUOperatorUsageStatsResponse] {.async.} =
  ## Returns the usage the requesting buyer reported against its deals with
  ## publishers, and its full gross value, over an explicit UTC range of at most 90
  ## days, grouped by publisher and price agreement. Usage of domains returned by the
  ## enabled domains endpoint is not included. Ranges up to and including 7 days use
  ## hourly data points; longer ranges use daily data points. Because source data is
  ## aggregated hourly, both requested bounds are rounded down to the selected UTC
  ## interval and the resolved bounds are returned in the response. The resolved
  ## range must contain at least one complete interval. Empty periods are omitted.
  ## usage_count counts reported events and unit_count the units they report, which
  ## is what they are charged for. Publishers and their data points are paginated,
  ## while totals cover every publisher in the range. The account needs the
  ## pay-per-use operator entitlement; a buyer without usage gets empty lists.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["publisher_id"] = $publisherId
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/buyer/usage-stats", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUOperatorUsageStatsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPayPerUsePublisherUsageStats*(client: CloudflareClient,
                                                       accountId: string,
                                                       since: string,
                                                       until: string,
                                                       buyerId: string = default(string),
                                                       page: int64 = 1,
                                                       perPage: int64 = 100): Future[types.PayPerCrawlPPUPublisherUsageStatsResponse] {.async.} =
  ## Returns publisher usage reported by buyers under deals over an explicit UTC
  ## range of at most 90 days, grouped by buyer and price agreement, plus the
  ## publisher's account-wide billable accumulated and incoming earnings. Ranges up
  ## to and including 7 days use hourly data points; longer ranges use daily data
  ## points. Buyers and their data points are paginated, while totals cover every
  ## buyer in the range. The balance buckets are not affected by the range or buyer
  ## filter.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["buyer_id"] = $buyerId
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/publisher/usage-stats", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUPublisherUsageStatsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPayPerUseUsageStats*(client: CloudflareClient,
                                              accountId: string, since: string,
                                              until: string, page: int64 = 1,
                                              perPage: int64 = 100): Future[types.PayPerCrawlPPUUsageStatsResponse] {.async.} =
  ## Returns reported usage and the full gross value across all Pay Per Use zones and
  ## publisher usage for a publisher account over an explicit UTC range of at most 90
  ## days, summed by buyer. Ranges up to and including 7 days use hourly data points;
  ## longer ranges use daily data points. Both bounds are rounded down to the
  ## selected UTC interval. Empty periods are omitted. Buyers and their data points
  ## are paginated, while totals cover every buyer in the range.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/usage-stats", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUUsageStatsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getZonesZoneIdPayPerUseUsageStats*(client: CloudflareClient, zoneId: string,
                                        since: string, until: string,
                                        page: int64 = 1, perPage: int64 = 100): Future[types.PayPerCrawlPPUUsageStatsResponse] {.async.} =
  ## Returns reported usage and the full gross value for one Pay Per Use zone over an
  ## explicit UTC range of at most 90 days. Usage from every snapshotted price is
  ## summed by buyer. Ranges up to and including 7 days use hourly data points;
  ## longer ranges use daily data points. Because source data is aggregated hourly,
  ## both requested bounds are rounded down to the selected UTC interval and the
  ## resolved bounds are returned in the response. The resolved range must contain at
  ## least one complete interval. Empty periods are omitted. Buyers and their data
  ## points are paginated, while totals cover every buyer in the range. Values are
  ## raw usage counts and USD microcents; total_price_usd_microcents is the full
  ## value before the publisher revenue share.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/zones/{zoneId}/pay-per-use/usage-stats", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUUsageStatsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountOrZoneAccountOrZoneIdPayPerUseUsageStats*(client: CloudflareClient,
                                                         accountOrZone: AccountOrZone,
                                                         accountOrZoneId: string,
                                                         since: string,
                                                         until: string,
                                                         page: int64 = 1,
                                                         perPage: int64 = 100): Future[types.PayPerCrawlPPUUsageStatsResponse] {.async.} =
  ## Returns reported usage and the full gross value across all Pay Per Use zones and
  ## publisher usage for a publisher account or zone over an explicit UTC range of at
  ## most 90 days, summed by buyer. Ranges up to and including 7 days use hourly data
  ## points; longer ranges use daily data points. Both bounds are rounded down to the
  ## selected UTC interval. Empty periods are omitted. Buyers and their data points
  ## are paginated, while totals cover every buyer in the range.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/{accountOrZone}/{accountOrZoneId}/pay-per-use/usage-stats", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUUsageStatsResponse)
  else:
    raise newException(CloudflareClientError, body)
