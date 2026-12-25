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

suite "exports serialization":
  test "round-trips PostureApiResponseCommon":
    let obj = newPostureApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips PosturePaginatedExportJobList":
    let obj = newPosturePaginatedExportJobList()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PosturePaginatedExportJobList)) == openjson.toJson(obj)

  test "round-trips PostureContentExportRequest":
    let obj = newPostureContentExportRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureContentExportRequest)) == openjson.toJson(obj)

  test "round-trips PostureFindingInstanceExportFilterRequest":
    let obj = newPostureFindingInstanceExportFilterRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingInstanceExportFilterRequest)) == openjson.toJson(obj)

  test "round-trips PostureExportJobResponse":
    let obj = newPostureExportJobResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureExportJobResponse)) == openjson.toJson(obj)

  test "round-trips PostureFindingExportFilterRequest":
    let obj = newPostureFindingExportFilterRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureFindingExportFilterRequest)) == openjson.toJson(obj)

  test "round-trips PostureRemediationJobsExportFilterRequest":
    let obj = newPostureRemediationJobsExportFilterRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.PostureRemediationJobsExportFilterRequest)) == openjson.toJson(obj)

suite "exports endpoints":
  test "POST /accounts/{account_id}/data-security/posture/content/export":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureContentExport("test", newPostureContentExportRequest())

  test "GET /accounts/{account_id}/data-security/posture/exports/{id}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdDataSecurityPostureExportsId("test", "test")

  test "POST /accounts/{account_id}/data-security/posture/findings/export":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsExport("test", newPostureFindingExportFilterRequest())

  test "POST /accounts/{account_id}/data-security/posture/findings/{storage_namespace_id}/instances/export":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureFindingsStorageNamespaceIdInstancesExport("test", "test", newPostureFindingInstanceExportFilterRequest())

  test "POST /accounts/{account_id}/data-security/posture/remediations/jobs/export":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdDataSecurityPostureRemediationsJobsExport("test", newPostureRemediationJobsExportFilterRequest())

