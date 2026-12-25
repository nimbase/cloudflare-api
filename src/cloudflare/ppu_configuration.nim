# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdPayPerUseBuyerConfiguration*(client: CloudflareClient,
                                                      accountId: string): Future[types.PayPerCrawlPPUOperatorConfigurationResultResponse] {.async.} =
  ## Gets the pay-per-use operator configuration for an account, including the
  ## buyer's stable ID, the one deals and the publisher's usage stats name, whether
  ## Cloudflare has verified it, and its read-only billing method: manual until the
  ## account's Stripe onboarding is OK, then stripe.

  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/buyer/configuration")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUOperatorConfigurationResultResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdPayPerUseBuyerConfiguration*(client: CloudflareClient,
                                                      accountId: string,
                                                      body: types.PayPerCrawlPPUOperatorConfiguration): Future[types.PayPerCrawlPPUOperatorConfigurationResponse] {.async.} =
  ## Creates or updates the pay-per-use buyer display name for an account while
  ## Cloudflare has not verified it. Only Cloudflare enables or verifies a buyer, and
  ## those read-only states are preserved on an existing buyer.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/pay-per-use/buyer/configuration", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUOperatorConfigurationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdPayPerUseBuyerConfiguration*(client: CloudflareClient,
                                                        accountId: string,
                                                        body: types.PayPerCrawlPPUOperatorConfigurationUpdate): Future[types.PayPerCrawlPPUOperatorConfigurationResponse] {.async.} =
  ## Updates the display name of an existing pay-per-use buyer configuration while
  ## Cloudflare has not verified it. Only Cloudflare enables or verifies a buyer.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/pay-per-use/buyer/configuration", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUOperatorConfigurationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPayPerUsePublisherConfiguration*(client: CloudflareClient,
                                                          accountId: string): Future[types.PayPerCrawlPPUPublisherConfigurationResponse] {.async.} =
  ## Returns the publisher's own configuration, including its stable publisher ID
  ## (the one deals and usage reports name), its display name and enabled state, its
  ## ordered suggested prices, and the domains, description and labels Cloudflare
  ## manages for its buyer-catalog listing. The account needs the pay-per-use
  ## publisher entitlement.

  let res = await client.httpGET(fmt"/accounts/{accountId}/pay-per-use/publisher/configuration")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PayPerCrawlPPUPublisherConfigurationResponse)
  else:
    raise newException(CloudflareClientError, body)
