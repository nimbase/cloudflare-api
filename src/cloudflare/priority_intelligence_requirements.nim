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
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceRequest = object
    based_on: Option[JsonNode]
    dataset_scope: Option[JsonNode]
    definition: Option[types.CloudforceOneEventsPirDefinition]
    digest_interval_hours: Option[int64]
    intent: Option[JsonNode]
    labels: Option[seq[string]]
    model: Option[string]
    notification_mode: Option[string]
    priority: Option[int64]
    query: Option[JsonNode]
    query_source: Option[string]
    requirement: Option[string]
    status: Option[string]
    title: Option[string]
    tlp: Option[string]
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceFiltersGenerateRequest = object
    requirement: string
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceFiltersGenerateResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsRequest = object
    dimension: string
    enabled: Option[bool]
    value: string
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsBacktestsRequest = object
    as_of: Option[string]
    backtest_days: Option[int64]
    candidate_limit: Option[int64]
    dataset_ids: Option[seq[string]]
    emerging_min_current_count: Option[int64]
    established_min_absolute_delta: Option[int64]
    established_min_prior_count: Option[int64]
    established_min_relative_delta: Option[float64]
    window_days: Option[int64]
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsEvaluationsRequest = object
    as_of: Option[string]
    candidate_limit: Option[int64]
    dataset_ids: Option[seq[string]]
    emerging_min_current_count: Option[int64]
    established_min_absolute_delta: Option[int64]
    established_min_prior_count: Option[int64]
    established_min_relative_delta: Option[float64]
    window_days: Option[int64]
  PatchAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsInterestIdRequest = object
    enabled: Option[bool]
    value: Option[string]
  GetAccountsAccountIdCloudforceOneV2PriorityIntelligenceMatchesAggregateResponse* = object
    combined: JsonNode
    priorities: seq[JsonNode]
      ## Each active priority's own counts, newest priority first. Counts are never
      ## summed.
  PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceResolveRequest = object
    definition: types.CloudforceOneEventsPirDefinition
  GetAccountsAccountIdCloudforceOneV2PriorityIntelligenceTopicsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PutAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdRequest = object
    based_on: Option[JsonNode]
    confirm_query: Option[bool]
    dataset_scope: Option[JsonNode]
    definition: Option[JsonNode]
    digest_interval_hours: Option[int64]
    intent: Option[JsonNode]
    labels: Option[seq[string]]
    model: Option[string]
    notification_mode: Option[string]
    priority: Option[int64]
    query: Option[JsonNode]
    query_source: Option[string]
    requirement: Option[string]
    revision: Option[int64]
    status: Option[string]
    title: Option[string]
    tlp: Option[string]
  PatchAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesRequest = object
    matches: seq[JsonNode]
    triage_state: string
  GetAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesAggregateResponse* = object
    fields: JsonNode
      ## One entry per requested field. For `tags`, a match counts once for each of its
      ## tags, so tag counts can add up to more than `matches.counted`.
    matches: JsonNode
  GetAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesSeriesResponse* = object
    days: seq[JsonNode]
      ## Every UTC day overlapping the range, oldest first, including days with no
      ## matches.
    interval: string
    since: string
      ## Start of the range, inclusive.
    total: int64
      ## Matches in the range; the sum of `days[].count`.
    until: string
      ## End of the range, exclusive.
    without_created_at: int64
      ## Matches that pass the other filters but have no record of when their event was
      ## added, so they are on no day. Not limited to the range.
  PriorityIntelligenceRequirementEnabledOption* = enum
    enabledTrue = "true"
    enabledFalse = "false"

  PriorityIntelligenceRequirementTriageStateOption* = enum
    triageStateNew = "new"
    triageStateRelevant = "relevant"
    triageStateNotRelevant = "not_relevant"

  PriorityIntelligenceRequirementIncludeBackfillOption* = enum
    includeBackfillTrue = "true"
    includeBackfillFalse = "false"


