# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types


proc postAccountsAccountIdDataSecurityPostureActionsJobs*(client: CloudflareClient,
                                                          accountId: string,
                                                          body: types.PostureAssetRemediationJobsCreateRequest): Future[types.PostureCreateAssetRemediationJobsResponse] {.async.} =
  ## Create one or more asset-based remediation jobs per asset.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/data-security/posture/actions/jobs", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PostureCreateAssetRemediationJobsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdDataSecurityPostureAssetSchemasAssetClassActionTypes*(client: CloudflareClient,
                                                                               accountId: string,
                                                                               assetClass: AssetClass,
                                                                               cursor: string = default(string),
                                                                               perPage: int64 = default(int64)): Future[types.PostureAssetActionTypePaginatedListResponse] {.async.} =
  ## Lists the actions that can be run on assets of the given asset class, ordered by
  ## display name.
  ## Actions behind a feature gate the account does not hold are not returned.
  ## Results are paginated with a cursor; pass `result_info.cursor` from a response
  ## as `cursor` to get the next page.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/data-security/posture/asset_schemas/{assetClass}/action_types", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.PostureAssetActionTypePaginatedListResponse)
  else:
    raise newException(CloudflareClientError, body)
