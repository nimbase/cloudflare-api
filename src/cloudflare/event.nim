# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient

type
  PostAccountsAccountIdCloudforceOneEventsRequest = object
    cursor: Option[string]
    dataset_id: Option[seq[string]]
    order: Option[string]
    order_by: Option[string]
    page: Option[float64]
    page_size: Option[float64]
    search: Option[seq[JsonNode]]
    search_branches: Option[seq[seq[JsonNode]]]
  GetAccountsAccountIdCloudforceOneEventsAggregateResponse* = object
    aggregate_by: string
      ## Column(s) that were aggregated by
    aggregations: seq[JsonNode]
      ## Array of aggregation results with dynamic fields based on aggregateBy columns
    date_range: JsonNode
      ## Date range used for filtering
    total: float64
      ## Total number of events in the aggregation
  PostAccountsAccountIdCloudforceOneEventsCreateRequest = object
    account_id: Option[float64]
    attacker: Option[string]
    attacker_country: Option[string]
    category: string
    dataset_attributes: Option[JsonNode]
    dataset_id: Option[string]
    date: string
    event: string
    indicator: Option[string]
    indicator_type: Option[string]
    indicators: Option[seq[JsonNode]]
    insight: Option[string]
    raw: JsonNode
    source: Option[JsonNode]
    tags: Option[seq[string]]
    target_country: Option[string]
    target_industry: Option[string]
    tlp: string
  PostAccountsAccountIdCloudforceOneEventsCreateResponse* = object
    attacker: string
    attacker_country: string
    attacker_country_alpha3: string
    category: string
    dataset_id: string
    date: string
    event: string
    has_children: bool
    indicator: string
    indicator_type: string
    indicator_type_id: float64
    insight: string
    kill_chain: float64
    mitre_attack: seq[string]
    mitre_capec: seq[string]
    num_referenced: float64
    num_references: float64
    raw_id: string
    referenced: seq[string]
    referenced_ids: seq[float64]
    references: seq[string]
    references_ids: seq[float64]
    releasability_id: string
    tags: seq[string]
    target_country: string
    target_country_alpha3: string
    target_industry: string
    tlp: string
    uuid: string
  PostAccountsAccountIdCloudforceOneEventsCreateBulkRequest = object
    data: seq[JsonNode]
    dataset_id: string
    include_created_events: Option[bool]
  PostAccountsAccountIdCloudforceOneEventsCreateBulkResponse* = object
    ## Detailed result of bulk event creation with auto-tag management
    create_bulk_events_request_id: string
      ## Correlation ID for async indicator processing
    created_events: seq[JsonNode]
      ## Array of created events with UUIDs and shard locations. Only present when
      ## includeCreatedEvents=true
    created_events_count: float64
      ## Number of events created
    created_tags_count: float64
      ## Number of new tags created in SoT
    error_count: float64
      ## Number of errors encountered
    errors: seq[JsonNode]
      ## Array of error details
    queued_indicators_count: float64
      ## Number of indicators queued for async processing
  PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdCopyRequest = object
    dest_dataset_id: string
    event_ids: seq[string]
  PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdCopyResponse* = object
    copied: float64
      ## Number of events successfully copied
    indicators_copied: float64
      ## Number of indicators successfully copied
    insert_failures: seq[JsonNode]
      ## Array of events that failed to insert into destination
    relationships_copied: float64
      ## Number of relationships successfully copied
  GetAccountsAccountIdCloudforceOneEventsDatasetDatasetIdEventsEventIdResponse* = object
    attacker: string
    attacker_country: string
    attacker_country_alpha3: string
    category: string
    dataset_id: string
    date: string
    event: string
    has_children: bool
    indicator: string
    indicator_type: string
    indicator_type_id: float64
    insight: string
    kill_chain: float64
    mitre_attack: seq[string]
    mitre_capec: seq[string]
    num_referenced: float64
    num_references: float64
    raw_id: string
    referenced: seq[string]
    referenced_ids: seq[float64]
    references: seq[string]
    references_ids: seq[float64]
    releasability_id: string
    tags: seq[string]
    target_country: string
    target_country_alpha3: string
    target_industry: string
    tlp: string
    uuid: string
  PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdMoveRequest = object
    dest_dataset_id: string
    event_ids: seq[string]
  PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdMoveResponse* = object
    deletion_failures: seq[JsonNode]
      ## Array of source datasets where deletion failed
    indicators_copied: float64
      ## Number of indicators successfully copied
    insert_failures: seq[JsonNode]
      ## Array of events that failed to insert into destination
    moved: float64
      ## Number of events successfully moved
    relationships_copied: float64
      ## Number of relationships successfully copied
  GetAccountsAccountIdCloudforceOneEventsDatasetsDatasetIdEventsEventIdRawResponse* = object
    account_id: float64
    created: string
    data: string
    id: float64
    source: string
    tlp: string
  DeleteAccountsAccountIdCloudforceOneEventsEventTagEventIdRequest = object
    tags: seq[string]
  DeleteAccountsAccountIdCloudforceOneEventsEventTagEventIdResponse* = object
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneEventsEventTagEventIdCreateRequest = object
    tags: seq[string]
  PostAccountsAccountIdCloudforceOneEventsEventTagEventIdCreateResponse* = object
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneEventsGraphqlResponse* = object
    data: JsonNode
    errors: seq[JsonNode]
  PostAccountsAccountIdCloudforceOneEventsQueriesCreateRequest = object
    alert_enabled: Option[bool]
    alert_rollup_enabled: Option[bool]
    display_json: Option[string]
    name: string
    query_json: string
    rule_enabled: Option[bool]
    rule_scope: Option[string]
  PostAccountsAccountIdCloudforceOneEventsQueriesCreateResponse* = object
    account_id: int64
      ## Account ID
    alert_enabled: bool
      ## Send an hourly notification when new events match this saved view. Receive it by
      ## adding the view to a Threat Events saved query notification policy. Turning it
      ## on, or changing query_json while it is on, returns 400 with a
      ## `saved_view_alert_*` reason when the view cannot alert: the plan does not
      ## include alerts, a filter is unsupported or invalid, or there are too many filter
      ## conditions. Turning it on also fails when the account is at its limit of saved
      ## views with alerts on. Only the first problem found is reported.
    alert_rollup_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    created_at: string
      ## Creation timestamp
    custom_threat_feed_id: int64
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    display_json: string
      ## Opaque JSON object string owned by the dashboard, holding display settings for
      ## the saved view such as added charts. It is not part of the query and does not
      ## affect alerts. Example:
      ## {"version":1,"charts":["top:ATTACKER","time:ATTACKER:APT%2028"]}. At most 16 KB
      ## (16,384 bytes). Null when unset.
    id: int64
      ## Unique identifier for the saved query
    name: string
      ## Name of the saved query
    query_json: string
      ## JSON string containing the query parameters
    rule_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    rule_list_id: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    rule_scope: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    updated_at: string
      ## Last update timestamp
    user_email: string
      ## Email of the user who created the query
  GetAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse* = object
    account_id: int64
      ## Account ID
    alert_enabled: bool
      ## Send an hourly notification when new events match this saved view. Receive it by
      ## adding the view to a Threat Events saved query notification policy. Turning it
      ## on, or changing query_json while it is on, returns 400 with a
      ## `saved_view_alert_*` reason when the view cannot alert: the plan does not
      ## include alerts, a filter is unsupported or invalid, or there are too many filter
      ## conditions. Turning it on also fails when the account is at its limit of saved
      ## views with alerts on. Only the first problem found is reported.
    alert_rollup_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    created_at: string
      ## Creation timestamp
    custom_threat_feed_id: int64
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    display_json: string
      ## Opaque JSON object string owned by the dashboard, holding display settings for
      ## the saved view such as added charts. It is not part of the query and does not
      ## affect alerts. Example:
      ## {"version":1,"charts":["top:ATTACKER","time:ATTACKER:APT%2028"]}. At most 16 KB
      ## (16,384 bytes). Null when unset.
    id: int64
      ## Unique identifier for the saved query
    name: string
      ## Name of the saved query
    query_json: string
      ## JSON string containing the query parameters
    rule_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    rule_list_id: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    rule_scope: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    updated_at: string
      ## Last update timestamp
    user_email: string
      ## Email of the user who created the query
  PostAccountsAccountIdCloudforceOneEventsQueriesQueryIdRequest = object
    alert_enabled: Option[bool]
    alert_rollup_enabled: Option[bool]
    display_json: Option[string]
    name: Option[string]
    query_json: Option[string]
    rule_enabled: Option[bool]
    rule_scope: Option[string]
  PostAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse* = object
    account_id: int64
      ## Account ID
    alert_enabled: bool
      ## Send an hourly notification when new events match this saved view. Receive it by
      ## adding the view to a Threat Events saved query notification policy. Turning it
      ## on, or changing query_json while it is on, returns 400 with a
      ## `saved_view_alert_*` reason when the view cannot alert: the plan does not
      ## include alerts, a filter is unsupported or invalid, or there are too many filter
      ## conditions. Turning it on also fails when the account is at its limit of saved
      ## views with alerts on. Only the first problem found is reported.
    alert_rollup_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    created_at: string
      ## Creation timestamp
    custom_threat_feed_id: int64
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    display_json: string
      ## Opaque JSON object string owned by the dashboard, holding display settings for
      ## the saved view such as added charts. It is not part of the query and does not
      ## affect alerts. Example:
      ## {"version":1,"charts":["top:ATTACKER","time:ATTACKER:APT%2028"]}. At most 16 KB
      ## (16,384 bytes). Null when unset.
    id: int64
      ## Unique identifier for the saved query
    name: string
      ## Name of the saved query
    query_json: string
      ## JSON string containing the query parameters
    rule_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    rule_list_id: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    rule_scope: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    updated_at: string
      ## Last update timestamp
    user_email: string
      ## Email of the user who created the query
  PatchAccountsAccountIdCloudforceOneEventsQueriesQueryIdRequest = object
    alert_enabled: Option[bool]
    alert_rollup_enabled: Option[bool]
    display_json: Option[string]
    name: Option[string]
    query_json: Option[string]
    rule_enabled: Option[bool]
    rule_scope: Option[string]
  PatchAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse* = object
    account_id: int64
      ## Account ID
    alert_enabled: bool
      ## Send an hourly notification when new events match this saved view. Receive it by
      ## adding the view to a Threat Events saved query notification policy. Turning it
      ## on, or changing query_json while it is on, returns 400 with a
      ## `saved_view_alert_*` reason when the view cannot alert: the plan does not
      ## include alerts, a filter is unsupported or invalid, or there are too many filter
      ## conditions. Turning it on also fails when the account is at its limit of saved
      ## views with alerts on. Only the first problem found is reported.
    alert_rollup_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    created_at: string
      ## Creation timestamp
    custom_threat_feed_id: int64
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    display_json: string
      ## Opaque JSON object string owned by the dashboard, holding display settings for
      ## the saved view such as added charts. It is not part of the query and does not
      ## affect alerts. Example:
      ## {"version":1,"charts":["top:ATTACKER","time:ATTACKER:APT%2028"]}. At most 16 KB
      ## (16,384 bytes). Null when unset.
    id: int64
      ## Unique identifier for the saved query
    name: string
      ## Name of the saved query
    query_json: string
      ## JSON string containing the query parameters
    rule_enabled: bool
      ## Deprecated: saved-query alerting and rules were removed. Always false.
    rule_list_id: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    rule_scope: string
      ## Deprecated: saved-query alerting and rules were removed. Always null.
    updated_at: string
      ## Last update timestamp
    user_email: string
      ## Email of the user who created the query
  GetAccountsAccountIdCloudforceOneEventsRawDatasetIdEventIdResponse* = object
    account_id: float64
    created: string
    data: string
    id: float64
    source: string
    tlp: string
  DeleteAccountsAccountIdCloudforceOneEventsRelateEventIdRequest = object
    events: seq[string]
  DeleteAccountsAccountIdCloudforceOneEventsRelateEventIdResponse* = object
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneEventsRelateEventIdCreateRequest = object
    events: seq[string]
  PostAccountsAccountIdCloudforceOneEventsRelateEventIdCreateResponse* = object
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneEventsRelationshipsCreateRequest = object
    child_ids: seq[string]
    dataset_id: string
    parent_id: string
    relationship_type: string
  PostAccountsAccountIdCloudforceOneEventsRelationshipsCreateResponse* = object
    child_ids: seq[string]
      ## Array of child event UUIDs that were processed
    errors: seq[JsonNode]
      ## Array of errors for relationships that failed to be created (only present if
      ## some relationships failed)
    message: string
      ## Human-readable message describing the operation result
    relationships: seq[JsonNode]
      ## Array of successfully created relationship objects
    relationships_created: float64
      ## Number of relationships that were successfully created
    success: bool
      ## Whether the relationship creation operation completed successfully
  PatchAccountsAccountIdCloudforceOneEventsUpdateBulkRequest = object
    dataset_id: string
    event_ids: seq[string]
    updates: JsonNode
  PatchAccountsAccountIdCloudforceOneEventsUpdateBulkResponse* = object
    failed_count: float64
    failures: seq[JsonNode]
      ## List of events that failed to update with error messages
    updated_count: float64
  GetAccountsAccountIdCloudforceOneEventsEventIdResponse* = object
    attacker: string
    attacker_country: string
    attacker_country_alpha3: string
    category: string
    dataset_id: string
    date: string
    event: string
    has_children: bool
    indicator: string
    indicator_type: string
    indicator_type_id: float64
    insight: string
    kill_chain: float64
    mitre_attack: seq[string]
    mitre_capec: seq[string]
    num_referenced: float64
    num_references: float64
    raw_id: string
    referenced: seq[string]
    referenced_ids: seq[float64]
    references: seq[string]
    references_ids: seq[float64]
    releasability_id: string
    tags: seq[string]
    target_country: string
    target_country_alpha3: string
    target_industry: string
    tlp: string
    uuid: string
  PostAccountsAccountIdCloudforceOneEventsEventIdRequest = object
    attacker: Option[string]
    attacker_country: Option[string]
    category: Option[string]
    created_at: Option[string]
    dataset_id: string
    date: Option[string]
    event: Option[string]
    indicator: Option[string]
    indicator_type: Option[string]
    insight: Option[string]
    raw: Option[JsonNode]
    target_country: Option[string]
    target_industry: Option[string]
    tlp: Option[string]
  PostAccountsAccountIdCloudforceOneEventsEventIdResponse* = object
    attacker: string
    attacker_country: string
    attacker_country_alpha3: string
    category: string
    dataset_id: string
    date: string
    event: string
    has_children: bool
    indicator: string
    indicator_type: string
    indicator_type_id: float64
    insight: string
    kill_chain: float64
    mitre_attack: seq[string]
    mitre_capec: seq[string]
    num_referenced: float64
    num_references: float64
    raw_id: string
    referenced: seq[string]
    referenced_ids: seq[float64]
    references: seq[string]
    references_ids: seq[float64]
    releasability_id: string
    tags: seq[string]
    target_country: string
    target_country_alpha3: string
    target_industry: string
    tlp: string
    uuid: string
  PatchAccountsAccountIdCloudforceOneEventsEventIdRequest = object
    attacker: Option[string]
    attacker_country: Option[string]
    category: Option[string]
    created_at: Option[string]
    dataset_id: string
    date: Option[string]
    event: Option[string]
    indicator: Option[string]
    indicator_type: Option[string]
    insight: Option[string]
    raw: Option[JsonNode]
    target_country: Option[string]
    target_industry: Option[string]
    tlp: Option[string]
  PatchAccountsAccountIdCloudforceOneEventsEventIdResponse* = object
    attacker: string
    attacker_country: string
    attacker_country_alpha3: string
    category: string
    dataset_id: string
    date: string
    event: string
    has_children: bool
    indicator: string
    indicator_type: string
    indicator_type_id: float64
    insight: string
    kill_chain: float64
    mitre_attack: seq[string]
    mitre_capec: seq[string]
    num_referenced: float64
    num_references: float64
    raw_id: string
    referenced: seq[string]
    referenced_ids: seq[float64]
    references: seq[string]
    references_ids: seq[float64]
    releasability_id: string
    tags: seq[string]
    target_country: string
    target_country_alpha3: string
    target_industry: string
    tlp: string
    uuid: string
  GetAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse* = object
    account_id: float64
    created: string
    data: JsonNode
    id: string
    source: string
    tlp: string
  PostAccountsAccountIdCloudforceOneEventsEventIdRawRawIdRequest = object
    data: Option[JsonNode]
    source: Option[string]
    tlp: Option[string]
  PostAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse* = object
    data: JsonNode
    id: string
  PatchAccountsAccountIdCloudforceOneEventsEventIdRawRawIdRequest = object
    data: Option[JsonNode]
    source: Option[string]
    tlp: Option[string]
  PatchAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse* = object
    data: JsonNode
    id: string
  PostAccountsAccountIdCloudforceOneV2EventsGraphqlResponse* = object
    data: JsonNode
    errors: seq[JsonNode]
  EventOrderOption* = enum
    orderAsc = "asc"
    orderDesc = "desc"

  EventFormatOption* = enum
    formatJson = "json"
    formatStix2 = "stix2"
    formatTaxii = "taxii"

  EventCacheOption* = enum
    cacheFromGraph = "from-graph"

  EventDirectionOption* = enum
    directionAncestors = "ancestors"
    directionDescendants = "descendants"
    directionBoth = "both"


