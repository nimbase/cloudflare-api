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

suite "accounts serialization":
  test "round-trips IamResponseCollectionAccounts":
    let obj = newIamResponseCollectionAccounts()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamResponseCollectionAccounts)) == openjson.toJson(obj)

  test "round-trips OrganizationsV4ErrorResponse":
    let obj = newOrganizationsV4ErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsV4ErrorResponse)) == openjson.toJson(obj)

  test "round-trips IamApiResponseSingleId":
    let obj = newIamApiResponseSingleId()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamApiResponseSingleId)) == openjson.toJson(obj)

  test "round-trips IamAccountIdentifier":
    let obj = newIamAccountIdentifier()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamAccountIdentifier)) == openjson.toJson(obj)

  test "round-trips OrganizationsOrganization":
    let obj = newOrganizationsOrganization()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsOrganization)) == openjson.toJson(obj)

  test "round-trips OrganizationsProfile":
    let obj = newOrganizationsProfile()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsProfile)) == openjson.toJson(obj)

  test "round-trips IamCreateAccount":
    let obj = newIamCreateAccount()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamCreateAccount)) == openjson.toJson(obj)

  test "round-trips IamApiResponseCommonFailure":
    let obj = newIamApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamApiResponseCommonFailure)) == openjson.toJson(obj)

  test "round-trips OrganizationsV4SuccessEnvelope":
    let obj = newOrganizationsV4SuccessEnvelope()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsV4SuccessEnvelope)) == openjson.toJson(obj)

  test "round-trips IamComponentsSchemasAccount":
    let obj = newIamComponentsSchemasAccount()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamComponentsSchemasAccount)) == openjson.toJson(obj)

  test "round-trips OrganizationsMoveAccountResult":
    let obj = newOrganizationsMoveAccountResult()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsMoveAccountResult)) == openjson.toJson(obj)

  test "round-trips IamResponseSingleAccount":
    let obj = newIamResponseSingleAccount()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.IamResponseSingleAccount)) == openjson.toJson(obj)

  test "round-trips OrganizationsModifyProfileRequest":
    let obj = newOrganizationsModifyProfileRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.OrganizationsModifyProfileRequest)) == openjson.toJson(obj)

suite "accounts endpoints":
  test "GET /accounts":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccounts("test", 1.0, 1.0, directionAsc)

  test "POST /accounts":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccounts(newIamCreateAccount())

  test "GET /accounts/{account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountId(newIamAccountIdentifier())

  test "PUT /accounts/{account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountId(newIamAccountIdentifier(), newIamComponentsSchemasAccount())

  test "DELETE /accounts/{account_id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountId("test")

  test "GET /accounts/{account_id}/organizations":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdOrganizations("test")

  test "GET /accounts/{account_id}/profile":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdProfile("test")

  test "PUT /accounts/{account_id}/profile":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdProfile("test", newOrganizationsModifyProfileRequest())

