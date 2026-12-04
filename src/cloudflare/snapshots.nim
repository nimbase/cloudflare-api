# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdContainersSnapshots*(client: CloudflareClient,
                                              applicationId: string = default(string),
                                              perPage: int64 = default(int64),
                                              pageToken: string = default(string),
                                              jurisdiction: types.CcSnapshotRegistryJurisdiction = default(types.CcSnapshotRegistryJurisdiction)): Future[JsonNode] {.async.} =
  ## Lists the account's snapshots in a managed registry, by application and newest
  ## first within each. A new snapshot can take up to a minute to appear, and a
  ## deleted one to disappear.

  var q = initOrderedTable[string, string]()
  q["application_id"] = $applicationId
  q["per_page"] = $perPage
  q["page_token"] = $pageToken
  q["jurisdiction"] = $jurisdiction
  let res = await client.httpGET("/accounts/{account_id}/containers/snapshots", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdContainersSnapshotsSnapshotId*(client: CloudflareClient,
                                                        snapshotId: types.CcSnapshotID,
                                                        jurisdiction: types.CcSnapshotRegistryJurisdiction = default(types.CcSnapshotRegistryJurisdiction)): Future[JsonNode] {.async.} =
  ## Returns a snapshot from the managed registry it was saved in.

  var q = initOrderedTable[string, string]()
  q["jurisdiction"] = $jurisdiction
  let res = await client.httpGET(fmt"/accounts/{account_id}/containers/snapshots/{snapshotId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdContainersSnapshotsSnapshotId*(client: CloudflareClient,
                                                           snapshotId: types.CcSnapshotID,
                                                           jurisdiction: types.CcSnapshotRegistryJurisdiction = default(types.CcSnapshotRegistryJurisdiction)): Future[JsonNode] {.async.} =
  ## Deletes a snapshot and its data from the managed registry it was saved in.
  ## Some snapshots can't be deleted while other snapshots are built on them,
  ## and no snapshot can be deleted while a container lazy loads it.
  ## A large snapshot may take longer than one request to delete. The request
  ## then answers 202 and the deletion continues on its own; repeating the
  ## request reports its progress and can speed it up. A 404 after a 202
  ## means the deletion finished.

  var q = initOrderedTable[string, string]()
  q["jurisdiction"] = $jurisdiction
  let res = await client.httpDELETE(fmt"/accounts/{account_id}/containers/snapshots/{snapshotId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
