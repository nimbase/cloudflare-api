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

suite "stream_other serialization":
  test "round-trips StreamVideoResponseSingle":
    let obj = newStreamVideoResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamVideoResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamUpdateInputRequest":
    let obj = newStreamUpdateInputRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamUpdateInputRequest)) == openjson.toJson(obj)

  test "round-trips StreamSignedTokenRequest":
    let obj = newStreamSignedTokenRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamSignedTokenRequest)) == openjson.toJson(obj)

  test "round-trips StreamCreateInputRequest":
    let obj = newStreamCreateInputRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamCreateInputRequest)) == openjson.toJson(obj)

  test "round-trips StreamVideoCopyRequest":
    let obj = newStreamVideoCopyRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamVideoCopyRequest)) == openjson.toJson(obj)

  test "round-trips StreamKeyGenerationResponse":
    let obj = newStreamKeyGenerationResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamKeyGenerationResponse)) == openjson.toJson(obj)

  test "round-trips StreamOutputResponseSingle":
    let obj = newStreamOutputResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamOutputResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamWatermarkResponseSingle":
    let obj = newStreamWatermarkResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamWatermarkResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamKeyResponseCollection":
    let obj = newStreamKeyResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamKeyResponseCollection)) == openjson.toJson(obj)

  test "round-trips StreamWebhookResponseSingle":
    let obj = newStreamWebhookResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamWebhookResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamWatermarkBasicUpload":
    let obj = newStreamWatermarkBasicUpload()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamWatermarkBasicUpload)) == openjson.toJson(obj)

  test "round-trips StreamEditAudioTrack":
    let obj = newStreamEditAudioTrack()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamEditAudioTrack)) == openjson.toJson(obj)

  test "round-trips StreamClipResponseSingle":
    let obj = newStreamClipResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamClipResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamLiveInputResponseSingle":
    let obj = newStreamLiveInputResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamLiveInputResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamDownloadsResponse":
    let obj = newStreamDownloadsResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamDownloadsResponse)) == openjson.toJson(obj)

  test "round-trips StreamApiResponseSingle":
    let obj = newStreamApiResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamApiResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamUpdateOutputRequest":
    let obj = newStreamUpdateOutputRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamUpdateOutputRequest)) == openjson.toJson(obj)

  test "round-trips StreamLanguageResponseCollection":
    let obj = newStreamLanguageResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamLanguageResponseCollection)) == openjson.toJson(obj)

  test "round-trips StreamCopyAudioTrack":
    let obj = newStreamCopyAudioTrack()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamCopyAudioTrack)) == openjson.toJson(obj)

  test "round-trips StreamAddAudioTrackResponse":
    let obj = newStreamAddAudioTrackResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamAddAudioTrackResponse)) == openjson.toJson(obj)

  test "round-trips StreamCreateOutputRequest":
    let obj = newStreamCreateOutputRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamCreateOutputRequest)) == openjson.toJson(obj)

  test "round-trips StreamApiResponseCommon":
    let obj = newStreamApiResponseCommon()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamApiResponseCommon)) == openjson.toJson(obj)

  test "round-trips StreamWebhookRequest":
    let obj = newStreamWebhookRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamWebhookRequest)) == openjson.toJson(obj)

  test "round-trips StreamDeletedResponse":
    let obj = newStreamDeletedResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamDeletedResponse)) == openjson.toJson(obj)

  test "round-trips StreamWatermarkResponseCollection":
    let obj = newStreamWatermarkResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamWatermarkResponseCollection)) == openjson.toJson(obj)

  test "round-trips StreamVideoUpdate":
    let obj = newStreamVideoUpdate()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamVideoUpdate)) == openjson.toJson(obj)

  test "round-trips StreamCaptionBasicUpload":
    let obj = newStreamCaptionBasicUpload()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamCaptionBasicUpload)) == openjson.toJson(obj)

  test "round-trips StreamLanguageResponseSingle":
    let obj = newStreamLanguageResponseSingle()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamLanguageResponseSingle)) == openjson.toJson(obj)

  test "round-trips StreamVideoClipStandard":
    let obj = newStreamVideoClipStandard()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamVideoClipStandard)) == openjson.toJson(obj)

  test "round-trips StreamDirectUploadResponse":
    let obj = newStreamDirectUploadResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamDirectUploadResponse)) == openjson.toJson(obj)

  test "round-trips StreamSignedTokenResponse":
    let obj = newStreamSignedTokenResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamSignedTokenResponse)) == openjson.toJson(obj)

  test "round-trips StreamOutputResponseCollection":
    let obj = newStreamOutputResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamOutputResponseCollection)) == openjson.toJson(obj)

  test "round-trips StreamVideoResponseCollection":
    let obj = newStreamVideoResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamVideoResponseCollection)) == openjson.toJson(obj)

  test "round-trips StreamListAudioTrackResponse":
    let obj = newStreamListAudioTrackResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamListAudioTrackResponse)) == openjson.toJson(obj)

  test "round-trips StreamApiResponseCommonFailure":
    let obj = newStreamApiResponseCommonFailure()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamApiResponseCommonFailure)) == openjson.toJson(obj)

  test "round-trips StreamStorageUseResponse":
    let obj = newStreamStorageUseResponse()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamStorageUseResponse)) == openjson.toJson(obj)

  test "round-trips StreamDirectUploadRequest":
    let obj = newStreamDirectUploadRequest()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamDirectUploadRequest)) == openjson.toJson(obj)

  test "round-trips StreamLiveInputResponseCollection":
    let obj = newStreamLiveInputResponseCollection()
    check openjson.toJson(openjson.fromJson(openjson.toJson(obj), cloudflare.StreamLiveInputResponseCollection)) == openjson.toJson(obj)

