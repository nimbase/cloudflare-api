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

suite "snapshots serialization":
  test "round-trips CcV4PaginatedResultInfo":
    let obj = newCcV4PaginatedResultInfo()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.CcV4PaginatedResultInfo)) == openjson.toJson(obj)

  test "round-trips CcSnapshot":
    let obj = newCcSnapshot()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.CcSnapshot)) == openjson.toJson(obj)

  test "round-trips CcDeletedSnapshot":
    let obj = newCcDeletedSnapshot()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.CcDeletedSnapshot)) == openjson.toJson(obj)

  test "round-trips CcV4BaseResponse":
    let obj = newCcV4BaseResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.CcV4BaseResponse)) == openjson.toJson(obj)

  test "round-trips CcSnapshotDeletionInProgress":
    let obj = newCcSnapshotDeletionInProgress()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.CcSnapshotDeletionInProgress)) == openjson.toJson(obj)

  test "round-trips CcV4BaseErrorResponse":
    let obj = newCcV4BaseErrorResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.CcV4BaseErrorResponse)) == openjson.toJson(obj)

suite "snapshots endpoints":
  test "module has no sampleable endpoints":
    check true

