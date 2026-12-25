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

suite "access_identity_provider_diagnostics serialization":
  test "round-trips AccessApiResponseCommonFailure":
    let obj = newAccessApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AccessApiResponseCommonFailure)) == openjson.toJson(obj)

  test "round-trips AccessApiResponseCommon":
    let obj = newAccessApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AccessApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips AccessSession":
    let obj = newAccessSession()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.AccessSession)) == openjson.toJson(obj)

suite "access_identity_provider_diagnostics endpoints":
  test "module has no sampleable endpoints":
    check true