proc getAccountsAccountIdCloudforceOneV2PriorityIntelligence*(client: CloudflareClient,
                                                              accountId: string,
                                                              page: int64 = 1,
                                                              perPage: int64 = 20): Future[AsyncResponse] {.async.} =
  ## Lists free-form Priority Intelligence Requirements for the account. Results are
  ## scoped to the authenticated account.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence", q)
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligence*(client: CloudflareClient,
                                                               accountId: string,
                                                               body: PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceRequest): Future[AsyncResponse] {.async.} =
  ## Creates a new PIR for the account. The
  ## cfone.priority_intelligence_requirement_limit entitlement sets how many PIRs can
  ## be active; drafts do not count, but the account can hold at most five times that
  ## many PIRs in total. A free-form PIR has a `requirement`, and an active one
  ## requires a query. A structured PIR has a `definition` instead; its requirement
  ## and event query are generated, and the response includes them in `resolved`.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence", body)
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceConstants*(client: CloudflareClient,
                                                                       accountId: string): Future[AsyncResponse] {.async.} =
  ## Requirements is the existing free-form PIR method. Interests is the experimental
  ## structured-interest method, evaluated independently from requirements.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/constants")
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligenceFiltersGenerate*(client: CloudflareClient,
                                                                              accountId: string,
                                                                              body: PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceFiltersGenerateRequest): Future[PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceFiltersGenerateResponse] {.async.} =
  ## Translates a natural-language Priority Intelligence Requirement into Threat
  ## Events `searchBranches` with Workers AI. Terms that cannot be expressed as event
  ## filters are returned in `unresolved_terms`. Nothing is stored or executed.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/filters/generate", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceFiltersGenerateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterests*(client: CloudflareClient,
                                                                       accountId: string,
                                                                       page: int64 = 1,
                                                                       perPage: int64 = 20,
                                                                       enabled: PriorityIntelligenceRequirementEnabledOption = enabledTrue): Future[AsyncResponse] {.async.} =
  ## Lists structured account interests for Priority Intelligence Option 2. Filter by
  ## enabled state and paginate results.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  q["enabled"] = $enabled
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests", q)
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterests*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        body: PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsRequest): Future[AsyncResponse] {.async.} =
  ## Creates a structured account interest used by Priority Intelligence Option 2
  ## evaluations. Interests are evaluated independently from free-form PIR
  ## requirements.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests", body)
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsBacktests*(client: CloudflareClient,
                                                                                 accountId: string,
                                                                                 body: PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsBacktestsRequest): Future[AsyncResponse] {.async.} =
  ## Uses bounded full-span top-N candidates and daily event-date buckets. Results
  ## are conservative rather than an exact historical replay.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests/backtests", body)
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsBacktestsBacktestId*(client: CloudflareClient,
                                                                                          accountId: string,
                                                                                          backtestId: string): Future[AsyncResponse] {.async.} =
  ## Returns a previously completed account-interest backtest by ID. The backtest
  ## must belong to this account.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests/backtests/{backtestId}")
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsEvaluations*(client: CloudflareClient,
                                                                                   accountId: string,
                                                                                   body: PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsEvaluationsRequest): Future[AsyncResponse] {.async.} =
  ## Compares the trailing event-date window with the preceding window. Results are
  ## precision-gated to enabled account interests. Late ingestion can cause an older
  ## event to appear in a later evaluation, so results describe changes in
  ## event-dated intelligence rather than exact adversary-activity timing.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests/evaluations", body)
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsEvaluationsEvaluationId*(client: CloudflareClient,
                                                                                              accountId: string,
                                                                                              evaluationId: string): Future[AsyncResponse] {.async.} =
  ## Returns a previously completed live account-interest evaluation by ID. The
  ## evaluation must belong to this account.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests/evaluations/{evaluationId}")
  return res

proc deleteAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsInterestId*(client: CloudflareClient,
                                                                                    accountId: string,
                                                                                    interestId: string): Future[AsyncResponse] {.async.} =
  ## Deletes a structured account interest so later Priority Intelligence Option 2
  ## evaluations no longer include it.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests/{interestId}")
  return res

proc patchAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsInterestId*(client: CloudflareClient,
                                                                                   accountId: string,
                                                                                   interestId: string,
                                                                                   body: PatchAccountsAccountIdCloudforceOneV2PriorityIntelligenceInterestsInterestIdRequest): Future[AsyncResponse] {.async.} =
  ## Updates a structured account interest used by Priority Intelligence Option 2
  ## evaluations. Changing the value re-resolves the interest against the current
  ## catalog.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/interests/{interestId}", body)
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceMatchesAggregate*(client: CloudflareClient,
                                                                              accountId: string,
                                                                              aggregateBy: string,
                                                                              limit: int64 = 10,
                                                                              since: string = default(string),
                                                                              triageState: PriorityIntelligenceRequirementTriageStateOption = triageStateNew,
                                                                              includeBackfill: PriorityIntelligenceRequirementIncludeBackfillOption = includeBackfillTrue): Future[GetAccountsAccountIdCloudforceOneV2PriorityIntelligenceMatchesAggregateResponse] {.async.} =
  ## Returns each active PIR's match counts, with the same fields and filters as a
  ## single PIR's aggregate, and the number of distinct values of each field across
  ## all of them, each value counted once. Counts are not summed across PIRs: an
  ## event can match several PIRs. Drafts are left out; PIRs the matcher paused are
  ## included. A PIR whose matches cannot be counted is returned with `error` and
  ## left out of `combined`. Requires the Threat Events entitlement.

  var q = initOrderedTable[string, string]()
  q["aggregate_by"] = $aggregateBy
  q["limit"] = $limit
  q["since"] = $since
  q["triage_state"] = $triageState
  q["include_backfill"] = $includeBackfill
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/matches/aggregate", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2PriorityIntelligenceMatchesAggregateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceProfile*(client: CloudflareClient,
                                                                     accountId: string): Future[AsyncResponse] {.async.} =
  ## Returns the account's organization profile, which all of its Priority
  ## Intelligence Requirements share to judge how relevant intelligence is to the
  ## organization. `result` is null when the account has no profile.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/profile")
  return res

