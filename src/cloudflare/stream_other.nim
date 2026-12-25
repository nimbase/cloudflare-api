# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, options, json]
import ./private/metaclient
import ./private/types

type
  PostAccountsAccountIdMediaWatermarksRequest = object
    name: Option[types.StreamName]
    opacity: Option[types.StreamOpacity]
    padding: Option[types.StreamPadding]
    position: Option[types.StreamPosition]
    scale: Option[types.StreamScale]
    url: Option[string]

proc getAccountsAccountIdMedia*(client: CloudflareClient,
                                accountId: types.StreamAccountIdentifier,
                                status: types.StreamMediaState = default(types.StreamMediaState),
                                creator: types.StreamCreator = default(types.StreamCreator),
                                `type`: types.StreamType = default(types.StreamType),
                                asc: types.StreamAsc = default(types.StreamAsc),
                                videoName: types.StreamVideoName = default(types.StreamVideoName),
                                search: types.StreamSearch = default(types.StreamSearch),
                                start: types.StreamStart = default(types.StreamStart),
                                `end`: types.StreamEnd = default(types.StreamEnd),
                                includeCounts: types.StreamIncludeCounts = default(types.StreamIncludeCounts),
                                id: string = default(string),
                                name: string = default(string),
                                liveInputId: string = default(string),
                                before: string = default(string),
                                after: string = default(string),
                                limit: int64 = default(int64)): Future[types.StreamVideoResponseCollection] {.async.} =
  ## Lists up to 1000 videos from a single request. For a specific range, refer to
  ## the optional parameters.

  var q = initOrderedTable[string, string]()
  q["status"] = $status
  q["creator"] = $creator
  q["type"] = $`type`
  q["asc"] = $asc
  q["video_name"] = $videoName
  q["search"] = $search
  q["start"] = $start
  q["end"] = $`end`
  q["include_counts"] = $includeCounts
  q["id"] = $id
  q["name"] = $name
  q["live_input_id"] = $liveInputId
  q["before"] = $before
  q["after"] = $after
  q["limit"] = $limit
  let res = await client.httpGET(fmt"/accounts/{accountId}/media", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamVideoResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMedia*(client: CloudflareClient,
                                 accountId: types.StreamAccountIdentifier,
                                 directUser: types.StreamDirectUser = default(types.StreamDirectUser)): Future[AsyncResponse] {.async.} =
  ## Initiates a video upload using the TUS protocol. On success, the server responds
  ## with a status code 201 (created) and includes a `location` header to indicate
  ## where the content should be uploaded. Refer to https://tus.io for protocol
  ## details.

  var q = initOrderedTable[string, string]()
  q["direct_user"] = $directUser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/media", q)
  return res

proc postAccountsAccountIdMediaClip*(client: CloudflareClient,
                                     accountId: types.StreamAccountIdentifier,
                                     body: types.StreamVideoClipStandard): Future[types.StreamClipResponseSingle] {.async.} =
  ## Clips a video based on the specified start and end times provided in seconds.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/clip", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamClipResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaCopy*(client: CloudflareClient,
                                     accountId: types.StreamAccountIdentifier,
                                     body: types.StreamVideoCopyRequest): Future[types.StreamVideoResponseSingle] {.async.} =
  ## Uploads a video to Stream from a provided URL.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/copy", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamVideoResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaDirectUpload*(client: CloudflareClient,
                                             accountId: types.StreamAccountIdentifier,
                                             body: types.StreamDirectUploadRequest): Future[types.StreamDirectUploadResponse] {.async.} =
  ## Creates a direct upload endpoint that allows an end-user to upload a video
  ## without an API key. `encodingMode` is fixed when the upload URL is created and
  ## cannot be changed when the generated URL is used.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/direct_upload", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamDirectUploadResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaKeys*(client: CloudflareClient,
                                    accountId: types.StreamIdentifier2): Future[types.StreamKeyResponseCollection] {.async.} =
  ## Lists the video ID and creation date and time when a signing key was created.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/keys")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamKeyResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaKeys*(client: CloudflareClient,
                                     accountId: types.StreamIdentifier2): Future[types.StreamKeyGenerationResponse] {.async.} =
  ## Creates an RSA private key in PEM and JWK formats. Key files are only displayed
  ## once after creation. Keys are created, used, and deleted independently of
  ## videos, and every key can sign any video.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/keys")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamKeyGenerationResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaKeysIdentifier*(client: CloudflareClient,
                                                 identifier: types.StreamIdentifier2,
                                                 accountId: types.StreamIdentifier2): Future[types.StreamDeletedResponse] {.async.} =
  ## Deletes signing keys and revokes all signed URLs generated with the key.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/keys/{identifier}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamDeletedResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaLiveInputs*(client: CloudflareClient,
                                          accountId: types.StreamIdentifier2,
                                          includeCounts: types.StreamIncludeCounts = default(types.StreamIncludeCounts)): Future[types.StreamLiveInputResponseCollection] {.async.} =
  ## Lists the live inputs created for an account. To get the credentials needed to
  ## stream to a specific live input, request a single live input.

  var q = initOrderedTable[string, string]()
  q["include_counts"] = $includeCounts
  let res = await client.httpGET(fmt"/accounts/{accountId}/media/live_inputs", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaLiveInputs*(client: CloudflareClient,
                                           accountId: types.StreamIdentifier2,
                                           body: types.StreamCreateInputRequest): Future[types.StreamLiveInputResponseSingle] {.async.} =
  ## Creates a live input, and returns credentials that you or your users can use to
  ## stream live video to Cloudflare Stream.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/live_inputs", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaLiveInputsLiveInputIdentifier*(client: CloudflareClient,
                                                             liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                             accountId: types.StreamIdentifier2): Future[types.StreamLiveInputResponseSingle] {.async.} =
  ## Retrieves details of an existing live input.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdMediaLiveInputsLiveInputIdentifier*(client: CloudflareClient,
                                                             liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                             accountId: types.StreamIdentifier2,
                                                             body: types.StreamUpdateInputRequest): Future[types.StreamLiveInputResponseSingle] {.async.} =
  ## Updates a specified live input.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaLiveInputsLiveInputIdentifier*(client: CloudflareClient,
                                                                liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                accountId: types.StreamIdentifier2): Future[AsyncResponse] {.async.} =
  ## Permanently delete a live input, making it inaccessible and blocking current and
  ## future broadcasts to it. Existing recordings will be retained.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}")
  return res

