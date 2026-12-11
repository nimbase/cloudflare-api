# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types

type
  ApplicationEnvironmentOption* = enum
    environmentFedramp = "fedramp"
    environmentStandard = "standard"


proc getAccountsAccountIdContainersApplications*(client: CloudflareClient,
                                                 perPage: int64 = default(int64),
                                                 pageToken: string = default(string),
                                                 name: types.CcApplicationName = default(types.CcApplicationName),
                                                 image: types.CcImage = default(types.CcImage)): Future[JsonNode] {.async.} =
  ## Lists all the applications that are associated with your account.

  var q = initOrderedTable[string, string]()
  q["per_page"] = $perPage
  q["page_token"] = $pageToken
  q["name"] = $name
  q["image"] = $image
  let res = await client.httpGET("/accounts/{account_id}/containers/applications", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdContainersApplications*(client: CloudflareClient,
                                                  body: types.CcContainersCreateApplicationRequest): Future[JsonNode] {.async.} =
  ## Create a Containers application.
  ##
  ## Use `scheduling_policy: "default"` for a scheduler-backed application. The
  ## Containers scheduler maintains the requested instance count and manages
  ## deployment configuration, placement, scaling, versions, and rollouts.
  ##
  ## Use `scheduling_policy: "durable_object"` for a Durable Object-managed
  ## application. Each Durable Object creates and manages the lifecycle of its
  ## container instance. Supply `name`, `scheduling_policy`, and `durable_objects`,
  ## with optional `configuration` and optional top-level `observability` settings.
  ## Deployment configuration, scaling, constraints, versions, and rollouts do not
  ## apply.

  let res = await client.httpPOST("/accounts/{account_id}/containers/applications", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdContainersApplicationsApplicationId*(client: CloudflareClient,
                                                              applicationId: types.CcApplicationID): Future[JsonNode] {.async.} =
  ## Returns a single application by id.

  let res = await client.httpGET(fmt"/accounts/{account_id}/containers/applications/{applicationId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdContainersApplicationsApplicationId*(client: CloudflareClient,
                                                                 applicationId: types.CcApplicationID): Future[JsonNode] {.async.} =
  ## Deletes a single application by id.

  let res = await client.httpDELETE(fmt"/accounts/{account_id}/containers/applications/{applicationId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdContainersApplicationsApplicationId*(client: CloudflareClient,
                                                                applicationId: types.CcApplicationID,
                                                                body: types.CcContainersModifyApplicationRequestBody): Future[JsonNode] {.async.} =
  ## Modifies a single application by id. Durable Object-managed application settings
  ## are
  ## published to runtime metadata without creating deployments or rollouts.
  ## Top-level
  ## `observability` for these applications supports only `logs.enabled`.
  ## The supported fields depend on the existing
  ## application's scheduling policy. For scheduler-backed applications, changes that
  ## replace instance deployment configuration, including the image, require a
  ## rollout.

  let res = await client.httpPATCH(fmt"/accounts/{account_id}/containers/applications/{applicationId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdContainersApplicationsApplicationIdVersions*(client: CloudflareClient,
                                                                      applicationId: types.CcApplicationID): Future[JsonNode] {.async.} =
  ## Returns configuration history for applications with `scheduling_policy:
  ## "default"`
  ## and for Durable Object applications with versioning enabled.

  let res = await client.httpGET(fmt"/accounts/{account_id}/containers/applications/{applicationId}/versions")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneApplications*(client: CloudflareClient,
                                          accountId: string,
                                          environment: ApplicationEnvironmentOption = environmentFedramp,
                                          page: int64 = default(int64),
                                          pageSize: int64 = default(int64)): Future[types.OnePaginatedApplicationListList] {.async.} =
  ## Returns a list of available applications with use cases and permissions.

  var q = initOrderedTable[string, string]()
  q["environment"] = $environment
  q["page"] = $page
  q["page_size"] = $pageSize
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/applications", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedApplicationListList)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneApplicationsApplicationId*(client: CloudflareClient,
                                                       accountId: string,
                                                       applicationId: ApplicationId,
                                                       environment: ApplicationEnvironmentOption = environmentFedramp): Future[types.OneApplicationDetailResponse] {.async.} =
  ## Returns full application details including auth methods, use cases, and
  ## permissions.

  var q = initOrderedTable[string, string]()
  q["environment"] = $environment
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/applications/{applicationId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OneApplicationDetailResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneApplicationsApplicationIdAuthMethods*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  applicationId: ApplicationId,
                                                                  environment: ApplicationEnvironmentOption = environmentFedramp,
                                                                  page: int64 = default(int64),
                                                                  pageSize: int64 = default(int64)): Future[types.OnePaginatedAuthMethodDetailList] {.async.} =
  ## Returns available auth methods for the specified vendor, including credential
  ## schema, instructions, and example payloads. Use this to understand what
  ## credentials are required before calling POST /v2/integrations.

  var q = initOrderedTable[string, string]()
  q["environment"] = $environment
  q["page"] = $page
  q["page_size"] = $pageSize
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/applications/{applicationId}/auth-methods", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedAuthMethodDetailList)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdOneApplicationsApplicationIdSetupFlows*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 applicationId: ApplicationId,
                                                                 authMethod: string = default(string),
                                                                 environment: ApplicationEnvironmentOption = environmentFedramp,
                                                                 page: int64 = default(int64),
                                                                 pageSize: int64 = default(int64)): Future[types.OnePaginatedSetupFlowList] {.async.} =
  ## Returns all available setup flows for the application, one per auth method.

  var q = initOrderedTable[string, string]()
  q["auth_method"] = $authMethod
  q["environment"] = $environment
  q["page"] = $page
  q["page_size"] = $pageSize
  let res = await client.httpGET(fmt"/accounts/{accountId}/one/applications/{applicationId}/setup-flows", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OnePaginatedSetupFlowList)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdResourceLibraryApplications*(client: CloudflareClient,
                                                      accountId: string,
                                                      filter: string = default(string),
                                                      limit: int64 = 25,
                                                      offset: int64 = 0,
                                                      cursor: string = default(string),
                                                      orderBy: string = default(string),
                                                      search: string = default(string),
                                                      lookup: string = default(string),
                                                      fields: string = default(string)): Future[types.AlexandriaGetApplicationsResponse] {.async.} =
  ## List the applications available to an account, both the applications Cloudflare
  ## curates and the custom applications the account has defined.
  ##
  ## Results are paginated. Page with `cursor` so that applications added or removed
  ## between requests do not make other results repeat or go missing; `offset` paging
  ## can
  ## repeat or miss results when the list changes between requests. Use `filter` and
  ## `search` to narrow the list, `order_by` to sort it, and `fields` to reduce each
  ## result
  ## to only the properties you need.
  ## Use `lookup` to find complete application names mentioned in a rule sentence,
  ## ignoring case. Lookup does not correct misspellings. It ranks matches by
  ## relevance and uses the same filters, fields, and pagination as listing.
  ## `lookup` cannot be combined with `search`.
  ##
  ## Invalid UTF-8 or a NUL character (U+0000) in any query parameter name or value
  ## returns `400`, and so does a query string that does not parse, such as an
  ## unencoded `;` or a `%` not followed by two hex digits.
  ##
  ## The authenticated principal must have access to the account identified by
  ## `account_id`.

  var q = initOrderedTable[string, string]()
  q["filter"] = $filter
  q["limit"] = $limit
  q["offset"] = $offset
  q["cursor"] = $cursor
  q["order_by"] = $orderBy
  q["search"] = $search
  q["lookup"] = $lookup
  q["fields"] = $fields
  let res = await client.httpGET(fmt"/accounts/{accountId}/resource-library/applications", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaGetApplicationsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdResourceLibraryApplications*(client: CloudflareClient,
                                                       accountId: string,
                                                       body: types.AlexandriaCreateApplicationRequest): Future[types.AlexandriaGetApplicationResponse] {.async.} =
  ## Create a custom application for an account from a name, category, and optional
  ## network matchers.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/resource-library/applications", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.AlexandriaGetApplicationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdResourceLibraryApplicationsLookup*(client: CloudflareClient,
                                                             accountId: string,
                                                             filter: string = default(string),
                                                             limit: int64 = 25,
                                                             fields: string = default(string),
                                                             body: types.AlexandriaLookupApplicationsRequest): Future[types.AlexandriaGetApplicationsResponse] {.async.} =
  ## Find complete application names mentioned in a rule sentence, ignoring case.
  ## Lookup does not correct misspellings. Matches are ranked by relevance.
  ##
  ## This endpoint takes the rule sentence in the request body, so the text stays out
  ## of URLs and request logs. Use it instead of the `lookup` query parameter on the
  ## list endpoint when the text may contain sensitive content.
  ##
  ## `fields`, `limit`, and `filter` work the same way as on the list endpoint and
  ## are
  ## passed as query parameters. Results are not paged: `offset`, `cursor`,
  ## `order_by`,
  ## `search`, and `lookup` query parameters return `400`. Unknown request body
  ## properties also
  ## return `400`. Invalid UTF-8 or a NUL character (U+0000) in any query parameter
  ## name or value returns `400`, and so does a query string that does not parse,
  ## such
  ## as an unencoded `;` or a `%` not followed by two hex digits.
  ##
  ## The authenticated principal must have access to the account identified by
  ## `account_id`.

  var q = initOrderedTable[string, string]()
  q["filter"] = $filter
  q["limit"] = $limit
  q["fields"] = $fields
  let res = await client.httpPOST(fmt"/accounts/{accountId}/resource-library/applications/lookup", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaGetApplicationsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdResourceLibraryApplicationsId*(client: CloudflareClient,
                                                        accountId: string,
                                                        id: types.AlexandriaApplicationId): Future[types.AlexandriaGetApplicationResponse] {.async.} =
  ## Retrieve an application available to the account by its numeric application ID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/resource-library/applications/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaGetApplicationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdResourceLibraryApplicationsId*(client: CloudflareClient,
                                                           accountId: string,
                                                           id: types.AlexandriaApplicationId): Future[types.AlexandriaDeleteApplicationResponse] {.async.} =
  ## Delete a custom application and all of its versions. Deletion is rejected when
  ## other resources reference the application.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/resource-library/applications/{id}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaDeleteApplicationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdResourceLibraryApplicationsId*(client: CloudflareClient,
                                                          accountId: string,
                                                          id: types.AlexandriaApplicationId,
                                                          body: types.AlexandriaUpdateApplicationRequest): Future[types.AlexandriaGetApplicationResponse] {.async.} =
  ## Replace the supplied network matchers for a custom application and create a new
  ## version. Omitted matcher lists remain unchanged; send an empty list to clear a
  ## matcher type.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/resource-library/applications/{id}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaGetApplicationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdResourceLibraryApplicationsIdReferences*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  id: types.AlexandriaApplicationId): Future[types.AlexandriaApplicationReferencesResponse] {.async.} =
  ## List the resources in the account that reference a custom application, such as
  ## Gateway rules. This is the same list a delete of the application returns when it
  ## is rejected. A delete checks the references again, so the list can change before
  ## the delete runs.

  let res = await client.httpGET(fmt"/accounts/{accountId}/resource-library/applications/{id}/references")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaApplicationReferencesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdResourceLibraryApplicationsIdTags*(client: CloudflareClient,
                                                            accountId: string,
                                                            id: types.AlexandriaApplicationId,
                                                            body: types.AlexandriaSetApplicationTagsRequest): Future[types.AlexandriaApplicationTagsResponse] {.async.} =
  ## Replace the account's tags on an application. The request holds the full tag
  ## set: keys that are left out are removed, and an empty `tags` object removes
  ## every tag. An empty value makes a key-only tag.
  ## Any application available to the account can be tagged, including global
  ## applications. Tags belong to the account, so other accounts do not see them.
  ## Tagging an application needs the same permission as editing it. Tag-based rules
  ## match tags exactly, by key and value, and are case-sensitive.
  ## When two requests for the same application overlap, the one that finishes last
  ## decides the tags, and the other may fail.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/resource-library/applications/{id}/tags", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.AlexandriaApplicationTagsResponse)
  else:
    raise newException(CloudflareClientError, body)
