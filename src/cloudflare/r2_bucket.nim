# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient
import ./private/types

type
  PutAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueIdRequest = object
    rules: seq[types.R2Rule]
  DeleteAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueIdRequest = object
    rule_ids: Option[seq[string]]
  PostAccountsAccountIdR2BucketsRequest = object
    location_hint: Option[types.R2BucketLocation]
    name: types.R2BucketName
    storage_class: Option[types.R2StorageClass]
  PutAccountsAccountIdR2BucketsBucketNameCorsRequest = object
    rules: Option[seq[types.R2CorsRule]]
  PutAccountsAccountIdR2BucketsBucketNameLifecycleRequest = object
    rules: Option[seq[types.R2LifecycleRule]]
  PutAccountsAccountIdR2BucketsBucketNameLocalUploadsRequest = object
    enabled: bool
  PutAccountsAccountIdR2BucketsBucketNameLockRequest = object
    rules: Option[seq[types.R2BucketLockRule]]
  R2BucketOrderOption* = enum
    orderName = "name"

  R2BucketDirectionOption* = enum
    directionAsc = "asc"
    directionDesc = "desc"

  R2BucketJobTypeOption* = enum
    jobTypePrefixDelete = "prefixDelete"
    jobTypeStorageClassMigration = "storageClassMigration"


