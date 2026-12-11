# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdPayPerUsePublisherBalance*(client: CloudflareClient,
                                                    accountId: string,
                                                    billable: bool = true,
                                                    perPage: int64 = 12,
                                                    cursor: string = default(string)): Future[types.PayPerCrawlPPUPublisherBalanceResponse] {.async.} =
  ## Returns accumulated earnings from closed UTC months, incoming earnings from the
  ## current month, newest-first complete UTC-month statements, and the payouts
  ## linked to the current statement page. billable defaults to true; false selects
  ## the non-billable test flow. Incoming earnings trail usage statistics because
  ## daily billing processes aggregates only after a 24-hour safety window. At the
  ## start of a month the previous month's earnings are already accumulated,
  ## including before the next payout run. Statements appear only after the billing
  ## checkpoint passes the end of their month.

  var q = initOrderedTable[string, string]()
  q["billable"] = $billable
  q["per_page"] = $perPage
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/publisher/balance", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUPublisherBalanceResponse)
  else:
    raise newException(CloudflareClientError, body)
