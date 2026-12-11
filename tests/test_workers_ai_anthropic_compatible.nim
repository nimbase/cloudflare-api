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

suite "workers_ai_anthropic_compatible serialization":
  test "round-trips PostAccountsAccountIdAiV1MessagesResponse":
    let obj = cloudflare.PostAccountsAccountIdAiV1MessagesResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostAccountsAccountIdAiV1MessagesResponse)) == openjson.toJson(obj)

suite "workers_ai_anthropic_compatible endpoints":
  test "module has no sampleable endpoints":
    check true

