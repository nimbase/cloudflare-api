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

suite "workers_ai_openai_compatible serialization":
  test "round-trips PostAccountsAccountIdAiV1ChatCompletionsResponse":
    let obj = cloudflare.PostAccountsAccountIdAiV1ChatCompletionsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdAiV1ChatCompletionsResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdAiV1EmbeddingsResponse":
    let obj = cloudflare.PostAccountsAccountIdAiV1EmbeddingsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdAiV1EmbeddingsResponse)) == openjson.toJson(obj)

  test "round-trips PostAccountsAccountIdAiV1ResponsesResponse":
    let obj = cloudflare.PostAccountsAccountIdAiV1ResponsesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdAiV1ResponsesResponse)) == openjson.toJson(obj)

suite "workers_ai_openai_compatible endpoints":
  test "module has no sampleable endpoints":
    check true

