# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[asyncdispatch]
import unittest
import pkg/openparser/json as openjson
import cloudflare
import ./common

suite "ai_model_catalog serialization":
  test "round-trips AiModelCatalogFailure":
    let obj = newAiModelCatalogFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AiModelCatalogFailure)) == openjson.toJson(obj)

  test "round-trips AiModelCatalogSuccess":
    let obj = newAiModelCatalogSuccess()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AiModelCatalogSuccess)) == openjson.toJson(obj)

  test "round-trips AiModelCatalogModel":
    let obj = newAiModelCatalogModel()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AiModelCatalogModel)) == openjson.toJson(obj)

  test "round-trips AiModelCatalogCatalogModelDetail":
    let obj = newAiModelCatalogCatalogModelDetail()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AiModelCatalogCatalogModelDetail)) == openjson.toJson(obj)

  test "round-trips AiModelCatalogInputOutputSchema":
    let obj = newAiModelCatalogInputOutputSchema()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AiModelCatalogInputOutputSchema)) == openjson.toJson(obj)

  test "round-trips AiModelCatalogResultInfo":
    let obj = newAiModelCatalogResultInfo()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AiModelCatalogResultInfo)) == openjson.toJson(obj)

suite "ai_model_catalog endpoints":
  test "GET /accounts/{account_id}/ai/models":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiModels("test", "test", "test", "test", "test", "test", "test", orderByName, orderByDirectionAsc, 1, 1, true)

  test "GET /accounts/{account_id}/ai/models/@cf/{author}/{name}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiModelsCfAuthorName("test", "test", "test")

  test "GET /accounts/{account_id}/ai/models/@cf/{author}/{name}/schema":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiModelsCfAuthorNameSchema("test", "test", "test")

  test "GET /accounts/{account_id}/ai/models/{author}/{name}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiModelsAuthorName("test", "test", "test")

  test "GET /accounts/{account_id}/ai/models/{author}/{name}/schema":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdAiModelsAuthorNameSchema("test", "test", "test")

  test "GET /ai/catalog/models":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAiCatalogModels("test", "test", "test", "test", "test", "test", orderByName, orderByDirectionAsc, 1, 1, true)

  test "GET /ai/catalog/models/@cf/{author}/{name}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAiCatalogModelsCfAuthorName("test", "test")

  test "GET /ai/catalog/models/@cf/{author}/{name}/schema":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAiCatalogModelsCfAuthorNameSchema("test", "test")

  test "GET /ai/catalog/models/{author}/{name}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAiCatalogModelsAuthorName("test", "test")

  test "GET /ai/catalog/models/{author}/{name}/schema":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAiCatalogModelsAuthorNameSchema("test", "test")

