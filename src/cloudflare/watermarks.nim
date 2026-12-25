# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient

type
  GetAccountsAccountIdBrowserIsolationWatermarksResponse* = object
    result: seq[JsonNode]
    success: bool
  PostAccountsAccountIdBrowserIsolationWatermarksResponse* = object
    result: JsonNode
    success: bool
  GetAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse* = object
    result: JsonNode
    success: bool
  PutAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse* = object
    result: JsonNode
    success: bool
  DeleteAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse* = object
    result: JsonNode
    success: bool
  GetAccountsAccountIdBrowserWatermarksResponse* = object
    result: seq[JsonNode]
    success: bool
  PostAccountsAccountIdBrowserWatermarksResponse* = object
    result: JsonNode
    success: bool
  GetAccountsAccountIdBrowserWatermarksWatermarkIdResponse* = object
    result: JsonNode
    success: bool
  PutAccountsAccountIdBrowserWatermarksWatermarkIdResponse* = object
    result: JsonNode
    success: bool
  DeleteAccountsAccountIdBrowserWatermarksWatermarkIdResponse* = object
    result: JsonNode
    success: bool
  WatermarkIncludeLogoOption* = enum
    includeLogoTrue = "true"
    includeLogoFalse = "false"


proc getAccountsAccountIdBrowserIsolationWatermarks*(client: CloudflareClient,
                                                     accountId: string,
                                                     includeLogo: WatermarkIncludeLogoOption = includeLogoFalse): Future[GetAccountsAccountIdBrowserIsolationWatermarksResponse] {.async.} =
  ## Returns a list of all watermarks for the specified account. Optionally include
  ## base64-encoded logos.

  var q = initOrderedTable[string, string]()
  q["include_logo"] = $includeLogo
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-isolation/watermarks", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserIsolationWatermarksResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserIsolationWatermarks*(client: CloudflareClient,
                                                      accountId: string): Future[PostAccountsAccountIdBrowserIsolationWatermarksResponse] {.async.} =
  ## Creates a new watermark with text and/or a logo image. Logo must be PNG format,
  ## 200KB max, 100-700px dimensions.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-isolation/watermarks")
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, PostAccountsAccountIdBrowserIsolationWatermarksResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserIsolationWatermarksWatermarkId*(client: CloudflareClient,
                                                                accountId: string,
                                                                watermarkId: string,
                                                                includeLogo: WatermarkIncludeLogoOption = includeLogoFalse): Future[GetAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse] {.async.} =
  ## Returns details for a specific watermark including the base64-encoded logo.

  var q = initOrderedTable[string, string]()
  q["include_logo"] = $includeLogo
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-isolation/watermarks/{watermarkId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdBrowserIsolationWatermarksWatermarkId*(client: CloudflareClient,
                                                                accountId: string,
                                                                watermarkId: string): Future[PutAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse] {.async.} =
  ## Replaces a watermark with the provided state. All metadata fields are required.
  ## Logo field absent means keep the existing logo; logo field present but
  ## empty/null means remove the logo; logo field present with a file means replace
  ## the logo. The watermark must have at least a logo or text.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/browser-isolation/watermarks/{watermarkId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserIsolationWatermarksWatermarkId*(client: CloudflareClient,
                                                                   accountId: string,
                                                                   watermarkId: string): Future[DeleteAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse] {.async.} =
  ## Permanently delete a watermark. Fails with 409 if any Gateway isolate rule still
  ## references it.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-isolation/watermarks/{watermarkId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserIsolationWatermarksWatermarkIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserWatermarks*(client: CloudflareClient,
                                            accountId: string,
                                            includeLogo: WatermarkIncludeLogoOption = includeLogoFalse): Future[GetAccountsAccountIdBrowserWatermarksResponse] {.async.} =
  ## Returns a list of all watermarks for the specified account. Optionally include
  ## base64-encoded logos.

  var q = initOrderedTable[string, string]()
  q["include_logo"] = $includeLogo
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser/watermarks", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserWatermarksResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserWatermarks*(client: CloudflareClient,
                                             accountId: string): Future[PostAccountsAccountIdBrowserWatermarksResponse] {.async.} =
  ## Creates a new watermark with text and/or a logo image. Logo must be PNG format,
  ## 200KB max, 100-700px dimensions.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser/watermarks")
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, PostAccountsAccountIdBrowserWatermarksResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserWatermarksWatermarkId*(client: CloudflareClient,
                                                       accountId: string,
                                                       watermarkId: string,
                                                       includeLogo: WatermarkIncludeLogoOption = includeLogoFalse): Future[GetAccountsAccountIdBrowserWatermarksWatermarkIdResponse] {.async.} =
  ## Returns details for a specific watermark including the base64-encoded logo.

  var q = initOrderedTable[string, string]()
  q["include_logo"] = $includeLogo
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser/watermarks/{watermarkId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserWatermarksWatermarkIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdBrowserWatermarksWatermarkId*(client: CloudflareClient,
                                                       accountId: string,
                                                       watermarkId: string): Future[PutAccountsAccountIdBrowserWatermarksWatermarkIdResponse] {.async.} =
  ## Replaces a watermark with the provided state. All metadata fields are required.
  ## Logo field absent means keep the existing logo; logo field present but
  ## empty/null means remove the logo; logo field present with a file means replace
  ## the logo. The watermark must have at least a logo or text.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/browser/watermarks/{watermarkId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdBrowserWatermarksWatermarkIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserWatermarksWatermarkId*(client: CloudflareClient,
                                                          accountId: string,
                                                          watermarkId: string): Future[DeleteAccountsAccountIdBrowserWatermarksWatermarkIdResponse] {.async.} =
  ## Permanently delete a watermark. Fails with 409 if any Gateway isolate rule still
  ## references it.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser/watermarks/{watermarkId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserWatermarksWatermarkIdResponse)
  else:
    raise newException(CloudflareClientError, body)
