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

suite "tenants serialization":
  test "round-trips OrganizationsV4ErrorResponse":
    let obj = newOrganizationsV4ErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsV4ErrorResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationsLegacyAccount":
    let obj = newOrganizationsLegacyAccount()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsLegacyAccount)) == openjson.toJson(obj)

  test "round-trips OrganizationsV4SuccessEnvelope":
    let obj = newOrganizationsV4SuccessEnvelope()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsV4SuccessEnvelope)) == openjson.toJson(obj)

suite "tenants endpoints":
  test "GET /tenants/{tenant_id}/accounts":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getTenantsTenantIdAccounts("test", "test", "test", "test", "test", "test", "test", "test", "test", statusActive, orderByAccountName, directionAsc, true, "test", 1)

