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
  PostAccountsAccountIdPagesProjectsRequest = object
    build_config: Option[JsonNode]
    deployment_configs: Option[JsonNode]
    name: string
    production_branch: string
    source: Option[JsonNode]
  PatchAccountsAccountIdPagesProjectsProjectNameRequest = object
    build_config: Option[JsonNode]
    deployment_configs: Option[JsonNode]
    name: Option[string]
    production_branch: Option[string]
    source: Option[JsonNode]

proc getAccountsAccountIdPagesProjects*(client: CloudflareClient,
                                        accountId: types.PagesIdentifier,
                                        page: int64 = 1, perPage: int64 = 10): Future[JsonNode] {.async.} =
  ## List the Cloudflare Pages projects in an account.

  var q = initOrderedTable[string, string]()
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/pages/projects", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdPagesProjects*(client: CloudflareClient,
                                         accountId: types.PagesIdentifier,
                                         body: PostAccountsAccountIdPagesProjectsRequest): Future[JsonNode] {.async.} =
  ## Create a Cloudflare Pages project for configuring and deploying a site or
  ## application.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/pages/projects", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPagesProjectsProjectName*(client: CloudflareClient,
                                                   projectName: types.PagesProjectName,
                                                   accountId: types.PagesIdentifier): Future[JsonNode] {.async.} =
  ## Retrieve the configuration and deployment settings for a Cloudflare Pages
  ## project.

  let res = await client.httpGET(fmt"/accounts/{accountId}/pages/projects/{projectName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdPagesProjectsProjectName*(client: CloudflareClient,
                                                      projectName: types.PagesProjectName,
                                                      accountId: types.PagesIdentifier): Future[JsonNode] {.async.} =
  ## Permanently delete a Cloudflare Pages project and its deployments.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/pages/projects/{projectName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdPagesProjectsProjectName*(client: CloudflareClient,
                                                     projectName: types.PagesProjectName,
                                                     accountId: types.PagesIdentifier,
                                                     body: PatchAccountsAccountIdPagesProjectsProjectNameRequest): Future[JsonNode] {.async.} =
  ## Update the build, deployment, source, or environment settings for a Cloudflare
  ## Pages project. To delete an environment variable, set its key to `null`.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/pages/projects/{projectName}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdPagesProjectsProjectNameSource*(client: CloudflareClient,
                                                          projectName: types.PagesProjectName,
                                                          accountId: types.PagesIdentifier,
                                                          body: types.PagesSourceConnectRequest): Future[JsonNode] {.async.} =
  ## Connect a GitHub or GitLab repository to a Cloudflare Pages project to enable
  ## Git-based deployments.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/pages/projects/{projectName}/source", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdPagesProjectsProjectNameSource*(client: CloudflareClient,
                                                            projectName: types.PagesProjectName,
                                                            accountId: types.PagesIdentifier): Future[JsonNode] {.async.} =
  ## Disconnect the Git repository from a Cloudflare Pages project to stop Git-based
  ## deployments.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/pages/projects/{projectName}/source")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdPagesProjectsProjectNameUploadToken*(client: CloudflareClient,
                                                              projectName: types.PagesProjectName,
                                                              accountId: types.PagesIdentifier): Future[JsonNode] {.async.} =
  ## Get a short-lived token for Pages Direct Upload asset operations. Use it to
  ## authenticate
  ## `POST /pages/assets/check-missing`, `POST /pages/assets/upload`, and `POST
  ## /pages/assets/upsert-hashes`.
  ## Use the same asset IDs in these requests and in the deployment `manifest`.

  let res = await client.httpGET(fmt"/accounts/{accountId}/pages/projects/{projectName}/upload-token")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
