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
  GetAccountsAccountIdObservabilityConfigResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdObservabilityConfigDatasetsDatasetResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PutAccountsAccountIdObservabilityConfigDatasetsDatasetRequest = object
    config: Option[JsonNode]
    enabled: bool
    head_sampling_rate: Option[float64]
    overrides: Option[seq[JsonNode]]
    send_to: seq[JsonNode]
  PutAccountsAccountIdObservabilityConfigDatasetsDatasetResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  DeleteAccountsAccountIdObservabilityConfigDatasetsDatasetResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdObservabilityConfigEffectiveResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdObservabilityDatasetsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetAccountsAccountIdObservabilityUsageLimitResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: types.WorkersObservabilityUsageLimit
    success: bool
  GetZonesZoneIdObservabilityTracingRulesResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PutZonesZoneIdObservabilityTracingRulesRequest = object
    rules: seq[JsonNode]
  PutZonesZoneIdObservabilityTracingRulesResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  DeleteZonesZoneIdObservabilityTracingRulesResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  GetZonesZoneIdObservabilityTracingSettingsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  DeleteZonesZoneIdObservabilityTracingSettingsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool
  PatchZonesZoneIdObservabilityTracingSettingsRequest = object
    destinations: Option[seq[string]]
    enabled: Option[bool]
    forward_context: Option[bool]
    persist: Option[bool]
    propagation_policy: Option[string]
    sampling_ratio: Option[float64]
  PatchZonesZoneIdObservabilityTracingSettingsResponse* = object
    errors: seq[JsonNode]
    messages: seq[JsonNode]
    result: JsonNode
    success: bool

proc getAccountsAccountIdObservabilityConfig*(client: CloudflareClient,
                                              accountId: types.WorkersObservabilityIdentifier): Future[GetAccountsAccountIdObservabilityConfigResponse] {.async.} =
  ## Get every dataset's observability config.

  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/config")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityConfigResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityConfigDatasetsDataset*(client: CloudflareClient,
                                                             accountId: types.WorkersObservabilityIdentifier,
                                                             dataset: string): Future[GetAccountsAccountIdObservabilityConfigDatasetsDatasetResponse] {.async.} =
  ## Get one dataset's observability config.

  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/config/datasets/{dataset}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityConfigDatasetsDatasetResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdObservabilityConfigDatasetsDataset*(client: CloudflareClient,
                                                             accountId: types.WorkersObservabilityIdentifier,
                                                             dataset: string,
                                                             body: PutAccountsAccountIdObservabilityConfigDatasetsDatasetRequest): Future[PutAccountsAccountIdObservabilityConfigDatasetsDatasetResponse] {.async.} =
  ## Create or replace one dataset's observability config.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/observability/config/datasets/{dataset}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdObservabilityConfigDatasetsDatasetResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdObservabilityConfigDatasetsDataset*(client: CloudflareClient,
                                                                accountId: types.WorkersObservabilityIdentifier,
                                                                dataset: string): Future[DeleteAccountsAccountIdObservabilityConfigDatasetsDatasetResponse] {.async.} =
  ## Remove one dataset's observability config, which turns it off for every
  ## resource.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/observability/config/datasets/{dataset}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdObservabilityConfigDatasetsDatasetResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityConfigEffective*(client: CloudflareClient,
                                                       accountId: types.WorkersObservabilityIdentifier,
                                                       dataset: string,
                                                       resource: string,
                                                       tag: JsonNode = default(JsonNode)): Future[GetAccountsAccountIdObservabilityConfigEffectiveResponse] {.async.} =
  ## Resolve the config that applies to one resource, with where each value came
  ## from.

  var q = initOrderedTable[string, string]()
  q["dataset"] = $dataset
  q["resource"] = $resource
  q["tag"] = $tag
  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/config/effective", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityConfigEffectiveResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityDatasets*(client: CloudflareClient,
                                                accountId: types.WorkersObservabilityIdentifier): Future[GetAccountsAccountIdObservabilityDatasetsResponse] {.async.} =
  ## List the datasets an account can configure, with each dataset's config defaults.

  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/datasets")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityDatasetsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdObservabilityUsageLimit*(client: CloudflareClient,
                                                  accountId: types.WorkersObservabilityIdentifier): Future[GetAccountsAccountIdObservabilityUsageLimitResponse] {.async.} =
  ## Whether Workers Observability is keeping fewer of the account's events, because
  ## it passed its daily limit or for another reason, and what that limit is. Daily
  ## limits reset at 00:00 UTC; paid accounts are brought back in stages over the
  ## following hours.

  let res = await client.httpGET(fmt"/accounts/{accountId}/observability/usage/limit")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdObservabilityUsageLimitResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getZonesZoneIdObservabilityTracingRules*(client: CloudflareClient,
                                              zoneId: string): Future[GetZonesZoneIdObservabilityTracingRulesResponse] {.async.} =
  ## Retrieve the ordered sampling overrides for a zone's managed Cloudflare Traces
  ## ruleset.

  let res = await client.httpGET(fmt"/zones/{zoneId}/observability/tracing/rules")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetZonesZoneIdObservabilityTracingRulesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putZonesZoneIdObservabilityTracingRules*(client: CloudflareClient,
                                              zoneId: string,
                                              body: PutZonesZoneIdObservabilityTracingRulesRequest): Future[PutZonesZoneIdObservabilityTracingRulesResponse] {.async.} =
  ## Replace all sampling overrides in a zone's managed Cloudflare Traces ruleset.
  ## Rules are evaluated in the supplied order.

  let res = await client.httpPUT(fmt"/zones/{zoneId}/observability/tracing/rules", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutZonesZoneIdObservabilityTracingRulesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteZonesZoneIdObservabilityTracingRules*(client: CloudflareClient,
                                                 zoneId: string): Future[DeleteZonesZoneIdObservabilityTracingRulesResponse] {.async.} =
  ## Delete every sampling override from a zone's managed Cloudflare Traces ruleset.

  let res = await client.httpDELETE(fmt"/zones/{zoneId}/observability/tracing/rules")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteZonesZoneIdObservabilityTracingRulesResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getZonesZoneIdObservabilityTracingSettings*(client: CloudflareClient,
                                                 zoneId: string): Future[GetZonesZoneIdObservabilityTracingSettingsResponse] {.async.} =
  ## Retrieve the zone-level Cloudflare Traces settings.

  let res = await client.httpGET(fmt"/zones/{zoneId}/observability/tracing/settings")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetZonesZoneIdObservabilityTracingSettingsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteZonesZoneIdObservabilityTracingSettings*(client: CloudflareClient,
                                                    zoneId: string): Future[DeleteZonesZoneIdObservabilityTracingSettingsResponse] {.async.} =
  ## Reset the zone-level Cloudflare Traces settings to their defaults while
  ## preserving the sampling rules.

  let res = await client.httpDELETE(fmt"/zones/{zoneId}/observability/tracing/settings")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteZonesZoneIdObservabilityTracingSettingsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchZonesZoneIdObservabilityTracingSettings*(client: CloudflareClient,
                                                   zoneId: string,
                                                   body: PatchZonesZoneIdObservabilityTracingSettingsRequest): Future[PatchZonesZoneIdObservabilityTracingSettingsResponse] {.async.} =
  ## Update the zone-level Cloudflare Traces settings.

  let res = await client.httpPATCH(fmt"/zones/{zoneId}/observability/tracing/settings", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PatchZonesZoneIdObservabilityTracingSettingsResponse)
  else:
    raise newException(CloudflareClientError, body)
