# cloudflare API client for Nim
#
# Auto-generated from OpenAPI 3.x specification
# Nimbase CLI https://github.com/nimbase/nimbase
#
# License: MIT
import std/[strformat]
import ./private/metaclient
import ./private/types

type
  RegistrarRegistrationDirectionOption* = enum
    directionAsc = "asc"
    directionDesc = "desc"

  RegistrarRegistrationSortByOption* = enum
    sortByRegistryCreatedAt = "registry_created_at"
    sortByRegistryExpiresAt = "registry_expires_at"
    sortByName = "name"


proc getAccountsAccountIdRegistrarSandboxRegistrations*(client: CloudflareClient,
                                                        accountId: types.RegistrarSandboxIdentifier,
                                                        cursor: string = default(string),
                                                        perPage: int64 = 20,
                                                        direction: RegistrarRegistrationDirectionOption = directionAsc,
                                                        sortBy: RegistrarRegistrationSortByOption = sortByRegistryCreatedAt): Future[types.RegistrarSandboxRegistrationResponseCollection] {.async.} =
  ## Returns a paginated list of domain registrations owned by the account.
  ##
  ## This endpoint uses cursor-based pagination. Results are ordered by registration
  ## date by default. To fetch the next page, pass the `cursor` value from the
  ## `result_info` object in the response as the `cursor` query parameter in
  ## your next request. An empty `cursor` string indicates there are no more
  ## pages.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  q["per_page"] = $perPage
  q["direction"] = $direction
  q["sort_by"] = $sortBy
  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar-sandbox/registrations", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxRegistrationResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdRegistrarSandboxRegistrations*(client: CloudflareClient,
                                                         accountId: types.RegistrarSandboxIdentifier,
                                                         body: types.RegistrarSandboxRegistrationCreateRequest): Future[types.RegistrarSandboxWorkflowStatusResponseSingle] {.async.} =
  ## Starts a domain registration workflow.
  ##
  ## ### Prerequisites
  ## - The account must not already be at the maximum supported domain limit.
  ## A single account may own up to 500 domains in total across registrations
  ## created through either the dashboard or this API.
  ## - The domain must be on a supported extension for programmatic registration.
  ## - Use `POST /domain-check` immediately before calling this endpoint to confirm
  ## real-time availability and pricing.
  ##
  ## ### Defaults
  ## - `years`: defaults to the extension's minimum registration period (1 year for
  ## most extensions, but varies — for example, `.ai` (if supported) requires a
  ## minimum of 2 years).
  ## - `auto_renew`: defaults to `false`. Setting it to `true` is an explicit
  ## opt-in authorizing Cloudflare to charge the account's default payment
  ## method up to 30 days before domain expiry to renew the registration.
  ## Renewal pricing may change over time based on registry pricing.
  ## - `privacy_mode`: defaults to `redaction`.
  ##
  ## ### Premium domains
  ## Premium domain registration is not currently supported by this API.
  ## If `POST /domain-check` returns `tier: premium`, do not call this
  ## endpoint for that domain.
  ##
  ## ### Response behavior
  ## By default, the server holds the connection for a bounded, server-defined
  ## amount of time while the registration completes. Most registrations finish
  ## within this window and return `201 Created` with a completed workflow status.
  ##
  ## If the registration is still processing after this synchronous wait window,
  ## the server returns `202 Accepted`. Poll the URL in `links.self` to track
  ## progress.
  ##
  ## To skip the wait and receive an immediate `202`, send `Prefer: respond-async`.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/registrar-sandbox/registrations", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.RegistrarSandboxWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarSandboxRegistrationsDomainName*(client: CloudflareClient,
                                                                  accountId: types.RegistrarSandboxIdentifier,
                                                                  domainName: types.RegistrarSandboxDomainName): Future[types.RegistrarSandboxRegistrationResponseSingle] {.async.} =
  ## Returns the current state of a domain registration.
  ##
  ## This is the canonical read endpoint for a domain you own. It returns
  ## the full registration resource including current settings and expiration.
  ## When the registration resource is ready, both `created_at` and `expires_at`
  ## are present in the response.

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxRegistrationResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdRegistrarSandboxRegistrationsDomainName*(client: CloudflareClient,
                                                                    accountId: types.RegistrarSandboxIdentifier,
                                                                    domainName: types.RegistrarSandboxDomainName,
                                                                    body: types.RegistrarSandboxRegistrationUpdateRequest): Future[types.RegistrarSandboxWorkflowStatusResponseSingle] {.async.} =
  ## Updates an existing domain registration.
  ##
  ## By default, the server holds the connection for a bounded, server-defined
  ## amount of time while the update completes. Most updates finish within this
  ## window and return `200 OK` with a completed workflow status.
  ##
  ## If the update is still processing after this synchronous wait window, the
  ## server returns `202 Accepted`. Poll the URL in `links.self` to track progress.
  ##
  ## To skip the wait and receive an immediate `202`, send `Prefer: respond-async`.
  ##
  ## This endpoint currently supports updating `auto_renew` only.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarSandboxRegistrationsDomainNameContacts*(client: CloudflareClient,
                                                                          accountId: types.RegistrarSandboxIdentifier,
                                                                          domainName: types.RegistrarSandboxDomainName): Future[types.RegistrarSandboxRegistrationContactsResponseSingle] {.async.} =
  ## Returns the stored contacts for a domain registered with Cloudflare under
  ## this account.
  ##
  ## Roles without a stored contact are omitted. For example, if the domain has
  ## no technical contact, `result.contacts` omits the `technical` key.

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}/contacts")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxRegistrationContactsResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdRegistrarSandboxRegistrationsDomainNameContacts*(client: CloudflareClient,
                                                                            accountId: types.RegistrarSandboxIdentifier,
                                                                            domainName: types.RegistrarSandboxDomainName,
                                                                            body: types.RegistrarSandboxRegistrationContactsUpdateRequest): Future[types.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle] {.async.} =
  ## Updates existing contacts for a domain registered with Cloudflare under
  ## this account.
  ##
  ## ### Request modes
  ##
  ## Choose one format for the `contacts` object:
  ##
  ## - **All contacts:** Put a partial contact directly under `contacts` to
  ## apply the same changes to every role that has a stored contact.
  ## - **Per role:** Put partial contacts under the keys for the roles you want
  ## to update: `registrant`, `administrator`, `technical`, or `billing`. Use
  ## `GET /accounts/{account_id}/registrar/registrations/{domain_name}/contacts`
  ## to see which roles exist. Adding and removing roles is not supported.
  ##
  ## You can send a full contact or just the fields you want to change, such as
  ## `phone` or `email`. Omitted fields keep their current values. Send `null`
  ## to clear `fax` or `postal_info.organization` where the registry allows it.
  ## Within `contacts`, empty objects, blank strings, and unknown fields are
  ## rejected.
  ##
  ## The server ignores unchanged fields. If the request would make no changes,
  ## the server returns `422 Unprocessable Entity`.
  ##
  ## ### Synchronous and asynchronous responses
  ##
  ## By default, the server waits a limited time for the update to finish. If
  ## it succeeds during that window, the server returns `200 OK`. Otherwise, an
  ## accepted update returns `202 Accepted`. Check `result.state` before polling
  ## the URL in `result.links.self`.
  ##
  ## Send `Prefer: respond-async` to skip the wait and receive `202 Accepted`
  ## immediately.
  ##
  ## ### Change of Registrant approval
  ##
  ## A material change to the registrant may require
  ## [Change of Registrant approval](https://developers.cloudflare.com/registrar/acco
  ## unt-options/domain-contact-updates/).
  ## When the state is `action_required` and `context.cor_status` is `pending`,
  ## a Change of Registrant request is sent to each email address in
  ## `context.confirmation_sent_to`. Each recipient must
  ## approve by `context.cor_expires_at`. No contact changes from this request
  ## are applied until all required approvals are received, including changes
  ## to other roles.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}/contacts", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdRegistrarSandboxRegistrationsDomainNameContactsUpdateCancel*(client: CloudflareClient,
                                                                                       accountId: types.RegistrarSandboxIdentifier,
                                                                                       domainName: types.RegistrarSandboxDomainName): Future[types.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle] {.async.} =
  ## Cancels an active contact update workflow while it is awaiting Change of
  ## Registrant approval. Send this request without a body.
  ##
  ## When cancellation finishes, the workflow has `state: failed`,
  ## `completed: true`, `context.cor_status: cancelled`, and
  ## `error.code: cor_cancelled`. The requested contact changes are not applied.
  ##
  ## If cancellation is still being finalized, the response is `202 Accepted`.
  ## Poll the workflow using the URL in `links.self` of the workflow response.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}/contacts/update-cancel")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarSandboxRegistrationsDomainNameContactsUpdateStatus*(client: CloudflareClient,
                                                                                      accountId: types.RegistrarSandboxIdentifier,
                                                                                      domainName: types.RegistrarSandboxDomainName): Future[types.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle] {.async.} =
  ## Returns the current status of a domain registration contact update
  ## workflow.
  ##
  ## If `PATCH /accounts/{account_id}/registrar/registrations/{domain_name}/contacts`
  ## returns `202 Accepted`, poll this endpoint using the URL in
  ## `result.links.self`.
  ##
  ## Poll this endpoint until the workflow reaches a terminal state or a
  ## state that requires user attention.
  ##
  ## **Terminal states:** `succeeded` and `failed` are terminal and always
  ## have `completed: true`.
  ##
  ## **Non-terminal states:**
  ##
  ## - `action_required` has `completed: false` and will not resolve on its
  ## own. The workflow is paused pending user intervention (specifically,
  ## awaiting Change of Registrant validation).
  ## - `blocked` has `completed: false` and indicates the workflow is waiting
  ## on a third party such as the extension registry.
  ## Continue polling while informing the user of the delay.
  ##
  ## Use increasing backoff between polls. When `state: blocked`, use a
  ## longer polling interval and do not poll indefinitely.
  ##
  ## A naive polling loop that only checks `completed` can run indefinitely
  ## when `state: action_required`. Break explicitly on `action_required`:
  ##
  ## ```js
  ## let status;
  ## do {
  ## await new Promise(r => setTimeout(r, 2000));
  ## status = await cloudflare.request({
  ## method: 'GET',
  ## path: reg.result.links.self,
  ## });
  ## } while (
  ## !status.result.completed &&
  ## status.result.state !== 'action_required'
  ## );
  ##
  ## if (status.result.state === 'action_required') {
  ## // Surface context.cor_status and context.confirmation_sent_to to the user.
  ## // Do not re-submit the request.
  ## }
  ## ```

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}/contacts/update-status")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarSandboxRegistrationsDomainNameRegistrationStatus*(client: CloudflareClient,
                                                                                    accountId: types.RegistrarSandboxIdentifier,
                                                                                    domainName: types.RegistrarSandboxDomainName): Future[types.RegistrarSandboxWorkflowStatusResponseSingle] {.async.} =
  ## Returns the current status of a domain registration workflow.
  ##
  ## Use this endpoint to poll for completion when the POST response
  ## returned `202 Accepted`. The URL is provided in the `links.self`
  ## field of the workflow status response.
  ##
  ## Poll this endpoint until the workflow reaches a terminal state or a
  ## state that requires user attention.
  ##
  ## **Terminal states:** `succeeded` and `failed` are terminal and always
  ## have `completed: true`.
  ##
  ## **Non-terminal states:**
  ## - `action_required` has `completed: false` and will not resolve on its
  ## own. The workflow is paused pending user intervention.
  ## - `blocked` has `completed: false` and indicates the workflow is waiting
  ## on a third party such as the extension registry or losing registrar.
  ## Continue polling while informing the user of the delay.
  ##
  ## Use increasing backoff between polls. When `state: blocked`, use a
  ## longer polling interval and do not poll indefinitely.
  ##
  ## A naive polling loop that only checks `completed` can run indefinitely
  ## when `state: action_required`. Break explicitly on `action_required`:
  ##
  ## ```js
  ## let status;
  ## do {
  ## await new Promise(r => setTimeout(r, 2000));
  ## status = await cloudflare.request({
  ## method: 'GET',
  ## path: reg.result.links.self,
  ## });
  ## } while (
  ## !status.result.completed &&
  ## status.result.state !== 'action_required'
  ## );
  ##
  ## if (status.result.state === 'action_required') {
  ## // Surface context.action and context.confirmation_sent_to to the user.
  ## // Do not re-submit the registration request.
  ## }
  ## ```

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}/registration-status")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarSandboxRegistrationsDomainNameUpdateStatus*(client: CloudflareClient,
                                                                              accountId: types.RegistrarSandboxIdentifier,
                                                                              domainName: types.RegistrarSandboxDomainName): Future[types.RegistrarSandboxWorkflowStatusResponseSingle] {.async.} =
  ## Returns the current status of a domain update workflow.
  ##
  ## Use this endpoint to poll for completion when the PATCH response
  ## returned `202 Accepted`. The URL is provided in the `links.self`
  ## field of the workflow status response.
  ##
  ## Poll this endpoint until the workflow reaches a terminal state or a
  ## state that requires user attention.
  ##
  ## Use increasing backoff between polls. When the workflow remains blocked
  ## on a third party, use a longer polling interval and do not poll indefinitely.

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar-sandbox/registrations/{domainName}/update-status")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarSandboxWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarRegistrations*(client: CloudflareClient,
                                                 accountId: types.RegistrarIdentifier,
                                                 cursor: string = default(string),
                                                 perPage: int64 = 20,
                                                 direction: RegistrarRegistrationDirectionOption = directionAsc,
                                                 sortBy: RegistrarRegistrationSortByOption = sortByRegistryCreatedAt): Future[types.RegistrarRegistrationResponseCollection] {.async.} =
  ## Returns a paginated list of domain registrations owned by the account.
  ##
  ## This endpoint uses cursor-based pagination. Results are ordered by registration
  ## date by default. To fetch the next page, pass the `cursor` value from the
  ## `result_info` object in the response as the `cursor` query parameter in
  ## your next request. An empty `cursor` string indicates there are no more
  ## pages.

  var q = initOrderedTable[string, string]()
  q["cursor"] = $cursor
  q["per_page"] = $perPage
  q["direction"] = $direction
  q["sort_by"] = $sortBy
  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar/registrations", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarRegistrationResponseCollection)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdRegistrarRegistrations*(client: CloudflareClient,
                                                  accountId: types.RegistrarIdentifier,
                                                  body: types.RegistrarRegistrationCreateRequest): Future[types.RegistrarWorkflowStatusResponseSingle] {.async.} =
  ## Starts a domain registration workflow. This is a billable operation — successful
  ## registration charges the account's default payment method. All successful
  ## domain registrations are non-refundable — once the workflow completes with
  ## `state: succeeded`, the charge cannot be reversed.
  ##
  ## ### Prerequisites
  ## - The account must have a billing profile with a valid default payment method.
  ## Set this up at `https://dash.cloudflare.com/{account_id}/billing/payment-info`.
  ## - The account must not already be at the maximum supported domain limit.
  ## A single account may own up to 500 domains in total across registrations
  ## created through either the dashboard or this API.
  ## - The domain must be on a supported extension for programmatic registration.
  ## - Use `POST /domain-check` immediately before calling this endpoint to confirm
  ## real-time availability and pricing.
  ##
  ## ### Supported extensions
  ##
  ## This API supports programmatic registration for all extensions supported by
  ## the dashboard experience.
  ##
  ## ### Express mode
  ## The only required field is `domain_name`. If `contacts` is omitted, the system
  ## uses the account's default address book entry as the registrant. If no default
  ## exists and no contact is provided, the request fails. Set up a default address
  ## book entry and accept the required agreement at
  ## `https://dash.cloudflare.com/{account_id}/domains/registrations`.
  ##
  ## ### Defaults
  ## - `years`: defaults to the extension's minimum registration period (1 year for
  ## most extensions, but varies — for example, `.ai` (if supported) requires a
  ## minimum of 2 years).
  ## - `auto_renew`: defaults to `false`. Setting it to `true` is an explicit
  ## opt-in authorizing Cloudflare to charge the account's default payment
  ## method up to 30 days before domain expiry to renew the registration.
  ## Renewal pricing may change over time based on registry pricing.
  ## - `privacy_mode`: defaults to `redaction`.
  ##
  ## ### Premium domains
  ## Premium domain registration is not currently supported by this API.
  ## If `POST /domain-check` returns `tier: premium`, do not call this
  ## endpoint for that domain.
  ##
  ## ### Response behavior
  ## By default, the server holds the connection for a bounded, server-defined
  ## amount of time while the registration completes. Most registrations finish
  ## within this window and return `201 Created` with a completed workflow status.
  ##
  ## If the registration is still processing after this synchronous wait window,
  ## the server returns `202 Accepted`. Poll the URL in `links.self` to track
  ## progress.
  ##
  ## To skip the wait and receive an immediate `202`, send `Prefer: respond-async`.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/registrar/registrations", body)
  let body = await res.body
  case res.code
  of Http201:
    result = fromJson(body, types.RegistrarWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarRegistrationsDomainName*(client: CloudflareClient,
                                                           accountId: types.RegistrarIdentifier,
                                                           domainName: types.RegistrarDomainName): Future[types.RegistrarRegistrationResponseSingle] {.async.} =
  ## Returns the current state of a domain registration.
  ##
  ## This is the canonical read endpoint for a domain you own. It returns
  ## the full registration resource including current settings and expiration.
  ## When the registration resource is ready, both `created_at` and `expires_at`
  ## are present in the response.

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar/registrations/{domainName}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarRegistrationResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdRegistrarRegistrationsDomainName*(client: CloudflareClient,
                                                             accountId: types.RegistrarIdentifier,
                                                             domainName: types.RegistrarDomainName,
                                                             body: types.RegistrarRegistrationUpdateRequest): Future[types.RegistrarWorkflowStatusResponseSingle] {.async.} =
  ## Updates an existing domain registration.
  ##
  ## By default, the server holds the connection for a bounded, server-defined
  ## amount of time while the update completes. Most updates finish within this
  ## window and return `200 OK` with a completed workflow status.
  ##
  ## If the update is still processing after this synchronous wait window, the
  ## server returns `202 Accepted`. Poll the URL in `links.self` to track progress.
  ##
  ## To skip the wait and receive an immediate `202`, send `Prefer: respond-async`.
  ##
  ## This endpoint currently supports updating `auto_renew` only.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/registrar/registrations/{domainName}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarRegistrationsDomainNameContacts*(client: CloudflareClient,
                                                                   accountId: types.RegistrarIdentifier,
                                                                   domainName: types.RegistrarDomainName): Future[types.RegistrarRegistrationContactsResponseSingle] {.async.} =
  ## Returns the stored contacts for a domain registered with Cloudflare under
  ## this account.
  ##
  ## Roles without a stored contact are omitted. For example, if the domain has
  ## no technical contact, `result.contacts` omits the `technical` key.

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar/registrations/{domainName}/contacts")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarRegistrationContactsResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc patchAccountsAccountIdRegistrarRegistrationsDomainNameContacts*(client: CloudflareClient,
                                                                     accountId: types.RegistrarIdentifier,
                                                                     domainName: types.RegistrarDomainName,
                                                                     body: types.RegistrarRegistrationContactsUpdateRequest): Future[types.RegistrarRegistrationContactsUpdateStatusResponseSingle] {.async.} =
  ## Updates existing contacts for a domain registered with Cloudflare under
  ## this account.
  ##
  ## ### Request modes
  ##
  ## Choose one format for the `contacts` object:
  ##
  ## - **All contacts:** Put a partial contact directly under `contacts` to
  ## apply the same changes to every role that has a stored contact.
  ## - **Per role:** Put partial contacts under the keys for the roles you want
  ## to update: `registrant`, `administrator`, `technical`, or `billing`. Use
  ## `GET /accounts/{account_id}/registrar/registrations/{domain_name}/contacts`
  ## to see which roles exist. Adding and removing roles is not supported.
  ##
  ## You can send a full contact or just the fields you want to change, such as
  ## `phone` or `email`. Omitted fields keep their current values. Send `null`
  ## to clear `fax` or `postal_info.organization` where the registry allows it.
  ## Within `contacts`, empty objects, blank strings, and unknown fields are
  ## rejected.
  ##
  ## The server ignores unchanged fields. If the request would make no changes,
  ## the server returns `422 Unprocessable Entity`.
  ##
  ## ### Synchronous and asynchronous responses
  ##
  ## By default, the server waits a limited time for the update to finish. If
  ## it succeeds during that window, the server returns `200 OK`. Otherwise, an
  ## accepted update returns `202 Accepted`. Check `result.state` before polling
  ## the URL in `result.links.self`.
  ##
  ## Send `Prefer: respond-async` to skip the wait and receive `202 Accepted`
  ## immediately.
  ##
  ## ### Change of Registrant approval
  ##
  ## A material change to the registrant may require
  ## [Change of Registrant approval](https://developers.cloudflare.com/registrar/acco
  ## unt-options/domain-contact-updates/).
  ## When the state is `action_required` and `context.cor_status` is `pending`,
  ## a Change of Registrant request is sent to each email address in
  ## `context.confirmation_sent_to`. Each recipient must
  ## approve by `context.cor_expires_at`. No contact changes from this request
  ## are applied until all required approvals are received, including changes
  ## to other roles.

  let res = await client.httpPATCH(fmt"/accounts/{accountId}/registrar/registrations/{domainName}/contacts", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarRegistrationContactsUpdateStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdRegistrarRegistrationsDomainNameContactsUpdateCancel*(client: CloudflareClient,
                                                                                accountId: types.RegistrarIdentifier,
                                                                                domainName: types.RegistrarDomainName): Future[types.RegistrarRegistrationContactsUpdateStatusResponseSingle] {.async.} =
  ## Cancels an active contact update workflow while it is awaiting Change of
  ## Registrant approval. Send this request without a body.
  ##
  ## When cancellation finishes, the workflow has `state: failed`,
  ## `completed: true`, `context.cor_status: cancelled`, and
  ## `error.code: cor_cancelled`. The requested contact changes are not applied.
  ##
  ## If cancellation is still being finalized, the response is `202 Accepted`.
  ## Poll the workflow using the URL in `links.self` of the workflow response.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/registrar/registrations/{domainName}/contacts/update-cancel")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarRegistrationContactsUpdateStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarRegistrationsDomainNameContactsUpdateStatus*(client: CloudflareClient,
                                                                               accountId: types.RegistrarIdentifier,
                                                                               domainName: types.RegistrarDomainName): Future[types.RegistrarRegistrationContactsUpdateStatusResponseSingle] {.async.} =
  ## Returns the current status of a domain registration contact update
  ## workflow.
  ##
  ## If `PATCH /accounts/{account_id}/registrar/registrations/{domain_name}/contacts`
  ## returns `202 Accepted`, poll this endpoint using the URL in
  ## `result.links.self`.
  ##
  ## Poll this endpoint until the workflow reaches a terminal state or a
  ## state that requires user attention.
  ##
  ## **Terminal states:** `succeeded` and `failed` are terminal and always
  ## have `completed: true`.
  ##
  ## **Non-terminal states:**
  ##
  ## - `action_required` has `completed: false` and will not resolve on its
  ## own. The workflow is paused pending user intervention (specifically,
  ## awaiting Change of Registrant validation).
  ## - `blocked` has `completed: false` and indicates the workflow is waiting
  ## on a third party such as the extension registry.
  ## Continue polling while informing the user of the delay.
  ##
  ## Use increasing backoff between polls. When `state: blocked`, use a
  ## longer polling interval and do not poll indefinitely.
  ##
  ## A naive polling loop that only checks `completed` can run indefinitely
  ## when `state: action_required`. Break explicitly on `action_required`:
  ##
  ## ```js
  ## let status;
  ## do {
  ## await new Promise(r => setTimeout(r, 2000));
  ## status = await cloudflare.request({
  ## method: 'GET',
  ## path: reg.result.links.self,
  ## });
  ## } while (
  ## !status.result.completed &&
  ## status.result.state !== 'action_required'
  ## );
  ##
  ## if (status.result.state === 'action_required') {
  ## // Surface context.cor_status and context.confirmation_sent_to to the user.
  ## // Do not re-submit the request.
  ## }
  ## ```

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar/registrations/{domainName}/contacts/update-status")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarRegistrationContactsUpdateStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarRegistrationsDomainNameRegistrationStatus*(client: CloudflareClient,
                                                                             accountId: types.RegistrarIdentifier,
                                                                             domainName: types.RegistrarDomainName): Future[types.RegistrarWorkflowStatusResponseSingle] {.async.} =
  ## Returns the current status of a domain registration workflow.
  ##
  ## Use this endpoint to poll for completion when the POST response
  ## returned `202 Accepted`. The URL is provided in the `links.self`
  ## field of the workflow status response.
  ##
  ## Poll this endpoint until the workflow reaches a terminal state or a
  ## state that requires user attention.
  ##
  ## **Terminal states:** `succeeded` and `failed` are terminal and always
  ## have `completed: true`.
  ##
  ## **Non-terminal states:**
  ## - `action_required` has `completed: false` and will not resolve on its
  ## own. The workflow is paused pending user intervention.
  ## - `blocked` has `completed: false` and indicates the workflow is waiting
  ## on a third party such as the extension registry or losing registrar.
  ## Continue polling while informing the user of the delay.
  ##
  ## Use increasing backoff between polls. When `state: blocked`, use a
  ## longer polling interval and do not poll indefinitely.
  ##
  ## A naive polling loop that only checks `completed` can run indefinitely
  ## when `state: action_required`. Break explicitly on `action_required`:
  ##
  ## ```js
  ## let status;
  ## do {
  ## await new Promise(r => setTimeout(r, 2000));
  ## status = await cloudflare.request({
  ## method: 'GET',
  ## path: reg.result.links.self,
  ## });
  ## } while (
  ## !status.result.completed &&
  ## status.result.state !== 'action_required'
  ## );
  ##
  ## if (status.result.state === 'action_required') {
  ## // Surface context.action and context.confirmation_sent_to to the user.
  ## // Do not re-submit the registration request.
  ## }
  ## ```

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar/registrations/{domainName}/registration-status")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdRegistrarRegistrationsDomainNameUpdateStatus*(client: CloudflareClient,
                                                                       accountId: types.RegistrarIdentifier,
                                                                       domainName: types.RegistrarDomainName): Future[types.RegistrarWorkflowStatusResponseSingle] {.async.} =
  ## Returns the current status of a domain update workflow.
  ##
  ## Use this endpoint to poll for completion when the PATCH response
  ## returned `202 Accepted`. The URL is provided in the `links.self`
  ## field of the workflow status response.
  ##
  ## Poll this endpoint until the workflow reaches a terminal state or a
  ## state that requires user attention.
  ##
  ## Use increasing backoff between polls. When the workflow remains blocked
  ## on a third party, use a longer polling interval and do not poll indefinitely.

  let res = await client.httpGET(fmt"/accounts/{accountId}/registrar/registrations/{domainName}/update-status")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, types.RegistrarWorkflowStatusResponseSingle)
  else:
    raise newException(CloudflareClientError, body)