proc getAccountsAccountIdEventNotificationsR2BucketNameConfiguration*(client: CloudflareClient,
                                                                      bucketName: types.R2BucketName,
                                                                      accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Lists event notification rules for an R2 bucket, grouped by the Cloudflare Queue
  ## that receives matching object events.

  let res = await client.httpGET(fmt"/accounts/{accountId}/event_notifications/r2/{bucketName}/configuration")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueId*(client: CloudflareClient,
                                                                                   queueId: types.R2QueueIdentifier,
                                                                                   bucketName: types.R2BucketName,
                                                                                   accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Gets the event notification rules for the specified R2 bucket and Cloudflare
  ## Queue. The response includes the queue's configuration and its array of rules.

  let res = await client.httpGET(fmt"/accounts/{accountId}/event_notifications/r2/{bucketName}/configuration/queues/{queueId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueId*(client: CloudflareClient,
                                                                                   queueId: types.R2QueueIdentifier,
                                                                                   bucketName: types.R2BucketName,
                                                                                   accountId: types.R2AccountIdentifier,
                                                                                   body: PutAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueIdRequest): Future[JsonNode] {.async.} =
  ## Creates rules that send notifications for matching R2 object events to the
  ## specified Cloudflare Queue. Rules can filter objects by key prefix and suffix.
  ## New rules are added to any existing rules for the queue; a rule that overlaps an
  ## existing rule is rejected.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/event_notifications/r2/{bucketName}/configuration/queues/{queueId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueId*(client: CloudflareClient,
                                                                                      queueId: types.R2QueueIdentifier,
                                                                                      bucketName: types.R2BucketName,
                                                                                      accountId: types.R2AccountIdentifier,
                                                                                      body: DeleteAccountsAccountIdEventNotificationsR2BucketNameConfigurationQueuesQueueIdRequest): Future[JsonNode] {.async.} =
  ## Deletes the specified event notification rules for an R2 bucket and Cloudflare
  ## Queue. Provide ruleIds in the request body to select rules. If no body is
  ## provided, all rules for that bucket and queue are deleted.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/event_notifications/r2/{bucketName}/configuration/queues/{queueId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2Buckets*(client: CloudflareClient,
                                    accountId: types.R2AccountIdentifier,
                                    nameContains: string = default(string),
                                    startAfter: string = default(string),
                                    perPage: float64 = default(float64),
                                    order: R2BucketOrderOption = orderName,
                                    direction: R2BucketDirectionOption = directionAsc,
                                    cursor: string = default(string)): Future[JsonNode] {.async.} =
  ## Lists a page of R2 buckets in the account and selected jurisdiction. Use the
  ## returned cursor to retrieve the next page.

  var q = initOrderedTable[string, string]()
  q["name_contains"] = $nameContains
  q["start_after"] = $startAfter
  q["per_page"] = $perPage
  q["order"] = $order
  q["direction"] = $direction
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdR2Buckets*(client: CloudflareClient,
                                     accountId: types.R2AccountIdentifier,
                                     body: PostAccountsAccountIdR2BucketsRequest): Future[JsonNode] {.async.} =
  ## Creates an R2 bucket in the account and selected jurisdiction, with an optional
  ## location hint and default storage class.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/r2/buckets", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketName*(client: CloudflareClient,
                                              accountId: types.R2AccountIdentifier,
                                              bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Gets properties of an existing R2 bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketName*(client: CloudflareClient,
                                              accountId: types.R2AccountIdentifier,
                                              bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Creates a new R2 bucket using the name from the URL path. Similar to
  ## `r2-create-bucket` (POST), but the bucket name comes from the path and the
  ## optional storage class is supplied via the `cf-r2-storage-class` header. There
  ## is no request body. Unlike the POST variant, this endpoint does not accept a
  ## location hint — the bucket is placed in the R2 region for the caller's edge
  ## colo. Use the POST variant if you need to set a `locationHint`.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdR2BucketsBucketName*(client: CloudflareClient,
                                                 bucketName: types.R2BucketName,
                                                 accountId: types.R2AccountIdentifier): Future[types.R2V4Response] {.async.} =
  ## Deletes an empty R2 bucket and its configuration. The bucket must have no
  ## objects, no in-progress multipart uploads, and no event notification rules;
  ## otherwise the request fails.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/r2/buckets/{bucketName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.R2V4Response)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdR2BucketsBucketName*(client: CloudflareClient,
                                                accountId: types.R2AccountIdentifier,
                                                bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Changes the default storage class for newly uploaded objects in an existing R2
  ## bucket. Existing objects retain their storage class, and individual uploads can
  ## override the bucket default.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/r2/buckets/{bucketName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameCors*(client: CloudflareClient,
                                                  bucketName: types.R2BucketName,
                                                  accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Get the CORS policy for a bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/cors")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameCors*(client: CloudflareClient,
                                                  bucketName: types.R2BucketName,
                                                  accountId: types.R2AccountIdentifier,
                                                  body: PutAccountsAccountIdR2BucketsBucketNameCorsRequest): Future[JsonNode] {.async.} =
  ## Replaces the Cross-Origin Resource Sharing (CORS) rules for an R2 bucket. Rules
  ## specify which origins, methods, and headers are allowed for browser requests to
  ## objects in the bucket.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/cors", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdR2BucketsBucketNameCors*(client: CloudflareClient,
                                                     bucketName: types.R2BucketName,
                                                     accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Delete the CORS policy for a bucket.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/cors")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameCustomDomains*(client: CloudflareClient,
                                                           accountId: types.R2AccountIdentifier,
                                                           bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Gets a list of all custom domains registered with an existing R2 bucket. Unlike
  ## the replacement endpoint, the response does not say whether each domain is
  ## enabled.
  ##
  ## Deprecated: use [List Custom Domains of Bucket](https://developers.cloudflare.co
  ## m/api/resources/r2/subresources/buckets/subresources/domains/subresources/custom
  ## /methods/list/) (`GET
  ## /accounts/{account_id}/r2/buckets/{bucket_name}/domains/custom`) instead. This
  ## endpoint will be removed on June 30, 2027. Successful responses carry a
  ## `Deprecation` header, a `Sunset` header with the removal date, and a `Link`
  ## header with `rel="successor-version"` that points to the replacement.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/custom_domains")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdR2BucketsBucketNameCustomDomains*(client: CloudflareClient,
                                                            accountId: types.R2AccountIdentifier,
                                                            bucketName: types.R2BucketName,
                                                            body: types.R2AddCustomDomainLegacyRequest): Future[JsonNode] {.async.} =
  ## Registers a new custom domain for an existing R2 bucket. This endpoint does not
  ## enable the domain; enable it with [Configure Custom Domain Settings](https://dev
  ## elopers.cloudflare.com/api/resources/r2/subresources/buckets/subresources/domain
  ## s/subresources/custom/methods/update/).
  ##
  ## Deprecated: use [Attach Custom Domain To Bucket](https://developers.cloudflare.c
  ## om/api/resources/r2/subresources/buckets/subresources/domains/subresources/custo
  ## m/methods/create/) (`POST
  ## /accounts/{account_id}/r2/buckets/{bucket_name}/domains/custom`) instead. This
  ## endpoint will be removed on June 30, 2027. Successful responses carry a
  ## `Deprecation` header, a `Sunset` header with the removal date, and a `Link`
  ## header with `rel="successor-version"` that points to the replacement.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/custom_domains", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdR2BucketsBucketNameCustomDomainsDomain*(client: CloudflareClient,
                                                                    accountId: types.R2AccountIdentifier,
                                                                    bucketName: types.R2BucketName,
                                                                    domain: types.R2DomainName): Future[JsonNode] {.async.} =
  ## Disconnects a custom domain from an R2 bucket, removes its configuration and
  ## disables it. It succeeds when the account has no such domain, fails with 404
  ## when the bucket does not exist, and fails with 409 when the domain is attached
  ## to a different bucket.
  ##
  ## Deprecated: use [Remove Custom Domain From Bucket](https://developers.cloudflare
  ## .com/api/resources/r2/subresources/buckets/subresources/domains/subresources/cus
  ## tom/methods/delete/) (`DELETE
  ## /accounts/{account_id}/r2/buckets/{bucket_name}/domains/custom/{domain}`)
  ## instead. This endpoint will be removed on June 30, 2027. Successful responses
  ## carry a `Deprecation` header, a `Sunset` header with the removal date, and a
  ## `Link` header with `rel="successor-version"` that points to the replacement.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/custom_domains/{domain}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameDomainsCustom*(client: CloudflareClient,
                                                           accountId: types.R2AccountIdentifier,
                                                           bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Gets a list of all custom domains registered with an existing R2 bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/custom")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdR2BucketsBucketNameDomainsCustom*(client: CloudflareClient,
                                                            accountId: types.R2AccountIdentifier,
                                                            bucketName: types.R2BucketName,
                                                            body: types.R2AddCustomDomainRequest): Future[JsonNode] {.async.} =
  ## Register a new custom domain for an existing R2 bucket.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/custom", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameDomainsCustomDomain*(client: CloudflareClient,
                                                                 accountId: types.R2AccountIdentifier,
                                                                 bucketName: types.R2BucketName,
                                                                 domain: types.R2DomainName): Future[JsonNode] {.async.} =
  ## Get the configuration for a custom domain on an existing R2 bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/custom/{domain}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameDomainsCustomDomain*(client: CloudflareClient,
                                                                 accountId: types.R2AccountIdentifier,
                                                                 bucketName: types.R2BucketName,
                                                                 domain: types.R2DomainName,
                                                                 body: types.R2EditCustomDomainRequest): Future[JsonNode] {.async.} =
  ## Edit the configuration for a custom domain on an existing R2 bucket.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/custom/{domain}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdR2BucketsBucketNameDomainsCustomDomain*(client: CloudflareClient,
                                                                    bucketName: types.R2BucketName,
                                                                    accountId: types.R2AccountIdentifier,
                                                                    domain: types.R2DomainName): Future[JsonNode] {.async.} =
  ## Disconnects a custom domain from an R2 bucket and removes its configuration.
  ## Access through other enabled custom domains or the bucket's r2.dev domain is
  ## unaffected.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/custom/{domain}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameDomainsManaged*(client: CloudflareClient,
                                                            accountId: types.R2AccountIdentifier,
                                                            bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Gets the R2 bucket's managed r2.dev domain and whether public access is enabled.
  ## The r2.dev domain is rate-limited and intended for development use.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/managed")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameDomainsManaged*(client: CloudflareClient,
                                                            accountId: types.R2AccountIdentifier,
                                                            bucketName: types.R2BucketName,
                                                            body: types.R2EditManagedDomainRequest): Future[JsonNode] {.async.} =
  ## Enables or disables public access to the R2 bucket through its managed r2.dev
  ## domain. Custom domain access is unaffected. The r2.dev domain is rate-limited
  ## and intended for development use.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/domains/managed", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameJobs*(client: CloudflareClient,
                                                  accountId: types.R2AccountIdentifier,
                                                  bucketName: types.R2BucketName,
                                                  jobType: R2BucketJobTypeOption = jobTypePrefixDelete,
                                                  status: types.R2R2BucketJobStatus = default(types.R2R2BucketJobStatus),
                                                  maxKeys: int64 = default(int64),
                                                  continuationToken: string = default(string)): Future[JsonNode] {.async.} =
  ## Lists background jobs for an R2 bucket, including prefix-delete (and
  ## bucket-emptying)
  ## jobs and storage-class migration jobs. Jobs of every type are returned unless
  ## `jobType`
  ## is provided.

  var q = initOrderedTable[string, string]()
  q["jobType"] = $jobType
  q["status"] = $status
  q["maxKeys"] = $maxKeys
  q["continuationToken"] = $continuationToken
  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/jobs", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdR2BucketsBucketNameJobs*(client: CloudflareClient,
                                                   accountId: types.R2AccountIdentifier,
                                                   bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Creates a background job for an R2 bucket. The `jobType` field selects the job:
  ##
  ## - **`prefixDelete`**: deletes every object whose key begins with `prefix`. A
  ## non-empty
  ## prefix must end in `/`. An empty prefix (`""`) empties the entire bucket.
  ## - **`storageClassMigration`**: migrates every object in the bucket between
  ## storage
  ## classes. `sourceStorageClass` and `destinationStorageClass` must be provided
  ## together
  ## and must differ; omitting both migrates from `InfrequentAccess` to `Standard`.
  ##
  ## Poll the returned `id` with the Get Bucket Job endpoint. Small prefix-delete
  ## jobs can
  ## finish synchronously and return `COMPLETED`. Objects uploaded after a background
  ## job
  ## starts are not affected by that job.
  ##
  ## For prefix-delete jobs: abort active multipart uploads before submitting the
  ## request,
  ## since a synchronously completed job does not abort them, and avoid writing
  ## objects or
  ## starting multipart uploads while a bucket-emptying job is in progress. Each
  ## request
  ## creates a distinct job, and the number of active prefix-delete jobs is limited
  ## per
  ## bucket; wait for an existing job to finish before retrying a request rejected
  ## with
  ## HTTP 429. A bucket cannot be emptied while event notifications are configured
  ## (HTTP 409
  ## / error code 10083). To protect a bucket with R2 Data Catalog enabled, send the
  ## `cf-r2-data-catalog-check` header; a conflict is returned with HTTP 409 / error
  ## code
  ## 10081.
  ##
  ## Prefix-delete jobs require permission to delete objects; storage-class migration
  ## jobs
  ## require permission to write to the bucket.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/jobs", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameJobsJobId*(client: CloudflareClient,
                                                       accountId: types.R2AccountIdentifier,
                                                       bucketName: types.R2BucketName,
                                                       jobId: string): Future[JsonNode] {.async.} =
  ## Gets the current status of a background job of any type for an R2 bucket. Poll
  ## this
  ## endpoint with the job identifier returned by Create Bucket Job until the status
  ## is
  ## `COMPLETED`, `FAILED`, or `CANCELLED`.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/jobs/{jobId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameLifecycle*(client: CloudflareClient,
                                                       bucketName: types.R2BucketName,
                                                       accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Get object lifecycle rules for a bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/lifecycle")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameLifecycle*(client: CloudflareClient,
                                                       bucketName: types.R2BucketName,
                                                       accountId: types.R2AccountIdentifier,
                                                       body: PutAccountsAccountIdR2BucketsBucketNameLifecycleRequest): Future[JsonNode] {.async.} =
  ## Replaces the object lifecycle rules for an R2 bucket. Rules match object-key
  ## prefixes and can expire objects, abort incomplete multipart uploads, or
  ## transition objects to Infrequent Access storage.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/lifecycle", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameLocalUploads*(client: CloudflareClient,
                                                          bucketName: types.R2BucketName,
                                                          accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Gets the Local Uploads configuration for an R2 bucket. When enabled, object data
  ## is written near the client before being asynchronously copied to the bucket's
  ## primary region. Local Uploads is only supported in the default jurisdiction.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/local-uploads")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameLocalUploads*(client: CloudflareClient,
                                                          bucketName: types.R2BucketName,
                                                          accountId: types.R2AccountIdentifier,
                                                          body: PutAccountsAccountIdR2BucketsBucketNameLocalUploadsRequest): Future[JsonNode] {.async.} =
  ## Enables or disables Local Uploads for an R2 bucket in the default jurisdiction.
  ## When enabled, object data is written near the client before being asynchronously
  ## copied to the bucket's primary region. Disabling Local Uploads allows existing
  ## replication to finish.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/local-uploads", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameLock*(client: CloudflareClient,
                                                  bucketName: types.R2BucketName,
                                                  accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Get lock rules for a bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/lock")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameLock*(client: CloudflareClient,
                                                  bucketName: types.R2BucketName,
                                                  accountId: types.R2AccountIdentifier,
                                                  body: PutAccountsAccountIdR2BucketsBucketNameLockRequest): Future[JsonNode] {.async.} =
  ## Replaces the lock rules for an R2 bucket. Enabled rules prevent matching objects
  ## from being overwritten or deleted for a duration, until a date, or indefinitely.
  ## Rules apply to existing and newly uploaded objects.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/lock", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdR2BucketsBucketNameLock*(client: CloudflareClient,
                                                     bucketName: types.R2BucketName,
                                                     accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Delete all lock rules for a bucket.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/lock")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdR2BucketsBucketNameSippy*(client: CloudflareClient,
                                                   accountId: types.R2AccountIdentifier,
                                                   bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Gets configuration for Sippy for an existing R2 bucket.

  let res = await client.httpGET(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/sippy")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdR2BucketsBucketNameSippy*(client: CloudflareClient,
                                                   accountId: types.R2AccountIdentifier,
                                                   bucketName: types.R2BucketName): Future[JsonNode] {.async.} =
  ## Configures and enables Sippy on-demand migration for an R2 bucket. When a
  ## requested object is missing from R2, Sippy serves it from the configured source
  ## storage provider and copies it to R2.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/sippy", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdR2BucketsBucketNameSippy*(client: CloudflareClient,
                                                      bucketName: types.R2BucketName,
                                                      accountId: types.R2AccountIdentifier): Future[JsonNode] {.async.} =
  ## Disables Sippy on-demand migration for an R2 bucket. Requests no longer fetch
  ## missing objects from the source storage provider. Objects already copied to R2
  ## remain in the bucket.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/r2/buckets/{bucketName}/sippy")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdR2TempAccessCredentials*(client: CloudflareClient,
                                                   accountId: types.R2AccountIdentifier,
                                                   body: types.R2TempAccessCredsRequest): Future[JsonNode] {.async.} =
  ## Creates temporary access credentials on a bucket that can be optionally scoped
  ## to prefixes or objects. The credentials grant either a permission level or an
  ## explicit list of S3 actions. Set `cf-r2-jurisdiction` to the bucket's
  ## jurisdiction; without the header the default jurisdiction is used. Credentials
  ## created for a non-default jurisdiction only work on that jurisdiction's S3
  ## endpoint.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/r2/temp-access-credentials", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
