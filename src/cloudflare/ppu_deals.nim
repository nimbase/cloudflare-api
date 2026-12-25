# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdPayPerUseDeals*(client: CloudflareClient,
                                         accountId: string, page: int64 = 1,
                                         perPage: int64 = 100): Future[types.PayPerCrawlPPUDealsResponse] {.async.} =
  ## Lists the pay-per-use deals the requesting account is the buyer or the publisher
  ## of, in every status, newest first. Both parties see the same deal, except that
  ## cf_percentage_cut is shown only to the publisher, and proposer says which of
  ## them proposed it. Each deal lists its price agreements; usage reports name a
  ## price agreement by its agreement_id. A price agreement has a status of its own,
  ## and usage is charged against it only while it and its deal are both accepted:
  ## its effective_at and expires_at report that window, and are null while it
  ## charges nothing. The account needs the pay-per-use operator or publisher
  ## entitlement.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/deals", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUDealsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdPayPerUseDeals*(client: CloudflareClient,
                                          accountId: string,
                                          body: types.PayPerCrawlPPUDealRequest): Future[types.PayPerCrawlPPUDealResponse] {.async.} =
  ## Proposes the requesting buyer's deal with a publisher: up to 20 price agreements
  ## and the labels that describe it. Each price agreement says what it prices with
  ## labels, such as its content type and its unit, with a suggested_unit of the
  ## buyer's own and the description that says what it is, or with both. A buyer that
  ## doesn't know what to offer may propose no price agreements, or leave a price
  ## empty, and Cloudflare works the prices out with it: the deal stays awaiting_cf
  ## until it has price agreements that each have a price and a label, because
  ## Cloudflare cannot approve it before then. Labels must be known to Cloudflare,
  ## and the terms labels are refused, because they record an acceptance that only
  ## Cloudflare sets. A buyer has one open deal per publisher, even one with no
  ## prices; a second returns 409. The account needs a pay-per-use operator
  ## configuration, but neither side needs to be enabled or Cloudflare verified.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/pay-per-use/deals", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.PayPerCrawlPPUDealResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPayPerUseDealsDealId*(client: CloudflareClient,
                                               accountId: string, dealId: string): Future[types.PayPerCrawlPPUDealResponse] {.async.} =
  ## Returns a pay-per-use deal the requesting account is the buyer or the publisher
  ## of, with its price agreements. Any other deal is not found. cf_percentage_cut is
  ## shown only to the publisher.

  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/deals/{dealId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUDealResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdPayPerUseDealsDealId*(client: CloudflareClient,
                                                accountId: string,
                                                dealId: string,
                                                body: types.PayPerCrawlPPUDealActionRequest): Future[types.PayPerCrawlPPUDealResponse] {.async.} =
  ## Accepts a deal that awaits the requesting publisher. The account must hold the
  ## publisher entitlement and be the account attached to the deal's publisher.
  ## Acceptance atomically accepts the deal and every price agreement at the same
  ## effective date.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/pay-per-use/deals/{dealId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUDealResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPayPerUsePublishers*(client: CloudflareClient,
                                              accountId: string,
                                              cursor: string = default(string),
                                              perPage: int64 = 100): Future[types.PayPerCrawlPPUPublisherCatalogResponse] {.async.} =
  ## Returns every pay-per-use publisher a buyer can propose a deal to, with the
  ## description, covered domains, suggested prices and labels the publisher shows
  ## every buyer. Suggested prices are guidance only and do not constrain deal
  ## prices. Items are ordered with ranked publishers first, then unranked publishers
  ## alphabetically by publisher_name, ignoring case and accents, then by
  ## publisher_id; a publisher renamed or re-ranked while you paginate can be skipped
  ## or listed twice. The requesting account must have the pay-per-use operator
  ## entitlement.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/publishers", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUPublisherCatalogResponse)
  else:
    raise newException(CloudflareClientError, body)