proc putAccountsAccountIdCloudforceOneV2PriorityIntelligenceProfile*(client: CloudflareClient,
                                                                     accountId: string): Future[AsyncResponse] {.async.} =
  ## Creates or replaces the account's organization profile: who the organization is,
  ## such as its name, brands, domains, sector, regions, key systems and suppliers.
  ## All of the account's Priority Intelligence Requirements share it. An account has
  ## at most one profile, and it does not count against the PIR quota. Send
  ## structured `organization` facts, which structured PIRs inherit and from which
  ## the profile text is generated, or free `profile` text. `revision` must match the
  ## stored profile's, or 0 when there is none; it is required with `organization`.
  ## Free `profile` text cannot replace structured facts; delete the profile first to
  ## switch back.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/profile", body)
  return res

proc deleteAccountsAccountIdCloudforceOneV2PriorityIntelligenceProfile*(client: CloudflareClient,
                                                                        accountId: string): Future[AsyncResponse] {.async.} =
  ## Deletes the account's organization profile. Succeeds when the account has no
  ## profile.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/profile")
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligenceQuota*(client: CloudflareClient,
                                                                    accountId: string): Future[AsyncResponse] {.async.} =
  ## Returns the account's PIR quota. `quota` and `remaining` count active PIRs
  ## against the entitlement limit; moving a PIR to draft or deleting it frees its
  ## slot. `total_quota` and `total_remaining` count every PIR, drafts included,
  ## against five times the limit. Anniversary dates are informational.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/quota")
  return res

proc postAccountsAccountIdCloudforceOneV2PriorityIntelligenceResolve*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      body: PostAccountsAccountIdCloudforceOneV2PriorityIntelligenceResolveRequest): Future[AsyncResponse] {.async.} =
  ## Returns the requirement and event query that saving `definition` would generate,
  ## using the account's current organization profile and topic. `resolved.issues`
  ## lists problems that would block saving, and `resolved.notices` inputs that would
  ## be ignored. The query is compiled for `resolved.event_source`, `operational`
  ## unless `definition.event_source` is `analytics`: search only datasets of that
  ## kind. Analytics events have no tags, so their CVEs are matched in event text.
  ## Search events with `resolved.event_plan.branches`: a beta value for running
  ## searches, not a stable contract, which changes whenever a topic's event rules
  ## change. Show `resolved.event_plan.rules[].explanation` to explain matches. Send
  ## `resolved.based_on` with the save so it fails with 409 if the profile or topic
  ## changes in between. Nothing is saved, and no model is called.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/resolve", body)
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligenceTopics*(client: CloudflareClient,
                                                                    accountId: string): Future[GetAccountsAccountIdCloudforceOneV2PriorityIntelligenceTopicsResponse] {.async.} =
  ## Returns the managed topics a structured PIR can follow, with their family,
  ## default question, relevance criteria, suggested actors and event rules.
  ## Suggested actors the account cannot see are left out. Topics change centrally;
  ## PIRs follow a topic's defaults wherever the customer has not changed them. Also
  ## returns `topic_families`, the picker's groups in display order, and
  ## `organization_types` for the organization profile form.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/topics")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2PriorityIntelligenceTopicsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityId*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        priorityId: string): Future[AsyncResponse] {.async.} =
  ## Returns a single Priority Intelligence Requirement for the authenticated
  ## account. For a structured PIR, `resolved` has its current generated requirement
  ## and event query, which follow later topic and profile changes.

  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}")
  return res

proc putAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityId*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        priorityId: string,
                                                                        body: PutAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdRequest): Future[AsyncResponse] {.async.} =
  ## Updates a Priority Intelligence Requirement for the authenticated account.
  ## Changing the query increments its version; editing the requirement without
  ## saving a query marks the query stale. Activating a draft needs a free slot in
  ## the active PIR quota; setting `active` on a PIR the matcher paused resumes it
  ## without one. Updates to a structured PIR must send its `revision` and change its
  ## answers through `definition`; its requirement, title and query are generated.
  ## Sending a `definition` and `revision` for a free-form PIR converts it in place:
  ## it keeps its ID, status, labels, priority, TLP and match history, and its query,
  ## dataset scope and notifications are removed, since structured PIRs are not
  ## matched by the PIR matcher and send no notifications. A conversion must not send
  ## a `dataset_scope`.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}", body)
  return res