proc postAccountsAccountIdMediaLiveInputsLiveInputIdentifierDisable*(client: CloudflareClient,
                                                                     liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                     accountId: types.StreamIdentifier2): Future[types.StreamLiveInputResponseSingle] {.async.} =
  ## Prevents a live input from being streamed to and terminates any active
  ## broadcasts until re-enabled.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/disable")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaLiveInputsLiveInputIdentifierEnable*(client: CloudflareClient,
                                                                    liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                    accountId: types.StreamIdentifier2): Future[types.StreamLiveInputResponseSingle] {.async.} =
  ## Allows a disabled live input to start receiving broadcasts again.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/enable")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputs*(client: CloudflareClient,
                                                                    liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                    accountId: types.StreamIdentifier2): Future[types.StreamOutputResponseCollection] {.async.} =
  ## Retrieves all outputs associated with a specified live input.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/outputs")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamOutputResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputs*(client: CloudflareClient,
                                                                     liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                     accountId: types.StreamIdentifier2,
                                                                     body: types.StreamCreateOutputRequest): Future[types.StreamOutputResponseSingle] {.async.} =
  ## Creates a new output that can be used to simulcast or restream live video to
  ## other RTMP or SRT destinations. Outputs are always linked to a specific live
  ## input — one live input can have many outputs.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/outputs", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamOutputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputsOutputIdentifier*(client: CloudflareClient,
                                                                                    outputIdentifier: types.StreamOutputIdentifier,
                                                                                    liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                                    accountId: types.StreamIdentifier2,
                                                                                    body: types.StreamUpdateOutputRequest): Future[types.StreamOutputResponseSingle] {.async.} =
  ## Updates the state of an output.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/outputs/{outputIdentifier}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamOutputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaLiveInputsLiveInputIdentifierOutputsOutputIdentifier*(client: CloudflareClient,
                                                                                       outputIdentifier: types.StreamOutputIdentifier,
                                                                                       liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                                       accountId: types.StreamIdentifier2): Future[AsyncResponse] {.async.} =
  ## Deletes an output and removes it from the associated live input.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/outputs/{outputIdentifier}")
  return res

