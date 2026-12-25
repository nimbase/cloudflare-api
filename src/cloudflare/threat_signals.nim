# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesRequest = object
    article_ids: seq[string]
    read: bool
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesRelevanceAggregateResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesSeverityAggregateResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdRequest = object
    read: bool
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdProcessingResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdReprocessResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdOutputResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdRunResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsRequest = object
    tag_id: string
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsTagIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsCategoriesResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsRequest = object
    category_id: Option[string]
    curated_feed_id: Option[string]
    display_name: Option[string]
    enabled: Option[bool]
    poll_interval_s: Option[int64]
    tagging_enabled: Option[bool]
    title: Option[string]
    url: Option[string]
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsPollResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdRequest = object
    category_id: Option[string]
    display_name: Option[string]
    enabled: Option[bool]
    poll_interval_s: Option[int64]
    tagging_enabled: Option[bool]
    title: Option[string]
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PutAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsRequest = object
    skill_ids: seq[string]
  PutAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsIndicatorsResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsSearchResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsRequest = object
    name: string
    output_schema: string
    prompt: string
    `type`: Option[string]
  PostAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdRequest = object
    config: Option[string]
    is_active: Option[bool]
    name: Option[string]
    output_schema: Option[string]
    prompt: Option[string]
  PatchAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  PutAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesRequest = object
    category_uuids: seq[string]
  PutAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
  ThreatSignalSourceTypeOption* = enum
    sourceTypeCurated = "curated"
    sourceTypeCustom = "custom"

  ThreatSignalTagAppliedByOption* = enum
    tagAppliedByAi = "ai"
    tagAppliedByAnalyst = "analyst"
    tagAppliedBySystem = "system"

  ThreatSignalMinRelevanceOption* = enum
    minRelevanceLow = "low"
    minRelevanceMedium = "medium"
    minRelevanceHigh = "high"

  ThreatSignalFormatOption* = enum
    formatText = "text"
    formatHtml = "html"


proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticles*(client: CloudflareClient,
                                                               accountId: string,
                                                               cursor: string = default(string),
                                                               perPage: int64 = 20,
                                                               feedId: seq[string] = @[],
                                                               articleId: seq[string] = @[],
                                                               read: bool = default(bool),
                                                               tagId: seq[string] = @[],
                                                               tagCategoryId: seq[string] = @[],
                                                               tag: string = default(string),
                                                               tagCategory: string = default(string),
                                                               includeTotal: bool = false,
                                                               search: string = default(string),
                                                               publishedAfter: string = default(string),
                                                               publishedBefore: string = default(string),
                                                               fetchedAfter: string = default(string),
                                                               fetchedBefore: string = default(string),
                                                               feedCategory: string = default(string),
                                                               feedCategoryId: seq[string] = default(seq[string]),
                                                               sourceType: ThreatSignalSourceTypeOption = sourceTypeCurated,
                                                               tagAppliedBy: ThreatSignalTagAppliedByOption = tagAppliedByAi,
                                                               pirId: string = default(string),
                                                               minRelevance: ThreatSignalMinRelevanceOption = minRelevanceLow,
                                                               severity: seq[string] = default(seq[string]),
                                                               sort: string = "-fetched_at"): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesResponse] {.async.} =
  ## Lists articles from the account's Threat Signals feeds.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  q["per_page"] = $perPage
  for v in feedId: q["feed_id"] = $v
  for v in articleId: q["article_id"] = $v
  q["read"] = $read
  for v in tagId: q["tag_id"] = $v
  for v in tagCategoryId: q["tag_category_id"] = $v
  q["tag"] = $tag
  q["tag_category"] = $tagCategory
  q["include_total"] = $includeTotal
  q["search"] = $search
  q["published_after"] = $publishedAfter
  q["published_before"] = $publishedBefore
  q["fetched_after"] = $fetchedAfter
  q["fetched_before"] = $fetchedBefore
  q["feed_category"] = $feedCategory
  q["feed_category_id"] = $feedCategoryId
  q["source_type"] = $sourceType
  q["tag_applied_by"] = $tagAppliedBy
  q["pir_id"] = $pirId
  q["min_relevance"] = $minRelevance
  q["severity"] = $severity
  q["sort"] = $sort
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneV2ThreatSignalsArticles*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 body: PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesRequest): Future[PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesResponse] {.async.} =
  ## Marks up to 50 Threat Signals articles as read or unread.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesRelevanceAggregate*(client: CloudflareClient,
                                                                                 accountId: string,
                                                                                 publishedAfter: string = default(string),
                                                                                 publishedBefore: string = default(string),
                                                                                 read: bool = default(bool)): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesRelevanceAggregateResponse] {.async.} =
  ## Beta. Counts the account's Threat Signals articles in each relevance band, for
  ## each active Priority Intelligence Requirement and across all of them. Uses the
  ## same PIRs as article relevance: active PIRs, including those the matcher paused;
  ## drafts and deleted PIRs are excluded. Articles not scored against a PIR are not
  ## counted for it. The combined counts place each article once, in the band of its
  ## best score, so they are not the sum of the per-PIR counts. read counts only read
  ## or only unread articles. All counts are read together and are exact.

  var q = initOrderedTable[string, string]()
  q["published_after"] = $publishedAfter
  q["published_before"] = $publishedBefore
  q["read"] = $read
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/relevance/aggregate", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesRelevanceAggregateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesSeverityAggregate*(client: CloudflareClient,
                                                                                accountId: string,
                                                                                publishedAfter: string = default(string),
                                                                                publishedBefore: string = default(string),
                                                                                read: bool = default(bool),
                                                                                pirId: string = default(string),
                                                                                minRelevance: ThreatSignalMinRelevanceOption = minRelevanceLow): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesSeverityAggregateResponse] {.async.} =
  ## Beta. Counts the account's Threat Signals articles in each intrinsic severity
  ## band. An article's band is the one reported as its severity, from informational
  ## to critical. Articles without a severity are not counted. Also counts, for each
  ## active Priority Intelligence Requirement, the articles scored against it.
  ## min_relevance counts only articles at or above a relevance band: overall, for
  ## any active PIR; per PIR, for that PIR, the same rule as the per-PIR relevance
  ## counts. pir_id counts for one active PIR only. read counts only read or only
  ## unread articles, in both articles and priorities. Like the article severity
  ## field, severity is reported only while the account has an active Priority
  ## Intelligence Requirement, including one the matcher paused; otherwise every
  ## count is zero and priorities is empty. All counts are read together and are
  ## exact.

  var q = initOrderedTable[string, string]()
  q["published_after"] = $publishedAfter
  q["published_before"] = $publishedBefore
  q["read"] = $read
  q["pir_id"] = $pirId
  q["min_relevance"] = $minRelevance
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/severity/aggregate", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesSeverityAggregateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleId*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        articleId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdResponse] {.async.} =
  ## Retrieves a Threat Signals article with its summary, tags, indicator status,
  ## processing status and relevance to the account's Priority Intelligence
  ## Requirements.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleId*(client: CloudflareClient,
                                                                          accountId: string,
                                                                          articleId: string,
                                                                          body: PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdRequest): Future[PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdResponse] {.async.} =
  ## Marks a Threat Signals article as read or unread.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdContent*(client: CloudflareClient,
                                                                               accountId: string,
                                                                               articleId: string,
                                                                               format: ThreatSignalFormatOption = formatText): Future[AsyncResponse] {.async.} =
  ## Retrieves the stored content of a Threat Signals article, unchanged. Depending
  ## on how the article was captured from its source, the content is HTML, Markdown,
  ## or plain text. The format parameter sets only the response Content-Type; it does
  ## not convert the content.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/content", q)
  return res

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdProcessing*(client: CloudflareClient,
                                                                                  accountId: string,
                                                                                  articleId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdProcessingResponse] {.async.} =
  ## Retrieves a Threat Signals article's processing: the status and times of each
  ## stage (content, indicators, enrichment), step counts, and every step. Free
  ## Threat Signals accounts do not see custom skill steps.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/processing")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdProcessingResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdReprocess*(client: CloudflareClient,
                                                                                  accountId: string,
                                                                                  articleId: string): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdReprocessResponse] {.async.} =
  ## Synchronously re-runs every processing step for a Threat Signals article: pull
  ## content, clean content, extract IOCs, filter IOCs, summary, CVE tags, IOC
  ## context, article tags, and Event publication. Replaces the article's summary, AI
  ## tags, and indicators; indicators no longer found are removed. Creates a Threat
  ## Event only when the article has none; an existing Event is never updated. Takes
  ## over the article from any queued processing. Requires a paid Threat Signals
  ## subscription and the Cloudforce One Write permission.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/reprocess", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdReprocessResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkills*(client: CloudflareClient,
                                                                              accountId: string,
                                                                              articleId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsResponse] {.async.} =
  ## Lists active custom skills currently assigned to the article's feed and whether
  ## each has a stored output. Output content and skill configuration are retrieved
  ## separately. Free Threat Signals accounts cannot read Custom Skills.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/skills")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdOutput*(client: CloudflareClient,
                                                                                           accountId: string,
                                                                                           articleId: string,
                                                                                           skillId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdOutputResponse] {.async.} =
  ## Retrieves the stored output of a skill for a Threat Signals article. The
  ## custom_output field is parsed JSON when the stored output is valid JSON,
  ## otherwise the raw string.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/skills/{skillId}/output")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdOutputResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdRun*(client: CloudflareClient,
                                                                                         accountId: string,
                                                                                         articleId: string,
                                                                                         skillId: JsonNode): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdRunResponse] {.async.} =
  ## Run an active Custom Skill assigned to the article's feed, or run a managed
  ## default skill. Requires a paid Threat Signals subscription and the Cloudforce
  ## One Write permission. Always persists output; rerunning overwrites the previous
  ## result. Does not expose diagnostic model data or accept server-preview inputs.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/skills/{skillId}/run", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdSkillsSkillIdRunResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTag*(client: CloudflareClient,
                                                                            accountId: string,
                                                                            articleId: string): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagResponse] {.async.} =
  ## Runs the default AI tagging skill on an article and replaces its AI-applied
  ## tags.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/tag")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTags*(client: CloudflareClient,
                                                                             accountId: string,
                                                                             articleId: string,
                                                                             body: PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsRequest): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsResponse] {.async.} =
  ## Applies a tag from the account's tag catalog to a Threat Signals article.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/tags", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsTagId*(client: CloudflareClient,
                                                                                    accountId: string,
                                                                                    articleId: string,
                                                                                    tagId: string): Future[DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsTagIdResponse] {.async.} =
  ## Removes a tag from a Threat Signals article.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/articles/{articleId}/tags/{tagId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsArticlesArticleIdTagsTagIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsCategories*(client: CloudflareClient,
                                                                 accountId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsCategoriesResponse] {.async.} =
  ## Lists the predefined categories that can be assigned to feeds.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/categories")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsCategoriesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsFeeds*(client: CloudflareClient,
                                                            accountId: string,
                                                            page: int64 = 1,
                                                            perPage: int64 = 20,
                                                            limit: int64 = default(int64),
                                                            sort: string = "-created_at",
                                                            category: string = default(string),
                                                            sourceType: ThreatSignalSourceTypeOption = sourceTypeCurated,
                                                            enabled: bool = default(bool),
                                                            status: string = default(string)): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsResponse] {.async.} =
  ## Lists the account's Threat Signals feed subscriptions.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  q["limit"] = $limit
  q["sort"] = $sort
  q["category"] = $category
  q["source_type"] = $sourceType
  q["enabled"] = $enabled
  q["status"] = $status
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsFeeds*(client: CloudflareClient,
                                                             accountId: string,
                                                             body: PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsRequest): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsResponse] {.async.} =
  ## Subscribes the account to a custom or curated Threat Signals feed. Adding a
  ## custom feed when the account is at its custom-feed limit returns 403 with
  ## `errors[0].reason` `threat_signals_feed_limit`, and
  ## `errors[0].custom_feed_limit` and `errors[0].custom_feed_count` give the limit
  ## and current count. Curated feeds are not subject to this limit.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsPoll*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 feedId: JsonNode = default(JsonNode)): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsPollResponse] {.async.} =
  ## Starts an immediate poll of one or all Threat Signals feeds.

  var q = initOrderedTable[string, string]()
  q["feed_id"] = $feedId
  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds/poll", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsPollResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedId*(client: CloudflareClient,
                                                                     accountId: string,
                                                                     feedId: string): Future[DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdResponse] {.async.} =
  ## Unsubscribes the account from a Threat Signals feed and deletes its articles.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds/{feedId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedId*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    feedId: string,
                                                                    body: PatchAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdRequest): Future[PatchAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdResponse] {.async.} =
  ## Updates a Threat Signals feed subscription.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds/{feedId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdRaw*(client: CloudflareClient,
                                                                     accountId: string,
                                                                     feedId: string,
                                                                     format: ThreatSignalFormatOption = formatText): Future[AsyncResponse] {.async.} =
  ## Retrieves the feed document fetched by the most recent poll as text/plain by
  ## default or application/xml when format is xml.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds/{feedId}/raw", q)
  return res

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkills*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        feedId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsResponse] {.async.} =
  ## Retrieves active non-IOC-context Managed Default Skills followed by active
  ## Custom Skills assigned to the feed, with each entry's source. Free Threat
  ## Signals accounts receive only those Managed Default Skills.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds/{feedId}/skills")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkills*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        feedId: string,
                                                                        body: PutAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsRequest): Future[PutAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsResponse] {.async.} =
  ## Replaces the ordered custom skills assigned to a Threat Signals feed. Requires a
  ## paid Threat Signals subscription. Adding an active Custom Skill that would put
  ## the feed above its per-feed limit
  ## (`cfone.threat.threat_signals_active_skills_per_feed`) returns 403 with
  ## `errors[0].reason` `threat_signals_feed_skill_limit`, and
  ## `errors[0].feed_custom_skill_limit` and `errors[0].feed_custom_skill_count` give
  ## the limit and current count. Removing or reordering skills is always allowed.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/feeds/{feedId}/skills", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdCloudforceOneV2ThreatSignalsFeedsFeedIdSkillsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsIndicators*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 feedId: string = default(string),
                                                                 articleId: string = default(string),
                                                                 value: string = default(string),
                                                                 search: string = default(string),
                                                                 perPage: int64 = 20,
                                                                 sort: string = "id",
                                                                 includeTotal: bool = false,
                                                                 cursor: string = default(string)): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsIndicatorsResponse] {.async.} =
  ## Lists indicators of compromise extracted from the account's Threat Signals
  ## articles.

  var q = initOrderedTable[string, string]()
  q["feed_id"] = $feedId
  q["article_id"] = $articleId
  q["value"] = $value
  q["search"] = $search
  q["per_page"] = $perPage
  q["sort"] = $sort
  q["include_total"] = $includeTotal
  q["cursor"] = $cursor
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/indicators", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsIndicatorsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsSearch*(client: CloudflareClient,
                                                             accountId: string,
                                                             query: string,
                                                             maxResults: JsonNode = default(JsonNode),
                                                             feedId: seq[string] = @[]): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsSearchResponse] {.async.} =
  ## Searches the account's Threat Signals articles using keyword and semantic
  ## retrieval.

  var q = initOrderedTable[string, string]()
  q["query"] = $query
  q["max_results"] = $maxResults
  for v in feedId: q["feed_id"] = $v
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/search", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsSearchResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsSkills*(client: CloudflareClient,
                                                             accountId: string,
                                                             page: int64 = 1,
                                                             perPage: int64 = 20): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsResponse] {.async.} =
  ## Lists active Managed Default Skills and Custom Skills. Free Threat Signals
  ## accounts see active managed defaults only, with custom_skills_available: false.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2ThreatSignalsSkills*(client: CloudflareClient,
                                                              accountId: string,
                                                              body: PostAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsRequest): Future[PostAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsResponse] {.async.} =
  ## Creates an active Custom Skill for the account. Free Threat Signals accounts
  ## cannot create Custom Skills. When the account is at its active Custom Skill
  ## limit (`cfone.threat.threat_signals_skills`), returns 403 with
  ## `errors[0].reason` `threat_signals_skill_limit`, and
  ## `errors[0].custom_skill_limit` and `errors[0].custom_skill_count` give the limit
  ## and current count. Managed Default Skills do not count.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillId*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    skillId: string): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse] {.async.} =
  ## Retrieves a Managed Default Skill or Custom Skill. Managed catalog definitions
  ## are readable. Free Threat Signals accounts cannot read Custom Skills.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills/{skillId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillId*(client: CloudflareClient,
                                                                       accountId: string,
                                                                       skillId: string): Future[DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse] {.async.} =
  ## Deletes a Custom Skill. The skill's stored outputs on articles are deleted with
  ## it. Managed Default Skills cannot be deleted. Free Threat Signals accounts
  ## cannot delete Custom Skills.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills/{skillId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillId*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      skillId: string,
                                                                      body: PatchAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdRequest): Future[PatchAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse] {.async.} =
  ## Updates a Custom Skill. Managed Default Skills cannot be updated. Free Threat
  ## Signals accounts cannot update Custom Skills. Activating an inactive skill
  ## (`is_active` true) returns 403 with `errors[0].reason`
  ## `threat_signals_skill_limit` when the account is at its active Custom Skill
  ## limit, or `threat_signals_feed_skill_limit` (with `errors[0].feed_id`,
  ## `errors[0].feed_custom_skill_limit`, and `errors[0].feed_custom_skill_count`)
  ## when a feed it is assigned to is at its per-feed limit.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills/{skillId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategories*(client: CloudflareClient,
                                                                                 accountId: string,
                                                                                 skillId: SkillId): Future[GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesResponse] {.async.} =
  ## Retrieves the Tag Categories the managed default tagging skill may select tags
  ## from. This configures the managed default tagging skill, not Custom Skills.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills/{skillId}/tag-categories")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategories*(client: CloudflareClient,
                                                                                 accountId: string,
                                                                                 skillId: SkillId,
                                                                                 body: PutAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesRequest): Future[PutAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesResponse] {.async.} =
  ## Replaces the Tag Categories the managed default tagging skill may select tags
  ## from. This configures the managed default tagging skill, not Custom Skills.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/cloudforce-one/v2/threat-signals/skills/{skillId}/tag-categories", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdCloudforceOneV2ThreatSignalsSkillsSkillIdTagCategoriesResponse)
  else:
    raise newException(CloudflareClientError, body)