proc deleteAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityId*(client: CloudflareClient,
                                                                           accountId: string,
                                                                           priorityId: string): Future[AsyncResponse] {.async.} =
  ## Soft-deletes a PIR. The PIR will no longer count against quota.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}")
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatches*(client: CloudflareClient,
                                                                               accountId: string,
                                                                               priorityId: string,
                                                                               cursor: string = default(string),
                                                                               perPage: int64 = 50,
                                                                               triageState: PriorityIntelligenceRequirementTriageStateOption = triageStateNew): Future[AsyncResponse] {.async.} =
  ## Returns the events matched by the PIR's query, newest match first. Each item has
  ## the Event List event fields plus the match fields. Only datasets the account can
  ## read now are included, and deleted events are left out, so a page can hold fewer
  ## items than `per_page` while `result_info.cursor` is still set. `backfill`
  ## matches came from the 30 days before the PIR was activated or its query changed
  ## and are never notified. `delivered` matches were included in a digest that the
  ## notification service accepted; who receives it depends on the account's
  ## notification policies for the PIR. Requires the Threat Events entitlement.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  q["per_page"] = $perPage
  q["triage_state"] = $triageState
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}/matches", q)
  return res

proc patchAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatches*(client: CloudflareClient,
                                                                                 accountId: string,
                                                                                 priorityId: string,
                                                                                 body: PatchAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesRequest): Future[AsyncResponse] {.async.} =
  ## Sets `triage_state` (`new`, `relevant`, or `not_relevant`) on up to 100 matches.
  ## Matches that do not exist, or are in datasets the account can no longer read,
  ## are returned in `not_found`. Setting `new` clears `triaged_at` and `triaged_by`.
  ## Requires the Threat Events entitlement.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}/matches", body)
  return res

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesAggregate*(client: CloudflareClient,
                                                                                        accountId: string,
                                                                                        priorityId: string,
                                                                                        aggregateBy: string,
                                                                                        limit: int64 = 10,
                                                                                        since: string = default(string),
                                                                                        triageState: PriorityIntelligenceRequirementTriageStateOption = triageStateNew,
                                                                                        includeBackfill: PriorityIntelligenceRequirementIncludeBackfillOption = includeBackfillTrue): Future[GetAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesAggregateResponse] {.async.} =
  ## Counts the PIR's matches by tag, attacker, attacker country, target industry,
  ## primary indicator, or indicator type: the top values, the number of distinct
  ## values, and the matches without a value. Covers the same matches as the matches
  ## list, in datasets the account can read now. Tags are grouped case-insensitively
  ## and shown with their most common spelling; an event counts once for each of its
  ## tags. `indicator` is the first indicator each event was created with. Field
  ## values are copied when an event matches; matches still being copied are reported
  ## in `matches.pending` and not counted, and matches whose event was already gone
  ## when its fields were copied in `matches.missing`. Counts keep the copied values,
  ## so an event deleted later stays counted. Requires the Threat Events entitlement.

  var q = initOrderedTable[string, string]()
  q["aggregate_by"] = $aggregateBy
  q["limit"] = $limit
  q["since"] = $since
  q["triage_state"] = $triageState
  q["include_backfill"] = $includeBackfill
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}/matches/aggregate", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesAggregateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesSeries*(client: CloudflareClient,
                                                                                     accountId: string,
                                                                                     priorityId: string,
                                                                                     since: string = default(string),
                                                                                     until: string = default(string),
                                                                                     triageState: PriorityIntelligenceRequirementTriageStateOption = triageStateNew,
                                                                                     includeBackfill: PriorityIntelligenceRequirementIncludeBackfillOption = includeBackfillTrue): Future[GetAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesSeriesResponse] {.async.} =
  ## Returns the PIR's matches per UTC day of when each matched event was added to
  ## its dataset, over the same matches as the matches list, in datasets the account
  ## can read now. Every day in the range is listed, including days with no matches.
  ## The range defaults to the last 30 days and is at most 90 days, because matches
  ## are kept for 90 days. Days before the PIR was activated hold only the most
  ## recent backfill matches. Requires the Threat Events entitlement.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["triage_state"] = $triageState
  q["include_backfill"] = $includeBackfill
  let res = await client.httpGET(fmt"/accounts/{accountId}/cloudforce-one/v2/priority-intelligence/{priorityId}/matches/series", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdCloudforceOneV2PriorityIntelligencePriorityIdMatchesSeriesResponse)
  else:
    raise newException(CloudflareClientError, body)
