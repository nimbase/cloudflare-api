# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  GetAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsListResponse* = object
    properties: JsonNode
    `type`: string
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartRequest = object
    content_type: string
    file_name: string
    file_size: int64
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartAbortRequest = object
    key: string
    upload_id: string
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartAbortResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartCompleteRequest = object
    description: Option[string]
    key: string
    metadata: Option[JsonNode]
    parts: seq[JsonNode]
    upload_id: string
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartCompleteResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PutAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartPartsPartNumberResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsUploadResponse* = object
    properties: JsonNode
    `type`: string

proc getAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsList*(client: CloudflareClient,
                                                                                accountId: string,
                                                                                projectType: ProjectType,
                                                                                requestId: string): Future[GetAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsListResponse] {.async.} =
  ## List all file assets for a request. Customer can only list assets from their own
  ## account.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/list")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsListResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipart*(client: CloudflareClient,
                                                                                      accountId: string,
                                                                                      projectType: ProjectType,
                                                                                      requestId: string,
                                                                                      body: PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartRequest): Future[PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartResponse] {.async.} =
  ## Starts a multipart upload for a file too large for a single request. Returns the
  ## upload id, key and part plan: send `part_count` parts of `part_size` bytes (the
  ## last may be smaller) to the parts endpoint, then complete.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/multipart", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartAbort*(client: CloudflareClient,
                                                                                           accountId: string,
                                                                                           projectType: ProjectType,
                                                                                           requestId: string,
                                                                                           body: PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartAbortRequest): Future[PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartAbortResponse] {.async.} =
  ## Discards an unfinished multipart upload and any parts already sent.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/multipart/abort", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartAbortResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartComplete*(client: CloudflareClient,
                                                                                              accountId: string,
                                                                                              projectType: ProjectType,
                                                                                              requestId: string,
                                                                                              body: PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartCompleteRequest): Future[PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartCompleteResponse] {.async.} =
  ## Joins the uploaded parts and records the file as an asset on the request. Size,
  ## name and type are taken from what was stored. Safe to retry with the same body:
  ## a retry returns the same asset.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/multipart/complete", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartCompleteResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartPartsPartNumber*(client: CloudflareClient,
                                                                                                    accountId: string,
                                                                                                    projectType: ProjectType,
                                                                                                    requestId: string,
                                                                                                    partNumber: int64,
                                                                                                    key: string,
                                                                                                    uploadId: string): Future[PutAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartPartsPartNumberResponse] {.async.} =
  ## Send the raw bytes of one part as the request body with a Content-Length. Every
  ## part is exactly part_size bytes except the last, which holds the remainder
  ## (part_size is at most 41943040 bytes). The body is streamed to storage. Keep the
  ## returned etag for complete.

  var q = initOrderedTable[string, string]()
  q["key"] = $key
  q["upload_id"] = $uploadId
  let res = await client.httpPUT(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/multipart/parts/{partNumber}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsMultipartPartsPartNumberResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsUpload*(client: CloudflareClient,
                                                                                   accountId: string,
                                                                                   projectType: ProjectType,
                                                                                   requestId: string): Future[PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsUploadResponse] {.async.} =
  ## Upload a file asset to R2 storage and associate it with a request. Customer can
  ## only upload to their own account.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/upload")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsUploadResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2RequestsProjectTypeRequestIdAssetsAssetIdDownload*(client: CloudflareClient,
                                                                                           accountId: string,
                                                                                           projectType: ProjectType,
                                                                                           requestId: string,
                                                                                           assetId: string): Future[AsyncResponse] {.async.} =
  ## Download a file asset from R2 storage. Customer can only download from their own
  ## account.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/requests/{projectType}/{requestId}/assets/{assetId}/download")
  return res
