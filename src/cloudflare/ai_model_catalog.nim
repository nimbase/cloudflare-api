# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient

type
  AiModelCatalogOrderByOption* = enum
    orderByName = "name"
    orderByCreatedAt = "created_at"

  AiModelCatalogOrderByDirectionOption* = enum
    orderByDirectionAsc = "asc"
    orderByDirectionDesc = "desc"


proc getAccountsAccountIdAiModels*(client: CloudflareClient, accountId: string,
                                   search: string = default(string),
                                   author: string = default(string),
                                   modality: string = default(string),
                                   task: string = default(string),
                                   providerId: string = default(string),
                                   tags: string = default(string),
                                   orderBy: AiModelCatalogOrderByOption = orderByName,
                                   orderByDirection: AiModelCatalogOrderByDirectionOption = orderByDirectionAsc,
                                   page: int64 = 1, perPage: int64 = 20,
                                   examples: bool = false): Future[JsonNode] {.async.} =
  ## Lists public models. Prices may reflect this account's catalog discounts.
  ## Examples are omitted unless examples=true is supplied.

  var q = initOrderedTable[string, string]()
  q["search"] = $search
  q["author"] = $author
  q["modality"] = $modality
  q["task"] = $task
  q["provider_id"] = $providerId
  q["tags"] = $tags
  q["order_by"] = $orderBy
  q["order_by_direction"] = $orderByDirection
  q["page"] = $page
  q["per_page"] = $perPage
  q["examples"] = $examples
  let res = await client.httpGET(fmt"/accounts/{accountId}/ai/models", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiModelsCfAuthorName*(client: CloudflareClient,
                                               accountId: string, author: string,
                                               name: string): Future[JsonNode] {.async.} =
  ## Gets one published Workers AI model whose ID has the form @cf/author/name, such
  ## as @cf/aisingapore/gemma-sea-lion-v4-27b-it, including its examples and its
  ## input/output schema when available.

  let res = await client.httpGET(fmt"/accounts/{accountId}/ai/models/@cf/{author}/{name}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiModelsCfAuthorNameSchema*(client: CloudflareClient,
                                                     accountId: string,
                                                     author: string,
                                                     name: string): Future[JsonNode] {.async.} =
  ## Gets the input and output JSON Schemas for a published Workers AI model whose ID
  ## has the form @cf/author/name. Returns 404 when the model has no published
  ## schema, such as a catalog-only Workers AI listing without an imported schema.

  let res = await client.httpGET(fmt"/accounts/{accountId}/ai/models/@cf/{author}/{name}/schema")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiModelsAuthorName*(client: CloudflareClient,
                                             accountId: string, author: string,
                                             name: string): Future[JsonNode] {.async.} =
  ## Gets one published model whose ID has the form author/name, such as
  ## google/gemini-2.5-flash, including its examples and its input/output schema when
  ## available.

  let res = await client.httpGET(fmt"/accounts/{accountId}/ai/models/{author}/{name}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdAiModelsAuthorNameSchema*(client: CloudflareClient,
                                                   accountId: string,
                                                   author: string, name: string): Future[JsonNode] {.async.} =
  ## Gets the input and output JSON Schemas for a published model whose ID has the
  ## form author/name. Returns 404 when the model has no published schema, such as a
  ## catalog-only Workers AI listing without an imported schema.

  let res = await client.httpGET(fmt"/accounts/{accountId}/ai/models/{author}/{name}/schema")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAiCatalogModels*(client: CloudflareClient,
                         search: string = default(string),
                         author: string = default(string),
                         modality: string = default(string),
                         task: string = default(string),
                         providerId: string = default(string),
                         tags: string = default(string),
                         orderBy: AiModelCatalogOrderByOption = orderByName,
                         orderByDirection: AiModelCatalogOrderByDirectionOption = orderByDirectionAsc,
                         page: int64 = 1, perPage: int64 = 20,
                         examples: bool = false): Future[JsonNode] {.async.} =
  ## Lists published, non-private models without an account. Prices are
  ## account-independent. Examples are omitted unless examples=true is supplied.

  var q = initOrderedTable[string, string]()
  q["search"] = $search
  q["author"] = $author
  q["modality"] = $modality
  q["task"] = $task
  q["provider_id"] = $providerId
  q["tags"] = $tags
  q["order_by"] = $orderBy
  q["order_by_direction"] = $orderByDirection
  q["page"] = $page
  q["per_page"] = $perPage
  q["examples"] = $examples
  let res = await client.httpGET("/ai/catalog/models", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAiCatalogModelsCfAuthorName*(client: CloudflareClient, author: string,
                                     name: string): Future[JsonNode] {.async.} =
  ## Gets one published Workers AI model whose ID has the form @cf/author/name, such
  ## as @cf/aisingapore/gemma-sea-lion-v4-27b-it, including its examples and its
  ## input/output schema when available.

  let res = await client.httpGET(fmt"/ai/catalog/models/@cf/{author}/{name}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAiCatalogModelsCfAuthorNameSchema*(client: CloudflareClient,
                                           author: string, name: string): Future[JsonNode] {.async.} =
  ## Gets the input and output JSON Schemas for a published Workers AI model whose ID
  ## has the form @cf/author/name. Returns 404 when the model has no published
  ## schema, such as a catalog-only Workers AI listing without an imported schema.

  let res = await client.httpGET(fmt"/ai/catalog/models/@cf/{author}/{name}/schema")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAiCatalogModelsAuthorName*(client: CloudflareClient, author: string,
                                   name: string): Future[JsonNode] {.async.} =
  ## Gets one published model whose ID has the form author/name, such as
  ## google/gemini-2.5-flash, including its examples and its input/output schema when
  ## available.

  let res = await client.httpGET(fmt"/ai/catalog/models/{author}/{name}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAiCatalogModelsAuthorNameSchema*(client: CloudflareClient,
                                         author: string, name: string): Future[JsonNode] {.async.} =
  ## Gets the input and output JSON Schemas for a published model whose ID has the
  ## form author/name. Returns 404 when the model has no published schema, such as a
  ## catalog-only Workers AI listing without an imported schema.

  let res = await client.httpGET(fmt"/ai/catalog/models/{author}/{name}/schema")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)
