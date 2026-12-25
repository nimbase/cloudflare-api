# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types

type
  OrganizationPolicieStatusOption* = enum
    statusConfigured = "configured"
    statusApplying = "applying"
    statusExcluded = "excluded"
    statusRemoving = "removing"
    statusUnknown = "unknown"


proc getOrganizationsOrganizationIdPolicies*(client: CloudflareClient,
                                             organizationId: types.OrganizationPoliciesIdentifier): Future[types.OrganizationPoliciesPolicyCollectionResponse] {.async.} =
  ## Lists the fully mounted policy types for the selected organization, including
  ## local and inherited state without exposing Account coverage. When the selected
  ## Org moved after storing a local policy, that policy is listed read-only with its
  ## local_state and source self (its own retained row, not an active manager), so
  ## the owner can clean it up, also when an active ancestor is on the new path; the
  ## ancestor is not shown. A moved Disabled policy under an active ancestor is
  ## listed as a Disabled local_state under the inherited policy, and a moved
  ## ancestor's Disabled row is ignored. The collection carries no revision; read it
  ## from the policy detail. Other ambiguous policy state, including a moved ancestor
  ## row that is still active, returns 503.

  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesPolicyCollectionResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdPoliciesDefaultDeny*(client: CloudflareClient,
                                                        organizationId: types.OrganizationPoliciesIdentifier): Future[types.OrganizationPoliciesPolicyDetailResponse] {.async.} =
  ## Inherited responses omit the ancestor's Account coverage, revision and progress.
  ## The revision field describes the selected Org's local policy, or zero when no
  ## local policy exists. When the selected Org moved after storing its local policy,
  ## the response is read-only with blocked_reason organization_path_changed: it
  ## keeps the local state and revision for cleanup (disable or exclusion DELETE) and
  ## omits coverage and progress, also when an active ancestor is on the new path.
  ## Once the moved local policy is disabled under an active ancestor, the response
  ## is inherited from that ancestor with blocked_reason overlapping_policy.

  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies/default-deny")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesPolicyDetailResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putOrganizationsOrganizationIdPoliciesDefaultDeny*(client: CloudflareClient,
                                                        organizationId: types.OrganizationPoliciesIdentifier): Future[types.OrganizationPoliciesPolicyUpdateResponse] {.async.} =
  ## Accept desired intent, not proof of Account application or edge protection. Only
  ## a validated enabled:true request consults the selected-Org enable Gate. The JSON
  ## request body is limited to 65,536 bytes (64 KiB) on the wire, including
  ## whitespace and escape sequences; exceeding that limit returns HTTP 413
  ## independently of the 1,000 initial-exclusion limit.

  let res = await client.httpPUT(fmt"/organizations/{organizationId}/policies/default-deny", body)
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.OrganizationPoliciesPolicyUpdateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdPoliciesDefaultDenyAccounts*(client: CloudflareClient,
                                                                organizationId: types.OrganizationPoliciesIdentifier,
                                                                status: OrganizationPolicieStatusOption = statusConfigured,
                                                                search: string = default(string),
                                                                hasIssue: bool = default(bool),
                                                                pageSize: int64 = 100,
                                                                pageToken: string = default(string)): Future[types.OrganizationPoliciesAccountsPageResponse] {.async.} =
  ## Owner-only, selected-Org Account monitoring. has_issue filters current recorded
  ## issues, not complete failure or health coverage. Failed status and error_code
  ## filtering are unavailable. Search uses PostgreSQL lower(), not full Unicode case
  ## folding. Refresh to see new matches behind a cursor.

  var q = initOrderedTable[string, string]()
  q["status"] = $status
  q["search"] = $search
  q["has_issue"] = $hasIssue
  q["page_size"] = $pageSize
  q["page_token"] = $pageToken
  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies/default-deny/accounts", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesAccountsPageResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdPoliciesDefaultDenyExclusions*(client: CloudflareClient,
                                                                  organizationId: types.OrganizationPoliciesIdentifier,
                                                                  pageSize: int64 = 100,
                                                                  pageToken: string = default(string)): Future[types.OrganizationPoliciesExclusionsPageResponse] {.async.} =
  ## Pages exclusions stored at the selected owning organization, including moved-out
  ## Accounts marked in_scope:false, from a fresh completed scope.

  var q = initOrderedTable[string, string]()
  q["page_size"] = $pageSize
  q["page_token"] = $pageToken
  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies/default-deny/exclusions", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesExclusionsPageResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putOrganizationsOrganizationIdPoliciesDefaultDenyExclusionsExcludedAccountId*(client: CloudflareClient): Future[types.OrganizationPoliciesExclusionWriteResponse] {.async.} =
  ## Adds an idempotent whole-Account exclusion within the selected policy's subtree.
  ## A later exclusion releases only the matching lock asynchronously.

  let res = await client.httpPUT("/organizations/{organization_id}/policies/default-deny/exclusions/{excluded_account_id}")
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.OrganizationPoliciesExclusionWriteResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteOrganizationsOrganizationIdPoliciesDefaultDenyExclusionsExcludedAccountId*(client: CloudflareClient): Future[types.OrganizationPoliciesExclusionWriteResponse] {.async.} =
  ## Removes the stored whole-Account exclusion. An included Account may be reapplied
  ## during reconciliation without turning its Access setting Off.

  let res = await client.httpDELETE("/organizations/{organization_id}/policies/default-deny/exclusions/{excluded_account_id}")
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.OrganizationPoliciesExclusionWriteResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdPoliciesEnforceTwofactor*(client: CloudflareClient,
                                                             organizationId: types.OrganizationPoliciesIdentifier): Future[types.OrganizationPoliciesPolicyDetailResponse] {.async.} =
  ## Only a root organization can own this policy. A Sub-Org reads an inherited
  ## read-only summary without the root's Account coverage, revision or progress, or
  ## blocked_reason root_organization_required when no root policy is active. The
  ## revision field describes the selected Org's local policy, or zero when no local
  ## policy exists. When the owner is no longer a root, the response is read-only
  ## with blocked_reason organization_path_changed: it keeps the local state and
  ## revision for cleanup (disable or exclusion DELETE) and omits coverage and
  ## progress, also when the new root has an active policy. Once the moved local
  ## policy is disabled under an active root policy, the response is inherited from
  ## that root with blocked_reason overlapping_policy.

  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies/enforce-twofactor")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesPolicyDetailResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putOrganizationsOrganizationIdPoliciesEnforceTwofactor*(client: CloudflareClient,
                                                             organizationId: types.OrganizationPoliciesIdentifier): Future[types.OrganizationPoliciesPolicyUpdateResponse] {.async.} =
  ## Accept desired intent, not proof that any Account requires two-factor
  ## authentication yet. Only a root organization can enable this policy; a Sub-Org
  ## enable returns 409 (2015). Only a validated enabled:true request consults the
  ## selected-Org enable Gate. Disable releases this policy's locks without changing
  ## any Account's current 2FA value. The JSON request body is limited to 65,536
  ## bytes (64 KiB) on the wire, including whitespace and escape sequences; exceeding
  ## that limit returns HTTP 413 independently of the 1,000 initial-exclusion limit.

  let res = await client.httpPUT(fmt"/organizations/{organizationId}/policies/enforce-twofactor", body)
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.OrganizationPoliciesPolicyUpdateResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdPoliciesEnforceTwofactorAccounts*(client: CloudflareClient,
                                                                     organizationId: types.OrganizationPoliciesIdentifier,
                                                                     status: OrganizationPolicieStatusOption = statusConfigured,
                                                                     search: string = default(string),
                                                                     hasIssue: bool = default(bool),
                                                                     pageSize: int64 = 100,
                                                                     pageToken: string = default(string)): Future[types.OrganizationPoliciesAccountsPageResponse] {.async.} =
  ## Owner-only, selected-Org Account monitoring. has_issue filters current recorded
  ## issues, not complete failure or health coverage. Failed status and error_code
  ## filtering are unavailable. Search uses PostgreSQL lower(), not full Unicode case
  ## folding. Refresh to see new matches behind a cursor.

  var q = initOrderedTable[string, string]()
  q["status"] = $status
  q["search"] = $search
  q["has_issue"] = $hasIssue
  q["page_size"] = $pageSize
  q["page_token"] = $pageToken
  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies/enforce-twofactor/accounts", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesAccountsPageResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdPoliciesEnforceTwofactorExclusions*(client: CloudflareClient,
                                                                       organizationId: types.OrganizationPoliciesIdentifier,
                                                                       pageSize: int64 = 100,
                                                                       pageToken: string = default(string)): Future[types.OrganizationPoliciesExclusionsPageResponse] {.async.} =
  ## Pages exclusions stored at the selected owning root organization, including
  ## moved-out Accounts marked in_scope:false, from a fresh completed scope.

  var q = initOrderedTable[string, string]()
  q["page_size"] = $pageSize
  q["page_token"] = $pageToken
  let res = await client.httpGET(fmt"/organizations/{organizationId}/policies/enforce-twofactor/exclusions", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.OrganizationPoliciesExclusionsPageResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putOrganizationsOrganizationIdPoliciesEnforceTwofactorExclusionsExcludedAccountId*(client: CloudflareClient): Future[types.OrganizationPoliciesExclusionWriteResponse] {.async.} =
  ## Adds an idempotent whole-Account exclusion within the root policy's tree. A
  ## later exclusion releases only this policy's lock asynchronously, without
  ## changing the Account's current 2FA value.

  let res = await client.httpPUT("/organizations/{organization_id}/policies/enforce-twofactor/exclusions/{excluded_account_id}")
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.OrganizationPoliciesExclusionWriteResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteOrganizationsOrganizationIdPoliciesEnforceTwofactorExclusionsExcludedAccountId*(client: CloudflareClient): Future[types.OrganizationPoliciesExclusionWriteResponse] {.async.} =
  ## Removes the stored whole-Account exclusion. While the policy is enabled,
  ## reconciliation can then require two-factor authentication on the Account.

  let res = await client.httpDELETE("/organizations/{organization_id}/policies/enforce-twofactor/exclusions/{excluded_account_id}")
  let body = await res.body
  case res.code
  of Http202:
    result = fromJson(body, types.OrganizationPoliciesExclusionWriteResponse)
  else:
    raise newException(CloudflareClientError, body)