proc postAccountsAccountIdMediaLiveInputsLiveInputIdentifierRotateKeys*(client: CloudflareClient,
                                                                        liveInputIdentifier: types.StreamLiveInputIdentifier,
                                                                        accountId: types.StreamIdentifier2): Future[types.StreamLiveInputResponseSingle] {.async.} =
  ## Rotates the credentials for a live input without changing its identifier. Old
  ## credentials are revoked, broadcasts using stale credentials are automatically
  ## disconnected shortly after rotation, and the response returns refreshed
  ## credentials.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/live_inputs/{liveInputIdentifier}/rotate_keys")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLiveInputResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaStorageUsage*(client: CloudflareClient,
                                            accountId: types.StreamAccountIdentifier,
                                            creator: types.StreamCreator = default(types.StreamCreator)): Future[types.StreamStorageUseResponse] {.async.} =
  ## Returns information about an account's storage use.

  var q = initOrderedTable[string, string]()
  q["creator"] = $creator
  let res = await client.httpGET(fmt"/accounts/{accountId}/media/storage-usage", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamStorageUseResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaWatermarks*(client: CloudflareClient,
                                          accountId: types.StreamAccountIdentifier): Future[types.StreamWatermarkResponseCollection] {.async.} =
  ## Lists all watermark profiles for an account.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/watermarks")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamWatermarkResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaWatermarks*(client: CloudflareClient,
                                           accountId: types.StreamAccountIdentifier,
                                           body: PostAccountsAccountIdMediaWatermarksRequest): Future[types.StreamWatermarkResponseSingle] {.async.} =
  ## Creates watermark profiles using a single `HTTP POST multipart/form-data`
  ## request.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/watermarks", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamWatermarkResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaWatermarksIdentifier*(client: CloudflareClient,
                                                    identifier: types.StreamWatermarkIdentifier,
                                                    accountId: types.StreamAccountIdentifier): Future[types.StreamWatermarkResponseSingle] {.async.} =
  ## Retrieves details for a single watermark profile.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/watermarks/{identifier}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamWatermarkResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaWatermarksIdentifier*(client: CloudflareClient,
                                                       identifier: types.StreamWatermarkIdentifier,
                                                       accountId: types.StreamAccountIdentifier): Future[JsonNode] {.async.} =
  ## Deletes a watermark profile.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/watermarks/{identifier}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaWebhook*(client: CloudflareClient,
                                       accountId: types.StreamAccountIdentifier): Future[types.StreamWebhookResponseSingle] {.async.} =
  ## Retrieve current on-demand webhook information.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/webhook")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamWebhookResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdMediaWebhook*(client: CloudflareClient,
                                       accountId: types.StreamAccountIdentifier,
                                       body: types.StreamWebhookRequest): Future[types.StreamWebhookResponseSingle] {.async.} =
  ## Create a webhook for notifications about on-demand video uploads.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/media/webhook", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamWebhookResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaWebhook*(client: CloudflareClient,
                                          accountId: types.StreamAccountIdentifier): Future[types.StreamDeletedResponse] {.async.} =
  ## Deletes the on-demand video webhook.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/webhook")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamDeletedResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaIdentifier*(client: CloudflareClient,
                                          identifier: types.StreamIdentifier,
                                          accountId: types.StreamAccountIdentifier): Future[types.StreamVideoResponseSingle] {.async.} =
  ## Fetches details for a single video.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/{identifier}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamVideoResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaIdentifier*(client: CloudflareClient,
                                           identifier: types.StreamIdentifier,
                                           accountId: types.StreamAccountIdentifier,
                                           body: types.StreamVideoUpdate): Future[types.StreamVideoResponseSingle] {.async.} =
  ## Edit details for a single video.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/{identifier}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamVideoResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaIdentifier*(client: CloudflareClient,
                                             identifier: types.StreamIdentifier,
                                             accountId: types.StreamAccountIdentifier): Future[AsyncResponse] {.async.} =
  ## Deletes a video and its copies from Cloudflare Stream.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/{identifier}")
  return res

