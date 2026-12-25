# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types


proc getAccountsAccountIdAccessLogsIdpDiagnostics*(client: CloudflareClient,
                                                   accountId: types.AccessIdentifier,
                                                   idpId: string = default(string),
                                                   rayId: string = default(string),
                                                   userEmail: string = default(string),
                                                   env: types.AccessEnvironment = default(types.AccessEnvironment),
                                                   outcome: types.AccessOutcome = default(types.AccessOutcome),
                                                   since: JsonNode = default(JsonNode),
                                                   page: int64 = 1,
                                                   perPage: int64 = 20): Future[JsonNode] {.async.} =
  ## Lists captured authentication attempts from the last 30 days, newest first.
  ## Requires permission to list identity providers in this account. Results include
  ## only providers the caller can read. All supplied filters must match.
  ## The public endpoint does not support protocol filtering or return the protocol.
  ## It rejects the `until` parameter.

  var q = initOrderedTable[string, string]()
  q["idp_id"] = $idpId
  q["ray_id"] = $rayId
  q["user_email"] = $userEmail
  q["env"] = $env
  q["outcome"] = $outcome
  q["since"] = $since
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/access/logs/idp_diagnostics", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
