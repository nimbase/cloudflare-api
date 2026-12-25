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

suite "organization_policies serialization":
  test "round-trips OrganizationPoliciesFailureResponse":
    let obj = newOrganizationPoliciesFailureResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesFailureResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationPoliciesAccountsPageResponse":
    let obj = newOrganizationPoliciesAccountsPageResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesAccountsPageResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationPoliciesPolicyCollectionResponse":
    let obj = newOrganizationPoliciesPolicyCollectionResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesPolicyCollectionResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationPoliciesPolicyDetailResponse":
    let obj = newOrganizationPoliciesPolicyDetailResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesPolicyDetailResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationPoliciesPolicyUpdateResponse":
    let obj = newOrganizationPoliciesPolicyUpdateResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesPolicyUpdateResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationPoliciesExclusionWriteResponse":
    let obj = newOrganizationPoliciesExclusionWriteResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesExclusionWriteResponse)) == openjson.toJson(obj)

  test "round-trips OrganizationPoliciesExclusionsPageResponse":
    let obj = newOrganizationPoliciesExclusionsPageResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationPoliciesExclusionsPageResponse)) == openjson.toJson(obj)

suite "organization_policies endpoints":
  test "GET /organizations/{organization_id}/policies":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPolicies("test")

  test "GET /organizations/{organization_id}/policies/default-deny":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPoliciesDefaultDeny("test")

  test "PUT /organizations/{organization_id}/policies/default-deny":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putOrganizationsOrganizationIdPoliciesDefaultDeny("test")

  test "GET /organizations/{organization_id}/policies/default-deny/accounts":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPoliciesDefaultDenyAccounts("test", statusConfigured, "test", true, 1, "test")

  test "GET /organizations/{organization_id}/policies/default-deny/exclusions":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPoliciesDefaultDenyExclusions("test", 1, "test")

  test "PUT /organizations/{organization_id}/policies/default-deny/exclusions/{excluded_account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putOrganizationsOrganizationIdPoliciesDefaultDenyExclusionsExcludedAccountId()

  test "DELETE /organizations/{organization_id}/policies/default-deny/exclusions/{excluded_account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteOrganizationsOrganizationIdPoliciesDefaultDenyExclusionsExcludedAccountId()

  test "GET /organizations/{organization_id}/policies/enforce-twofactor":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPoliciesEnforceTwofactor("test")

  test "PUT /organizations/{organization_id}/policies/enforce-twofactor":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putOrganizationsOrganizationIdPoliciesEnforceTwofactor("test")

  test "GET /organizations/{organization_id}/policies/enforce-twofactor/accounts":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPoliciesEnforceTwofactorAccounts("test", statusConfigured, "test", true, 1, "test")

  test "GET /organizations/{organization_id}/policies/enforce-twofactor/exclusions":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getOrganizationsOrganizationIdPoliciesEnforceTwofactorExclusions("test", 1, "test")

  test "PUT /organizations/{organization_id}/policies/enforce-twofactor/exclusions/{excluded_account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putOrganizationsOrganizationIdPoliciesEnforceTwofactorExclusionsExcludedAccountId()

  test "DELETE /organizations/{organization_id}/policies/enforce-twofactor/exclusions/{excluded_account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteOrganizationsOrganizationIdPoliciesEnforceTwofactorExclusionsExcludedAccountId()