proc getAccountsAccountIdCloudforceOneEvents*(client: CloudflareClient,
                                              accountId: string,
                                              cursor: string = default(string),
                                              search: seq[string] = @[],
                                              searchBranches: seq[string] = @[],
                                              page: float64 = default(float64),
                                              pageSize: float64 = default(float64),
                                              orderBy: string = default(string),
                                              order: EventOrderOption = orderAsc,
                                              datasetId: seq[string] = @[],
                                              forceRefresh: bool = default(bool),
                                              format: EventFormatOption = formatJson,
                                              cache: EventCacheOption = cacheFromGraph): Future[seq[JsonNode]] {.async.} =
  ## Lists events, with filters passed as query parameters. `datasetId` accepts
  ## dataset UUIDs or one scope value used alone: `all` (or `*`) and `operational`
  ## select the intelligence datasets you can read, and `analytics` selects the
  ## analytics datasets you can read. A scope value covers at most 50 datasets.
  ## Without `datasetId`, the default Cloudforce One Threat Events dataset is used.
  ## To send filters in a JSON body instead, use `threat-intel events search`.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  for v in search: q["search"] = $v
  for v in searchBranches: q["searchBranches"] = $v
  q["page"] = $page
  q["pageSize"] = $pageSize
  q["orderBy"] = $orderBy
  q["order"] = $order
  for v in datasetId: q["datasetId"] = $v
  q["forceRefresh"] = $forceRefresh
  q["format"] = $format
  q["cache"] = $cache
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEvents*(client: CloudflareClient,
                                               accountId: string,
                                               forceRefresh: bool = default(bool),
                                               format: EventFormatOption = formatJson,
                                               cache: EventCacheOption = cacheFromGraph,
                                               body: PostAccountsAccountIdCloudforceOneEventsRequest): Future[seq[JsonNode]] {.async.} =
  ## Lists events, with filters sent in a JSON request body. Accepts the same filters
  ## as `threat-intel events list` and suits long or complex `search` filters.
  ## `datasetId` accepts dataset UUIDs or one scope value used alone: `all` (or `*`)
  ## and `operational` select the intelligence datasets you can read, and `analytics`
  ## selects the analytics datasets you can read. A scope value covers at most 50
  ## datasets. Without `datasetId`, the default Cloudforce One Threat Events dataset
  ## is used.

  var q = initOrderedTable[string, string]()
  q["forceRefresh"] = $forceRefresh
  q["format"] = $format
  q["cache"] = $cache
  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsAggregate*(client: CloudflareClient,
                                                       accountId: string,
                                                       aggregateBy: string,
                                                       datasetId: seq[string] = @[],
                                                       startDate: string = default(string),
                                                       endDate: string = default(string),
                                                       groupByDate: bool = default(bool),
                                                       limit: float64 = default(float64)): Future[GetAccountsAccountIdCloudforceOneEventsAggregateResponse] {.async.} =
  ## Counts events grouped by one or more columns, such as `attacker` or
  ## `targetIndustry`. Optionally filter by date range and group the counts by day.

  var q = initOrderedTable[string, string]()
  q["aggregateBy"] = $aggregateBy
  for v in datasetId: q["datasetId"] = $v
  q["startDate"] = $startDate
  q["endDate"] = $endDate
  q["groupByDate"] = $groupByDate
  q["limit"] = $limit
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/aggregate", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsAggregateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsByIdEventIdRelationships*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      eventId: string,
                                                                      direction: EventDirectionOption = directionBoth,
                                                                      maxDepth: float64 = default(float64),
                                                                      relationshipTypes: JsonNode = default(JsonNode),
                                                                      indicatorTypeIds: seq[string] = @[],
                                                                      datasetId: string,
                                                                      includeParent: bool = true,
                                                                      page: float64 = default(float64),
                                                                      pageSize: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## Lists events related to an event by following its relationships. `datasetId` is
  ## required. Use `direction`, `maxDepth`, and `relationshipTypes` to control which
  ## relationships are followed.

  var q = initOrderedTable[string, string]()
  q["direction"] = $direction
  q["maxDepth"] = $maxDepth
  q["relationshipTypes"] = $relationshipTypes
  for v in indicatorTypeIds: q["indicatorTypeIds"] = $v
  q["datasetId"] = $datasetId
  q["includeParent"] = $includeParent
  q["page"] = $page
  q["pageSize"] = $pageSize
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/by-id/{eventId}/relationships", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsCreate*(client: CloudflareClient,
                                                     accountId: string,
                                                     body: PostAccountsAccountIdCloudforceOneEventsCreateRequest): Future[PostAccountsAccountIdCloudforceOneEventsCreateResponse] {.async.} =
  ## Creates an event in the dataset given by `datasetId`. Omitting `datasetId` is
  ## deprecated: the event is created in the default Cloudforce One Threat Events
  ## dataset, and a future release will reject the request. To create a dataset, use
  ## `threat-intel datasets create`.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/create", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsCreateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsCreateBulk*(client: CloudflareClient,
                                                         accountId: string,
                                                         body: PostAccountsAccountIdCloudforceOneEventsCreateBulkRequest): Future[PostAccountsAccountIdCloudforceOneEventsCreateBulkResponse] {.async.} =
  ## Creates multiple events in one dataset. `datasetId` is required; to find dataset
  ## IDs, use `threat-intel datasets list`. Set `includeCreatedEvents` to return the
  ## UUIDs of the created events.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/create/bulk", body)
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsCreateBulkResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsDatasetDatasetIdCopy*(client: CloudflareClient,
                                                                   accountId: string,
                                                                   datasetId: string,
                                                                   keepRawData: bool = default(bool),
                                                                   body: PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdCopyRequest): Future[PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdCopyResponse] {.async.} =
  ## Copies events to the dataset given by `destDatasetId` and leaves the originals
  ## in place. Raw event data is copied only when `keepRawData` is true.

  var q = initOrderedTable[string, string]()
  q["keepRawData"] = $keepRawData
  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/dataset/{datasetId}/copy", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdCopyResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsDatasetDatasetIdEventsEventId*(client: CloudflareClient,
                                                                           accountId: string,
                                                                           datasetId: string,
                                                                           eventId: string): Future[GetAccountsAccountIdCloudforceOneEventsDatasetDatasetIdEventsEventIdResponse] {.async.} =
  ## Returns an event from a dataset by its UUID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/dataset/{datasetId}/events/{eventId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsDatasetDatasetIdEventsEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsDatasetDatasetIdMove*(client: CloudflareClient,
                                                                   accountId: string,
                                                                   datasetId: string,
                                                                   keepRawData: bool = default(bool),
                                                                   body: PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdMoveRequest): Future[PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdMoveResponse] {.async.} =
  ## Moves events to the dataset given by `destDatasetId` and removes them from the
  ## source dataset. Raw event data is always removed from the source and is kept
  ## only when `keepRawData` is true.

  var q = initOrderedTable[string, string]()
  q["keepRawData"] = $keepRawData
  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/dataset/{datasetId}/move", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsDatasetDatasetIdMoveResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneEventsDatasetsDatasetIdEvents*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        datasetId: string,
                                                                        eventIds: seq[string] = @[]): Future[float64] {.async.} =
  ## Deletes one or more events from a dataset. Pass the event UUIDs in `eventIds`.

  var q = initOrderedTable[string, string]()
  for v in eventIds: q["eventIds"] = $v
  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/events/datasets/{datasetId}/events", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, float64)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsDatasetsDatasetIdEventsEventIdRaw*(client: CloudflareClient,
                                                                               accountId: string,
                                                                               eventId: string,
                                                                               datasetId: string): Future[GetAccountsAccountIdCloudforceOneEventsDatasetsDatasetIdEventsEventIdRawResponse] {.async.} =
  ## Returns the raw source data stored with an event.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/datasets/{datasetId}/events/{eventId}/raw")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsDatasetsDatasetIdEventsEventIdRawResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneEventsEventTagEventId*(client: CloudflareClient,
                                                                accountId: string,
                                                                eventId: string,
                                                                body: DeleteAccountsAccountIdCloudforceOneEventsEventTagEventIdRequest): Future[DeleteAccountsAccountIdCloudforceOneEventsEventTagEventIdResponse] {.async.} =
  ## Legacy. Use `threat-intel tags relationships delete` (`DELETE
  ## /events/tags/{tag_uuid}/relationships/{rel_uuid}`) instead.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/events/event_tag/{eventId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdCloudforceOneEventsEventTagEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsEventTagEventIdCreate*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    eventId: string,
                                                                    body: PostAccountsAccountIdCloudforceOneEventsEventTagEventIdCreateRequest): Future[PostAccountsAccountIdCloudforceOneEventsEventTagEventIdCreateResponse] {.async.} =
  ## Legacy. Use `threat-intel tags relationships create` (`POST
  ## /events/tags/{tag_uuid}/relationships`) instead.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/event_tag/{eventId}/create", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsEventTagEventIdCreateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsGraphql*(client: CloudflareClient,
                                                      accountId: string): Future[PostAccountsAccountIdCloudforceOneEventsGraphqlResponse] {.async.} =
  ## Runs a GraphQL aggregation query over events. Supports grouping by multiple
  ## fields, date range filters, and aggregation across datasets.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/graphql")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsGraphqlResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsQueries*(client: CloudflareClient,
                                                     accountId: string): Future[seq[JsonNode]] {.async.} =
  ## Lists the account's saved event queries.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/queries")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsQueriesCreate*(client: CloudflareClient,
                                                            accountId: string,
                                                            dryRun: bool = default(bool),
                                                            body: PostAccountsAccountIdCloudforceOneEventsQueriesCreateRequest): Future[PostAccountsAccountIdCloudforceOneEventsQueriesCreateResponse] {.async.} =
  ## Saves an event query under a unique `name`. `query_json` holds the query
  ## parameters as a JSON string.

  var q = initOrderedTable[string, string]()
  q["dry_run"] = $dryRun
  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/queries/create", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsQueriesCreateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsQueriesQueryId*(client: CloudflareClient,
                                                            accountId: string,
                                                            queryId: int64): Future[GetAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse] {.async.} =
  ## Returns a saved event query by its ID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/queries/{queryId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsQueriesQueryId*(client: CloudflareClient,
                                                             accountId: string,
                                                             queryId: int64,
                                                             dryRun: bool = default(bool),
                                                             body: PostAccountsAccountIdCloudforceOneEventsQueriesQueryIdRequest): Future[PostAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse] {.async.} =
  ## Updates the given fields of a saved event query.

  var q = initOrderedTable[string, string]()
  q["dry_run"] = $dryRun
  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/queries/{queryId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneEventsQueriesQueryId*(client: CloudflareClient,
                                                               accountId: string,
                                                               queryId: int64): Future[AsyncResponse] {.async.} =
  ## Deletes a saved event query by its ID.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/events/queries/{queryId}")
  return res

proc patchAccountsAccountIdCloudforceOneEventsQueriesQueryId*(client: CloudflareClient,
                                                              accountId: string,
                                                              queryId: int64,
                                                              dryRun: bool = default(bool),
                                                              body: PatchAccountsAccountIdCloudforceOneEventsQueriesQueryIdRequest): Future[PatchAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse] {.async.} =
  ## Updates the given fields of a saved event query.

  var q = initOrderedTable[string, string]()
  q["dry_run"] = $dryRun
  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/events/queries/{queryId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneEventsQueriesQueryIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsRawDatasetIdEventId*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 eventId: string,
                                                                 datasetId: string): Future[GetAccountsAccountIdCloudforceOneEventsRawDatasetIdEventIdResponse] {.async.} =
  ## Legacy. Use `threat-intel events raw get` (`GET
  ## /events/datasets/{dataset_id}/events/{event_id}/raw`) instead. Available through
  ## 2026-11-28.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/raw/{datasetId}/{eventId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsRawDatasetIdEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneEventsRelateEventId*(client: CloudflareClient,
                                                              accountId: string,
                                                              eventId: string,
                                                              body: DeleteAccountsAccountIdCloudforceOneEventsRelateEventIdRequest): Future[DeleteAccountsAccountIdCloudforceOneEventsRelateEventIdResponse] {.async.} =
  ## Legacy. Removes references created with `threat-intel events legacy references
  ## create`. Use `threat-intel events relationships` for new event links.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/events/relate/{eventId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdCloudforceOneEventsRelateEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsRelateEventIdCreate*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  eventId: string,
                                                                  body: PostAccountsAccountIdCloudforceOneEventsRelateEventIdCreateRequest): Future[PostAccountsAccountIdCloudforceOneEventsRelateEventIdCreateResponse] {.async.} =
  ## Legacy. Use `threat-intel events relationships create` (`POST
  ## /events/relationships/create`) instead.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/relate/{eventId}/create", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsRelateEventIdCreateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsRelationshipsCreate*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  body: PostAccountsAccountIdCloudforceOneEventsRelationshipsCreateRequest): Future[PostAccountsAccountIdCloudforceOneEventsRelationshipsCreateResponse] {.async.} =
  ## Creates directed relationships of type `relationshipType` from a parent event to
  ## one or more child events in the same dataset.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/relationships/create", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsRelationshipsCreateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneEventsUpdateBulk*(client: CloudflareClient,
                                                          accountId: string,
                                                          body: PatchAccountsAccountIdCloudforceOneEventsUpdateBulkRequest): Future[PatchAccountsAccountIdCloudforceOneEventsUpdateBulkResponse] {.async.} =
  ## Applies the same field values to up to 100 events in one dataset. The `date`
  ## field can't be changed in bulk.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/events/update/bulk", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneEventsUpdateBulkResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdCloudforceOneEventsDatasetIdDelete*(client: CloudflareClient,
                                                                accountId: string,
                                                                datasetId: string,
                                                                eventIds: seq[string] = @[]): Future[float64] {.async.} =
  ## Legacy. Use `threat-intel events bulk-delete` (`DELETE
  ## /events/datasets/{dataset_id}/events`) instead. Available through 2026-11-28.

  var q = initOrderedTable[string, string]()
  for v in eventIds: q["eventIds"] = $v
  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/events/{datasetId}/delete", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, float64)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsEventId*(client: CloudflareClient,
                                                     accountId: string,
                                                     eventId: string): Future[GetAccountsAccountIdCloudforceOneEventsEventIdResponse] {.async.} =
  ## Legacy. Use `threat-intel events get` (`GET
  ## /events/dataset/{dataset_id}/events/{event_id}`) instead.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsEventId*(client: CloudflareClient,
                                                      accountId: string,
                                                      eventId: string,
                                                      body: PostAccountsAccountIdCloudforceOneEventsEventIdRequest): Future[PostAccountsAccountIdCloudforceOneEventsEventIdResponse] {.async.} =
  ## Updates the given fields of an event and leaves the other fields unchanged.
  ## `datasetId` is required.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneEventsEventId*(client: CloudflareClient,
                                                       accountId: string,
                                                       eventId: string,
                                                       body: PatchAccountsAccountIdCloudforceOneEventsEventIdRequest): Future[PatchAccountsAccountIdCloudforceOneEventsEventIdResponse] {.async.} =
  ## Updates the given fields of an event and leaves the other fields unchanged.
  ## `datasetId` is required.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneEventsEventIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsEventIdRawRawId*(client: CloudflareClient,
                                                             accountId: string,
                                                             eventId: string,
                                                             rawId: string): Future[GetAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse] {.async.} =
  ## Legacy. Returns raw data stored under a `raw_id`, which new events don't use.
  ## Use `threat-intel events raw get` (`GET
  ## /events/datasets/{dataset_id}/events/{event_id}/raw`) instead.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}/raw/{rawId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneEventsEventIdRawRawId*(client: CloudflareClient,
                                                              accountId: string,
                                                              eventId: string,
                                                              rawId: string,
                                                              body: PostAccountsAccountIdCloudforceOneEventsEventIdRawRawIdRequest): Future[PostAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse] {.async.} =
  ## Legacy. Updates raw data stored under a `raw_id`, which new events don't use.
  ## There is no direct replacement.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}/raw/{rawId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdCloudforceOneEventsEventIdRawRawId*(client: CloudflareClient,
                                                               accountId: string,
                                                               eventId: string,
                                                               rawId: string,
                                                               body: PatchAccountsAccountIdCloudforceOneEventsEventIdRawRawIdRequest): Future[PatchAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse] {.async.} =
  ## Legacy. Updates raw data stored under a `raw_id`, which new events don't use.
  ## There is no direct replacement.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}/raw/{rawId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchAccountsAccountIdCloudforceOneEventsEventIdRawRawIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneEventsEventIdRelationships*(client: CloudflareClient,
                                                                  accountId: string,
                                                                  eventId: string,
                                                                  direction: EventDirectionOption = directionBoth,
                                                                  maxDepth: float64 = default(float64),
                                                                  relationshipTypes: JsonNode = default(JsonNode),
                                                                  indicatorTypeIds: seq[string] = @[],
                                                                  datasetId: string,
                                                                  includeParent: bool = true,
                                                                  page: float64 = default(float64),
                                                                  pageSize: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## Legacy. Use `threat-intel events relationships list` (`GET
  ## /events/by-id/{event_id}/relationships`) instead. Available through 2026-11-28.

  var q = initOrderedTable[string, string]()
  q["direction"] = $direction
  q["maxDepth"] = $maxDepth
  q["relationshipTypes"] = $relationshipTypes
  for v in indicatorTypeIds: q["indicatorTypeIds"] = $v
  q["datasetId"] = $datasetId
  q["includeParent"] = $includeParent
  q["page"] = $page
  q["pageSize"] = $pageSize
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/events/{eventId}/relationships", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdCloudforceOneV2EventsGraphql*(client: CloudflareClient,
                                                        accountId: string): Future[PostAccountsAccountIdCloudforceOneV2EventsGraphqlResponse] {.async.} =
  ## Legacy. Use `threat-intel events graphql` (`POST /events/graphql`) instead. Both
  ## commands run the same query.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/events/graphql")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2EventsGraphqlResponse)
  else:
    raise newException(CloudflareClientError, body)
