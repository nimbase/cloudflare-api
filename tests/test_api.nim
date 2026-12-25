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

suite "api serialization":
  test "round-trips DomainConnectHttpError":
    let obj = newDomainConnectHttpError()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.DomainConnectHttpError)) == openjson.toJson(obj)

suite "api endpoints":
  test "GET /dns/domainconnect/v2/domainTemplates/providers/{provider}/services/{service}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getDnsDomainconnectV2DomainTemplatesProvidersProviderServicesService("test", "test", "test")

  test "GET /dns/domainconnect/v2/{domain}/settings":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getDnsDomainconnectV2DomainSettings("test")

