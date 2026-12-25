# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdPayPerUsePublisherSuggestedPricing*(client: CloudflareClient,
                                                             accountId: string): Future[types.PayPerCrawlPPUPublisherSuggestedPricingResponse] {.async.} =
  ## Returns ordered non-binding prices keyed by content type and unit. Each
  ## dimension may be a known label slug or free text.

  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/publisher/suggested-pricing")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUPublisherSuggestedPricingResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdPayPerUsePublisherSuggestedPricing*(client: CloudflareClient,
                                                             accountId: string,
                                                             body: types.PayPerCrawlPPUPublisherSuggestedPricing): Future[types.PayPerCrawlPPUPublisherSuggestedPricingResponse] {.async.} =
  ## Replaces the publisher's complete ordered suggested-price list. Each row names a
  ## content type and unit, either of which may be a known label slug or free text,
  ## and may explain custom values with a description. An empty prices list clears
  ## all suggestions.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/pay-per-use/publisher/suggested-pricing", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUPublisherSuggestedPricingResponse)
  else:
    raise newException(CloudflareClientError, body)