proc getAccountsAccountIdMediaIdentifierAudio*(client: CloudflareClient,
                                               accountId: types.StreamAccountIdentifier,
                                               identifier: types.StreamIdentifier): Future[types.StreamListAudioTrackResponse] {.async.} =
  ## Lists additional audio tracks on a video. Note this API will not return
  ## information for audio attached to the video upload.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/{identifier}/audio")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamListAudioTrackResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaIdentifierAudioCopy*(client: CloudflareClient,
                                                    accountId: types.StreamAccountIdentifier,
                                                    identifier: types.StreamIdentifier,
                                                    body: types.StreamCopyAudioTrack): Future[types.StreamAddAudioTrackResponse] {.async.} =
  ## Adds an additional audio track to a video using the provided audio track URL.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/{identifier}/audio/copy", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamAddAudioTrackResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaIdentifierAudioAudioIdentifier*(client: CloudflareClient,
                                                                 accountId: types.StreamAccountIdentifier,
                                                                 identifier: types.StreamIdentifier,
                                                                 audioIdentifier: types.StreamAudioIdentifier): Future[types.StreamDeletedResponse] {.async.} =
  ## Deletes additional audio tracks on a video. Deleting a default audio track is
  ## not allowed. You must assign another audio track as default prior to deletion.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/{identifier}/audio/{audioIdentifier}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamDeletedResponse)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdMediaIdentifierAudioAudioIdentifier*(client: CloudflareClient,
                                                                accountId: types.StreamAccountIdentifier,
                                                                identifier: types.StreamIdentifier,
                                                                audioIdentifier: types.StreamAudioIdentifier,
                                                                body: types.StreamEditAudioTrack): Future[types.StreamAddAudioTrackResponse] {.async.} =
  ## Edits additional audio tracks on a video. Editing the default status of an audio
  ## track to `true` will mark all other audio tracks on the video default status to
  ## `false`.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/media/{identifier}/audio/{audioIdentifier}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamAddAudioTrackResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaIdentifierCaptions*(client: CloudflareClient,
                                                  identifier: types.StreamIdentifier,
                                                  accountId: types.StreamIdentifier2): Future[types.StreamLanguageResponseCollection] {.async.} =
  ## Lists the available captions or subtitles for a specific video.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/{identifier}/captions")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLanguageResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaIdentifierCaptionsLanguage*(client: CloudflareClient,
                                                          language: types.StreamLanguage,
                                                          identifier: types.StreamIdentifier,
                                                          accountId: types.StreamIdentifier2): Future[types.StreamLanguageResponseSingle] {.async.} =
  ## Lists the captions or subtitles for provided language.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/{identifier}/captions/{language}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLanguageResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdMediaIdentifierCaptionsLanguage*(client: CloudflareClient,
                                                          language: types.StreamLanguage,
                                                          identifier: types.StreamIdentifier,
                                                          accountId: types.StreamIdentifier2): Future[types.StreamLanguageResponseSingle] {.async.} =
  ## Uploads the caption or subtitle file to the endpoint for a specific BCP47
  ## language. One caption or subtitle file per language is allowed.

  let res = await client.httpPUT(fmt"/accounts/{accountId}/media/{identifier}/captions/{language}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLanguageResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaIdentifierCaptionsLanguage*(client: CloudflareClient,
                                                             language: types.StreamLanguage,
                                                             identifier: types.StreamIdentifier,
                                                             accountId: types.StreamIdentifier2): Future[JsonNode] {.async.} =
  ## Removes the captions or subtitles from a video.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/{identifier}/captions/{language}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaIdentifierCaptionsLanguageGenerate*(client: CloudflareClient,
                                                                   language: types.StreamLanguage,
                                                                   identifier: types.StreamIdentifier,
                                                                   accountId: types.StreamIdentifier2): Future[types.StreamLanguageResponseSingle] {.async.} =
  ## Generate captions or subtitles for provided language via AI.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/{identifier}/captions/{language}/generate")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamLanguageResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdMediaIdentifierCaptionsLanguageVtt*(client: CloudflareClient,
                                                             language: types.StreamLanguage,
                                                             identifier: types.StreamIdentifier,
                                                             accountId: types.StreamIdentifier2): Future[AsyncResponse] {.async.} =
  ## Return WebVTT captions for a provided language.

  let res = await client.httpGET(fmt"/accounts/{accountId}/media/{identifier}/captions/{language}/vtt")
  return res

proc postAccountsAccountIdMediaIdentifierDownloadsDownloadType*(client: CloudflareClient,
                                                                identifier: types.StreamIdentifier,
                                                                accountId: types.StreamIdentifier2,
                                                                downloadType: types.StreamDownloadType): Future[types.StreamDownloadsResponse] {.async.} =
  ## Creates a download for a video of specified type. For backwards-compatibility,
  ## POST requests to /downloads will enable the default download.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/{identifier}/downloads/{downloadType}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamDownloadsResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdMediaIdentifierDownloadsDownloadType*(client: CloudflareClient,
                                                                  identifier: types.StreamIdentifier,
                                                                  accountId: types.StreamIdentifier2,
                                                                  downloadType: types.StreamDownloadType): Future[types.StreamDeletedResponse] {.async.} =
  ## Delete specific type of download. For backwards-compatibility, DELETE requests
  ## to /downloads will delete the default download.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/media/{identifier}/downloads/{downloadType}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamDeletedResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdMediaIdentifierToken*(client: CloudflareClient,
                                                identifier: types.StreamIdentifier,
                                                accountId: types.StreamAccountIdentifier,
                                                body: types.StreamSignedTokenRequest): Future[types.StreamSignedTokenResponse] {.async.} =
  ## Creates a signed URL token for a video. If a body is not provided in the
  ## request, a token is created with default values.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/media/{identifier}/token", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.StreamSignedTokenResponse)
  else:
    raise newException(CloudflareClientError, body)
