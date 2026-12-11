# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat, json]
import ./private/metaclient
import ./private/types

type
  GetOrganizationsOrganizationIdMembersResponse* = object
    errors: seq[JsonNode]
    messages: seq[types.OrganizationsV4Message]
    result: seq[types.OrganizationsMember]
    result_info: types.OrganizationsPageTokenResultInfo
    success: bool
  PostOrganizationsOrganizationIdMembersResponse* = object
    errors: seq[JsonNode]
    messages: seq[types.OrganizationsV4Message]
    result: types.OrganizationsMember
    success: bool
  GetOrganizationsOrganizationIdMembersMemberIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[types.OrganizationsV4Message]
    result: types.OrganizationsMember
    success: bool
  DeleteOrganizationsOrganizationIdMembersMemberIdResponse* = object
    errors: seq[JsonNode]
    messages: seq[types.OrganizationsV4Message]
    result: types.OrganizationsDeleteOrganizationMemberResult
    success: bool
  PostOrganizationsOrganizationIdMembersBatchCreateResponse* = object
    errors: seq[JsonNode]
    messages: seq[types.OrganizationsV4Message]
    result: seq[types.OrganizationsMember]
    success: bool

proc getOrganizationsOrganizationIdMembers*(client: CloudflareClient,
                                            organizationId: types.OrganizationsOrganizationID,
                                            status: seq[string] = default(seq[string]),
                                            userEmail: string = default(string),
                                            userEmailContains: string = default(string),
                                            userEmailStartsWith: string = default(string),
                                            userEmailEndsWith: string = default(string),
                                            pageToken: string = default(string),
                                            pageSize: int64 = default(int64)): Future[GetOrganizationsOrganizationIdMembersResponse] {.async.} =
  ## List memberships for an Organization.

  var q = initOrderedTable[string, string]()
  q["status"] = $status
  q["user.email"] = $userEmail
  q["user.email.contains"] = $userEmailContains
  q["user.email.startsWith"] = $userEmailStartsWith
  q["user.email.endsWith"] = $userEmailEndsWith
  q["page_token"] = $pageToken
  q["page_size"] = $pageSize
  let res = await client.httpGET(fmt"/organizations/{organizationId}/members", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetOrganizationsOrganizationIdMembersResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postOrganizationsOrganizationIdMembers*(client: CloudflareClient,
                                             organizationId: types.OrganizationsOrganizationID,
                                             body: types.OrganizationsCreateMemberRequest): Future[PostOrganizationsOrganizationIdMembersResponse] {.async.} =
  ## Create a membership that grants access to a specific Organization.
  ##
  ## On HTTP 400, an error with code `1425` can include an optional `errors[].reason`
  ## for programmatic handling:
  ##
  ## - `EMAIL_REQUIRED`: supply an email.
  ## - `EMAIL_INVALID`: correct the email address.
  ## - `NO_ACTIVE_USER_FOR_EMAIL`: check the address or use one associated with an
  ## active Cloudflare user.
  ## - `SELF_INVITE`: remove the inviter's own address.
  ## - `RECIPIENT_NOT_ELIGIBLE`: remove the recipient, or contact Cloudflare Support
  ## for help with eligibility.
  ##
  ## `EMAIL_DUPLICATED_IN_REQUEST` applies only to batch creation. When present,
  ## `errors[].source.pointer` identifies the affected request field. For this
  ## operation, `/user/email`
  ## is relative to the `member` object. Callers must tolerate absent and unfamiliar
  ## reasons and use the
  ## human-readable `message` for guidance.
  ##
  ## Example response for an invalid email:
  ##
  ## ```json
  ## {
  ## "success": false,
  ## "errors": [{
  ## "code": 1425,
  ## "message": "Invalid member creation request: Email is not valid: not an email
  ## address",
  ## "reason": "EMAIL_INVALID",
  ## "source": {"pointer": "/user/email"}
  ## }],
  ## "messages": [],
  ## "result": null
  ## }
  ## ```

  let res = await client.httpPOST(fmt"/organizations/{organizationId}/members", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostOrganizationsOrganizationIdMembersResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getOrganizationsOrganizationIdMembersMemberId*(client: CloudflareClient,
                                                    organizationId: types.OrganizationsOrganizationID,
                                                    memberId: types.OrganizationsMemberID): Future[GetOrganizationsOrganizationIdMembersMemberIdResponse] {.async.} =
  ## Retrieve a single membership from an Organization.

  let res = await client.httpGET(fmt"/organizations/{organizationId}/members/{memberId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetOrganizationsOrganizationIdMembersMemberIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteOrganizationsOrganizationIdMembersMemberId*(client: CloudflareClient,
                                                       organizationId: types.OrganizationsOrganizationID,
                                                       memberId: types.OrganizationsMemberID): Future[DeleteOrganizationsOrganizationIdMembersMemberIdResponse] {.async.} =
  ## Delete a membership to a particular Organization.

  let res = await client.httpDELETE(fmt"/organizations/{organizationId}/members/{memberId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteOrganizationsOrganizationIdMembersMemberIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postOrganizationsOrganizationIdMembersBatchCreate*(client: CloudflareClient,
                                                        organizationId: types.OrganizationsOrganizationID,
                                                        body: types.OrganizationsBatchCreateMembersRequest): Future[PostOrganizationsOrganizationIdMembersBatchCreateResponse] {.async.} =
  ## Create multiple memberships in one organization.
  ##
  ## On HTTP 400, an error with code `1425` can include an optional `errors[].reason`
  ## for programmatic handling:
  ##
  ## - `EMAIL_REQUIRED`: supply an email.
  ## - `EMAIL_INVALID`: correct the email address.
  ## - `EMAIL_DUPLICATED_IN_REQUEST`: the same email string appears more than once
  ## (case-sensitive); remove the repeated entry.
  ## - `NO_ACTIVE_USER_FOR_EMAIL`: check the address or use one associated with an
  ## active Cloudflare user.
  ## - `SELF_INVITE`: remove the inviter's own address.
  ## - `RECIPIENT_NOT_ELIGIBLE`: remove the recipient, or contact Cloudflare Support
  ## for help with eligibility.
  ##
  ## When present, `errors[].source.pointer` identifies the affected request field.
  ## `/members/1/user/email`, for example, identifies the second submitted email
  ## address. Indices are
  ## zero-based. Callers must tolerate absent and unfamiliar reasons and use the
  ## human-readable `message`
  ## for guidance.
  ##
  ## If any entry fails validation, no invitations are sent. Correct or remove the
  ## indicated entries, then
  ## resubmit the batch to invite the remaining users. One rejection can report
  ## multiple validation errors:
  ##
  ## ```json
  ## {
  ## "success": false,
  ## "errors": [
  ## {
  ## "code": 1425,
  ## "message": "Invalid member creation request: Cannot invite self to
  ## organizations",
  ## "reason": "SELF_INVITE",
  ## "source": {"pointer": "/members/0/user/email"}
  ## },
  ## {
  ## "code": 1425,
  ## "message": "Invalid member creation request: No active user with email address
  ## of \"nobody@example.com\"",
  ## "reason": "NO_ACTIVE_USER_FOR_EMAIL",
  ## "source": {"pointer": "/members/1/user/email"}
  ## }
  ## ],
  ## "messages": [],
  ## "result": null
  ## }
  ## ```

  let res = await client.httpPOST(fmt"/organizations/{organizationId}/members:batchCreate", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostOrganizationsOrganizationIdMembersBatchCreateResponse)
  else:
    raise newException(CloudflareClientError, body)