suite "stream_other endpoints":
  test "POST /accounts/{account_id}/media":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMedia("test", true)

  test "POST /accounts/{account_id}/media/clip":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaClip("test", newStreamVideoClipStandard())

  test "POST /accounts/{account_id}/media/copy":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaCopy("test", newStreamVideoCopyRequest())

  test "POST /accounts/{account_id}/media/direct_upload":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaDirectUpload("test", newStreamDirectUploadRequest())

  test "GET /accounts/{account_id}/media/keys":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaKeys("test")

  test "POST /accounts/{account_id}/media/keys":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaKeys("test")

  test "DELETE /accounts/{account_id}/media/keys/{identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaKeysIdentifier("test", "test")

  test "GET /accounts/{account_id}/media/live_inputs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaLiveInputs("test", true)

  test "POST /accounts/{account_id}/media/live_inputs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaLiveInputs("test", newStreamCreateInputRequest())

  test "GET /accounts/{account_id}/media/live_inputs/{live_input_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaLiveInputsLiveInputIdentifier("test", "test")

  test "PUT /accounts/{account_id}/media/live_inputs/{live_input_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdMediaLiveInputsLiveInputIdentifier("test", "test", newStreamUpdateInputRequest())

  test "DELETE /accounts/{account_id}/media/live_inputs/{live_input_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaLiveInputsLiveInputIdentifier("test", "test")

  test "POST /accounts/{account_id}/media/live_inputs/{live_input_identifier}/disable":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaLiveInputsLiveInputIdentifierDisable("test", "test")

  test "POST /accounts/{account_id}/media/live_inputs/{live_input_identifier}/enable":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaLiveInputsLiveInputIdentifierEnable("test", "test")

  test "GET /accounts/{account_id}/media/live_inputs/{live_input_identifier}/outputs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputs("test", "test")

  test "POST /accounts/{account_id}/media/live_inputs/{live_input_identifier}/outputs":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputs("test", "test", newStreamCreateOutputRequest())

  test "PUT /accounts/{account_id}/media/live_inputs/{live_input_identifier}/outputs/{output_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputsOutputIdentifier("test", "test", "test", newStreamUpdateOutputRequest())

  test "DELETE /accounts/{account_id}/media/live_inputs/{live_input_identifier}/outputs/{output_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputsOutputIdentifier("test", "test", "test")

  test "POST /accounts/{account_id}/media/live_inputs/{live_input_identifier}/rotate_keys":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaLiveInputsLiveInputIdentifierRotateKeys("test", "test")

  test "GET /accounts/{account_id}/media/storage-usage":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaStorageUsage("test", "test")

  test "GET /accounts/{account_id}/media/watermarks":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaWatermarks("test")

  test "GET /accounts/{account_id}/media/watermarks/{identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaWatermarksIdentifier("test", "test")

  test "DELETE /accounts/{account_id}/media/watermarks/{identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaWatermarksIdentifier("test", "test")

  test "GET /accounts/{account_id}/media/webhook":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaWebhook("test")

  test "PUT /accounts/{account_id}/media/webhook":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdMediaWebhook("test", newStreamWebhookRequest())

  test "DELETE /accounts/{account_id}/media/webhook":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaWebhook("test")

  test "GET /accounts/{account_id}/media/{identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaIdentifier("test", "test")

  test "POST /accounts/{account_id}/media/{identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaIdentifier("test", "test", newStreamVideoUpdate())

  test "DELETE /accounts/{account_id}/media/{identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaIdentifier("test", "test")

  test "GET /accounts/{account_id}/media/{identifier}/audio":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaIdentifierAudio("test", "test")

  test "POST /accounts/{account_id}/media/{identifier}/audio/copy":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaIdentifierAudioCopy("test", "test", newStreamCopyAudioTrack())

  test "DELETE /accounts/{account_id}/media/{identifier}/audio/{audio_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaIdentifierAudioAudioIdentifier("test", "test", "test")

  test "PATCH /accounts/{account_id}/media/{identifier}/audio/{audio_identifier}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.patchAccountsAccountIdMediaIdentifierAudioAudioIdentifier("test", "test", "test", newStreamEditAudioTrack())

  test "GET /accounts/{account_id}/media/{identifier}/captions":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaIdentifierCaptions("test", "test")

  test "GET /accounts/{account_id}/media/{identifier}/captions/{language}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaIdentifierCaptionsLanguage("test", "test", "test")

  test "PUT /accounts/{account_id}/media/{identifier}/captions/{language}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.putAccountsAccountIdMediaIdentifierCaptionsLanguage("test", "test", "test")

  test "DELETE /accounts/{account_id}/media/{identifier}/captions/{language}":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.deleteAccountsAccountIdMediaIdentifierCaptionsLanguage("test", "test", "test")

  test "POST /accounts/{account_id}/media/{identifier}/captions/{language}/generate":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaIdentifierCaptionsLanguageGenerate("test", "test", "test")

  test "GET /accounts/{account_id}/media/{identifier}/captions/{language}/vtt":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.getAccountsAccountIdMediaIdentifierCaptionsLanguageVtt("test", "test", "test")

  test "POST /accounts/{account_id}/media/{identifier}/token":
    let client = initCloudflareClient("test-key")
    client.baseUri = "http://127.0.0.1:" & $int(startMock())
    discard waitFor client.postAccountsAccountIdMediaIdentifierToken("test", "test", newStreamSignedTokenRequest())

