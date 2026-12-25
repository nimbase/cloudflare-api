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
  PostAccountsAccountIdBrowserRenderingAccessibilityTreeRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    interesting_only: Option[bool]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    root: Option[string]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingAccessibilityTreeResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingBatchRequest = object
    browser: Option[string]
    content_use: Option[JsonNode]
    crawl_purposes: Option[seq[JsonNode]]
    formats: seq[string]
    max_age: Option[int64]
    options: Option[JsonNode]
    urls: seq[JsonNode]
  PostAccountsAccountIdBrowserRenderingBatchResponse* = object
    errors: seq[JsonNode]
    result: string
      ## Batch job ID.
    success: bool
      ## Response status.
  GetAccountsAccountIdBrowserRenderingBatchJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  DeleteAccountsAccountIdBrowserRenderingBatchJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingContentRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingContentResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: string
      ## HTML content.
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingCrawlResponse* = object
    errors: seq[JsonNode]
    result: string
      ## Crawl job ID.
    success: bool
      ## Response status.
  GetAccountsAccountIdBrowserRenderingCrawlJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  DeleteAccountsAccountIdBrowserRenderingCrawlJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingDevtoolsBrowserRequest = object
    guardrails: Option[JsonNode]
  PostAccountsAccountIdBrowserRenderingDevtoolsBrowserResponse* = object
    session_id: string
      ## Browser session ID.
    web_socket_debugger_url: string
      ## WebSocket URL for the session.
  DeleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdResponse* = object
    status: string
  GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetIdResponse* = object
    message: string
      ## Target activated.
  GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetIdResponse* = object
    message: string
      ## Target is closing.
  GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetIdResponse* = object
    description: string
      ## Target description.
    devtools_frontend_url: string
      ## DevTools frontend URL.
    id: string
      ## Target ID.
    title: string
      ## Title of the target.
    `type`: string
      ## Target type (page, background_page, worker, etc.).
    url: string
      ## URL of the target.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging this target.
  PutAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNewResponse* = object
    description: string
      ## Target description.
    devtools_frontend_url: string
      ## DevTools frontend URL.
    id: string
      ## Target ID.
    title: string
      ## Title of the target.
    `type`: string
      ## Target type (page, background_page, worker, etc.).
    url: string
      ## URL of the target.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging this target.
  GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocolResponse* = object
    domains: seq[JsonNode]
      ## List of protocol domains.
    version: JsonNode
      ## Protocol version.
  GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersionResponse* = object
    browser: string
      ## Browser name and version.
    protocol_version: string
      ## Chrome DevTools Protocol version.
    user_agent: string
      ## User agent string.
    v8_version: string
      ## V8 JavaScript engine version.
    web_kit_version: string
      ## WebKit version.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging the browser.
  PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewRequest = object
    expires_in_ms: Option[float64]
    guardrails: Option[JsonNode]
    mode: Option[string]
    target_id: Option[string]
  PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewResponse* = object
    devtools_frontend_url: string
      ## URL to open the live view in a browser
    id: string
      ## Target ID
    options: JsonNode
    web_socket_debugger_url: string
      ## WebSocket URL for CDP connection
  GetAccountsAccountIdBrowserRenderingDevtoolsSessionSessionIdResponse* = object
    close_reason: float64
      ## Reason code for session closure.
    close_reason_text: string
      ## Human-readable close reason.
    connection_end_time: float64
      ## Connection end time.
    connection_id: string
      ## Connection ID.
    connection_start_time: float64
      ## Connection start time.
    devtools_frontend_url: string
      ## DevTools frontend URL.
    end_time: float64
      ## Session end time.
    last_updated: float64
      ## Last updated timestamp.
    session_id: string
      ## Session ID.
    start_time: float64
      ## Session start time.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging this target.
  PostAccountsAccountIdBrowserRenderingJsonRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    custom_ai: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    prompt: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    response_format: Option[JsonNode]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingJsonResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingLinksRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    exclude_external_links: Option[bool]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    visible_links_only: Option[bool]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingLinksResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: seq[string]
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingMarkdownRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingMarkdownResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: string
      ## Markdown content. Prefixed with YAML frontmatter (e.g. `title`) when the page
      ## provides that metadata.
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingPdfRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    pdf_options: Option[JsonNode]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  GetAccountsAccountIdBrowserRenderingRecordingSessionIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingScrapeRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    elements: seq[JsonNode]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingScrapeResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: seq[JsonNode]
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingScreenshotRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    screenshot_options: Option[JsonNode]
    scroll_page: Option[bool]
    selector: Option[string]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingScreenshotResponse* = object
    errors: seq[JsonNode]
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRenderingScriptRequest = object
    code: string
    library: Option[string]
    timeout: Option[int64]
  PostAccountsAccountIdBrowserRenderingScriptResponse* = object
    meta: JsonNode
    result: JsonNode
      ## The script's return value, or null when it returned nothing. Arrays nested
      ## inside arrays are also returned, but this schema does not describe them.
    success: bool
  PostAccountsAccountIdBrowserRenderingScriptSessionIdRequest = object
    code: string
    library: Option[string]
    target_id: Option[string]
    timeout: Option[int64]
  PostAccountsAccountIdBrowserRenderingScriptSessionIdResponse* = object
    meta: JsonNode
    result: JsonNode
      ## The script's return value, or null when it returned nothing. Arrays nested
      ## inside arrays are also returned, but this schema does not describe them.
    success: bool
  PostAccountsAccountIdBrowserRenderingSnapshotRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    custom_ai: Option[seq[JsonNode]]
    elements: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    exclude_external_links: Option[bool]
    formats: Option[seq[string]]
    goto_options: Option[JsonNode]
    html: Option[string]
    interesting_only: Option[bool]
    pdf_options: Option[JsonNode]
    prompt: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    response_format: Option[JsonNode]
    root: Option[string]
    screenshot_options: Option[JsonNode]
    scroll_page: Option[bool]
    selector: Option[string]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    visible_links_only: Option[bool]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRenderingSnapshotResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunAccessibilityTreeRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    interesting_only: Option[bool]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    root: Option[string]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunAccessibilityTreeResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunBatchRequest = object
    browser: Option[string]
    content_use: Option[JsonNode]
    crawl_purposes: Option[seq[JsonNode]]
    formats: seq[string]
    max_age: Option[int64]
    options: Option[JsonNode]
    urls: seq[JsonNode]
  PostAccountsAccountIdBrowserRunBatchResponse* = object
    errors: seq[JsonNode]
    result: string
      ## Batch job ID.
    success: bool
      ## Response status.
  GetAccountsAccountIdBrowserRunBatchJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  DeleteAccountsAccountIdBrowserRunBatchJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunContentRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunContentResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: string
      ## HTML content.
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunCrawlResponse* = object
    errors: seq[JsonNode]
    result: string
      ## Crawl job ID.
    success: bool
      ## Response status.
  GetAccountsAccountIdBrowserRunCrawlJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  DeleteAccountsAccountIdBrowserRunCrawlJobIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunDevtoolsBrowserRequest = object
    guardrails: Option[JsonNode]
  PostAccountsAccountIdBrowserRunDevtoolsBrowserResponse* = object
    session_id: string
      ## Browser session ID.
    web_socket_debugger_url: string
      ## WebSocket URL for the session.
  DeleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdResponse* = object
    status: string
  GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetIdResponse* = object
    message: string
      ## Target activated.
  GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetIdResponse* = object
    message: string
      ## Target is closing.
  GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetIdResponse* = object
    description: string
      ## Target description.
    devtools_frontend_url: string
      ## DevTools frontend URL.
    id: string
      ## Target ID.
    title: string
      ## Title of the target.
    `type`: string
      ## Target type (page, background_page, worker, etc.).
    url: string
      ## URL of the target.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging this target.
  PutAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNewResponse* = object
    description: string
      ## Target description.
    devtools_frontend_url: string
      ## DevTools frontend URL.
    id: string
      ## Target ID.
    title: string
      ## Title of the target.
    `type`: string
      ## Target type (page, background_page, worker, etc.).
    url: string
      ## URL of the target.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging this target.
  GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocolResponse* = object
    domains: seq[JsonNode]
      ## List of protocol domains.
    version: JsonNode
      ## Protocol version.
  GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersionResponse* = object
    browser: string
      ## Browser name and version.
    protocol_version: string
      ## Chrome DevTools Protocol version.
    user_agent: string
      ## User agent string.
    v8_version: string
      ## V8 JavaScript engine version.
    web_kit_version: string
      ## WebKit version.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging the browser.
  PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewRequest = object
    expires_in_ms: Option[float64]
    guardrails: Option[JsonNode]
    mode: Option[string]
    target_id: Option[string]
  PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewResponse* = object
    devtools_frontend_url: string
      ## URL to open the live view in a browser
    id: string
      ## Target ID
    options: JsonNode
    web_socket_debugger_url: string
      ## WebSocket URL for CDP connection
  GetAccountsAccountIdBrowserRunDevtoolsSessionSessionIdResponse* = object
    close_reason: float64
      ## Reason code for session closure.
    close_reason_text: string
      ## Human-readable close reason.
    connection_end_time: float64
      ## Connection end time.
    connection_id: string
      ## Connection ID.
    connection_start_time: float64
      ## Connection start time.
    devtools_frontend_url: string
      ## DevTools frontend URL.
    end_time: float64
      ## Session end time.
    last_updated: float64
      ## Last updated timestamp.
    session_id: string
      ## Session ID.
    start_time: float64
      ## Session start time.
    web_socket_debugger_url: string
      ## WebSocket URL for debugging this target.
  PostAccountsAccountIdBrowserRunJsonRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    custom_ai: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    prompt: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    response_format: Option[JsonNode]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunJsonResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunLinksRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    exclude_external_links: Option[bool]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    visible_links_only: Option[bool]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunLinksResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: seq[string]
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunMarkdownRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunMarkdownResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: string
      ## Markdown content. Prefixed with YAML frontmatter (e.g. `title`) when the page
      ## provides that metadata.
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunPdfRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    pdf_options: Option[JsonNode]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  GetAccountsAccountIdBrowserRunRecordingSessionIdResponse* = object
    errors: seq[JsonNode]
    result: JsonNode
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunScrapeRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    elements: seq[JsonNode]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunScrapeResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: seq[JsonNode]
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunScreenshotRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    goto_options: Option[JsonNode]
    html: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    screenshot_options: Option[JsonNode]
    scroll_page: Option[bool]
    selector: Option[string]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunScreenshotResponse* = object
    errors: seq[JsonNode]
    success: bool
      ## Response status.
  PostAccountsAccountIdBrowserRunScriptRequest = object
    code: string
    library: Option[string]
    timeout: Option[int64]
  PostAccountsAccountIdBrowserRunScriptResponse* = object
    meta: JsonNode
    result: JsonNode
      ## The script's return value, or null when it returned nothing. Arrays nested
      ## inside arrays are also returned, but this schema does not describe them.
    success: bool
  PostAccountsAccountIdBrowserRunScriptSessionIdRequest = object
    code: string
    library: Option[string]
    target_id: Option[string]
    timeout: Option[int64]
  PostAccountsAccountIdBrowserRunScriptSessionIdResponse* = object
    meta: JsonNode
    result: JsonNode
      ## The script's return value, or null when it returned nothing. Arrays nested
      ## inside arrays are also returned, but this schema does not describe them.
    success: bool
  PostAccountsAccountIdBrowserRunSnapshotRequest = object
    action_timeout: Option[float64]
    add_script_tag: Option[seq[JsonNode]]
    add_style_tag: Option[seq[JsonNode]]
    allow_request_pattern: Option[seq[string]]
    allow_resource_types: Option[seq[JsonNode]]
    authenticate: Option[JsonNode]
    best_attempt: Option[bool]
    cookies: Option[seq[JsonNode]]
    custom_ai: Option[seq[JsonNode]]
    elements: Option[seq[JsonNode]]
    emulate_media_type: Option[string]
    exclude_external_links: Option[bool]
    formats: Option[seq[string]]
    goto_options: Option[JsonNode]
    html: Option[string]
    interesting_only: Option[bool]
    pdf_options: Option[JsonNode]
    prompt: Option[string]
    reject_request_pattern: Option[seq[string]]
    reject_resource_types: Option[seq[JsonNode]]
    response_format: Option[JsonNode]
    root: Option[string]
    screenshot_options: Option[JsonNode]
    scroll_page: Option[bool]
    selector: Option[string]
    set_extra_h_t_t_p_headers: Option[JsonNode]
    set_java_script_enabled: Option[bool]
    url: Option[string]
    user_agent: Option[string]
    viewport: Option[JsonNode]
    visible_links_only: Option[bool]
    wait_for_selector: Option[JsonNode]
    wait_for_timeout: Option[float64]
  PostAccountsAccountIdBrowserRunSnapshotResponse* = object
    errors: seq[JsonNode]
    meta: JsonNode
    result: JsonNode
    success: bool
      ## Response status.
  BrapiBrowserOption* = enum
    browserKitesurf = "kitesurf"

  BrapiStatusOption* = enum
    statusQueued = "queued"
    statusErrored = "errored"
    statusCompleted = "completed"
    statusDisallowed = "disallowed"
    statusSkipped = "skipped"
    statusCancelled = "cancelled"


proc postAccountsAccountIdBrowserRenderingAccessibilityTree*(client: CloudflareClient,
                                                             accountId: string,
                                                             cacheTTL: float64 = default(float64),
                                                             browser: BrapiBrowserOption = browserKitesurf,
                                                             body: PostAccountsAccountIdBrowserRenderingAccessibilityTreeRequest): Future[PostAccountsAccountIdBrowserRenderingAccessibilityTreeResponse] {.async.} =
  ## Returns the page's accessibility tree. Use `interestingOnly` to only return
  ## semantically meaningful nodes; use `root` to scope the tree to a
  ## CSS-selector-anchored subtree. Control page loading with `gotoOptions` and
  ## `waitFor*` options.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/accessibilityTree", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingAccessibilityTreeResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingBatch*(client: CloudflareClient,
                                                 accountId: string,
                                                 body: PostAccountsAccountIdBrowserRenderingBatchRequest): Future[PostAccountsAccountIdBrowserRenderingBatchResponse] {.async.} =
  ## Starts an asynchronous batch job that renders each supplied URL and returns the
  ## requested formats.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/batch", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingBatchResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingBatchJobId*(client: CloudflareClient,
                                                     accountId: string,
                                                     jobId: string,
                                                     status: BrapiStatusOption = statusQueued,
                                                     cursor: string = default(string),
                                                     limit: int64 = 50): Future[GetAccountsAccountIdBrowserRenderingBatchJobIdResponse] {.async.} =
  ## Returns the status and paginated records of a batch job.

  var q = initOrderedTable[string, string]()
  q["status"] = $status
  q["cursor"] = $cursor
  q["limit"] = $limit
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/batch/{jobId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingBatchJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserRenderingBatchJobId*(client: CloudflareClient,
                                                        accountId: string,
                                                        jobId: string): Future[DeleteAccountsAccountIdBrowserRenderingBatchJobIdResponse] {.async.} =
  ## Cancels a running batch job and stops all queued tasks. Idempotent: cancelling
  ## an already-ended job returns 200 with its current status.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-rendering/batch/{jobId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserRenderingBatchJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingBatchJobIdRecordsRecordIdFormat*(client: CloudflareClient,
                                                                          accountId: string,
                                                                          jobId: string,
                                                                          recordId: int64,
                                                                          format: Format): Future[string] {.async.} =
  ## Streams the raw stored output for a single format of a batch record.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/batch/{jobId}/records/{recordId}/{format}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, string)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingContent*(client: CloudflareClient,
                                                   accountId: string,
                                                   cacheTTL: float64 = default(float64),
                                                   browser: BrapiBrowserOption = browserKitesurf,
                                                   body: PostAccountsAccountIdBrowserRenderingContentRequest): Future[PostAccountsAccountIdBrowserRenderingContentResponse] {.async.} =
  ## Fetches rendered HTML content from provided URL or HTML. Check available options
  ## like `gotoOptions` and `waitFor*` to control page load behaviour.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/content", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingContentResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingCrawl*(client: CloudflareClient,
                                                 accountId: string,
                                                 cacheTTL: float64 = default(float64)): Future[PostAccountsAccountIdBrowserRenderingCrawlResponse] {.async.} =
  ## Starts a crawl job for the provided URL and its children. Check available
  ## options like `gotoOptions` and `waitFor*` to control page load behaviour.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/crawl", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingCrawlResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingCrawlJobId*(client: CloudflareClient,
                                                     accountId: string,
                                                     jobId: string,
                                                     cacheTTL: float64 = default(float64),
                                                     status: BrapiStatusOption = statusQueued,
                                                     cursor: float64 = default(float64),
                                                     limit: float64 = default(float64)): Future[GetAccountsAccountIdBrowserRenderingCrawlJobIdResponse] {.async.} =
  ## Returns the result of a crawl job.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["status"] = $status
  q["cursor"] = $cursor
  q["limit"] = $limit
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/crawl/{jobId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingCrawlJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserRenderingCrawlJobId*(client: CloudflareClient,
                                                        accountId: string,
                                                        jobId: string): Future[DeleteAccountsAccountIdBrowserRenderingCrawlJobIdResponse] {.async.} =
  ## Cancels an ongoing crawl job by setting its status to cancelled and stopping all
  ## queued URLs.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-rendering/crawl/{jobId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserRenderingCrawlJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingCrawlJobIdRecordsRecordIdFormat*(client: CloudflareClient,
                                                                          accountId: string,
                                                                          jobId: string,
                                                                          recordId: int64,
                                                                          format: Format): Future[string] {.async.} =
  ## Streams the raw stored output for a single format of a crawl record.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/crawl/{jobId}/records/{recordId}/{format}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, string)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingDevtoolsBrowser*(client: CloudflareClient,
                                                           accountId: string,
                                                           keepAlive: float64 = default(float64),
                                                           lab: bool = false,
                                                           targets: bool = false,
                                                           liveViewUrlExpiresInMs: float64 = default(float64),
                                                           recording: bool = false,
                                                           body: PostAccountsAccountIdBrowserRenderingDevtoolsBrowserRequest): Future[PostAccountsAccountIdBrowserRenderingDevtoolsBrowserResponse] {.async.} =
  ## Acquires a browser and returns its session ID and websocket URL. Optionally
  ## accepts a JSON body with session guardrails to restrict outbound HTTP/S traffic.

  var q = initOrderedTable[string, string]()
  q["keep_alive"] = $keepAlive
  q["lab"] = $lab
  q["targets"] = $targets
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  q["recording"] = $recording
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/devtools/browser", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingDevtoolsBrowserResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionId*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      sessionId: string): Future[DeleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdResponse] {.async.} =
  ## Closes an existing browser session.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJson*(client: CloudflareClient,
                                                                       accountId: string,
                                                                       sessionId: string,
                                                                       liveViewUrlExpiresInMs: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## Returns a list of all debuggable targets including tabs, pages, service workers,
  ## and other browser contexts.

  var q = initOrderedTable[string, string]()
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetId*(client: CloudflareClient,
                                                                                       sessionId: string,
                                                                                       accountId: string,
                                                                                       targetId: string): Future[GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetIdResponse] {.async.} =
  ## Activates (brings to front) a specific browser target by its ID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/activate/{targetId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonActivateTargetIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetId*(client: CloudflareClient,
                                                                                    sessionId: string,
                                                                                    accountId: string,
                                                                                    targetId: string): Future[GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetIdResponse] {.async.} =
  ## Closes a specific browser target (tab, page, etc.) by its ID. Returns 'Target is
  ## closing' on success or an error if the target is not found.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/close/{targetId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonCloseTargetIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonList*(client: CloudflareClient,
                                                                           accountId: string,
                                                                           sessionId: string,
                                                                           liveViewUrlExpiresInMs: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## Returns a list of all debuggable targets including tabs, pages, service workers,
  ## and other browser contexts.

  var q = initOrderedTable[string, string]()
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/list", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetId*(client: CloudflareClient,
                                                                                   accountId: string,
                                                                                   sessionId: string,
                                                                                   targetId: string): Future[GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetIdResponse] {.async.} =
  ## Returns the debuggable target with the given ID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/list/{targetId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonListTargetIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNew*(client: CloudflareClient,
                                                                          accountId: string,
                                                                          sessionId: string,
                                                                          url: string = default(string),
                                                                          liveViewUrlExpiresInMs: float64 = default(float64)): Future[PutAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNewResponse] {.async.} =
  ## Opens a new tab in the browser. Optionally specify a URL to navigate to.

  var q = initOrderedTable[string, string]()
  q["url"] = $url
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  let res = await client.httpPUT(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/new", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonNewResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocol*(client: CloudflareClient,
                                                                               accountId: string,
                                                                               sessionId: string): Future[GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocolResponse] {.async.} =
  ## Returns the complete Chrome DevTools Protocol schema including all domains,
  ## commands, events, and types. This schema describes the entire CDP API surface.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/protocol")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonProtocolResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersion*(client: CloudflareClient,
                                                                              accountId: string,
                                                                              sessionId: string): Future[GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersionResponse] {.async.} =
  ## Get browser version metadata.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/json/version")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdJsonVersionResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveView*(client: CloudflareClient,
                                                                            accountId: string,
                                                                            sessionId: string,
                                                                            body: PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewRequest): Future[PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewResponse] {.async.} =
  ## Generates time-limited URLs to view a remote browser session. Set `guardrails: {
  ## mode: 'readonly' }` to create a view-only link.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/devtools/browser/{sessionId}/live_view", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingDevtoolsBrowserSessionIdLiveViewResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsSession*(client: CloudflareClient,
                                                          accountId: string,
                                                          limit: float64 = default(float64),
                                                          offset: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## List active browser sessions.

  var q = initOrderedTable[string, string]()
  q["limit"] = $limit
  q["offset"] = $offset
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/session", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingDevtoolsSessionSessionId*(client: CloudflareClient,
                                                                   accountId: string,
                                                                   sessionId: string): Future[GetAccountsAccountIdBrowserRenderingDevtoolsSessionSessionIdResponse] {.async.} =
  ## Get details for a specific browser session.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/devtools/session/{sessionId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingDevtoolsSessionSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingJson*(client: CloudflareClient,
                                                accountId: string,
                                                cacheTTL: float64 = default(float64),
                                                browser: BrapiBrowserOption = browserKitesurf,
                                                body: PostAccountsAccountIdBrowserRenderingJsonRequest): Future[PostAccountsAccountIdBrowserRenderingJsonResponse] {.async.} =
  ## Gets json from a webpage from a provided URL or HTML. Pass `prompt` or `schema`
  ## in the body. Control page loading with `gotoOptions` and `waitFor*` options.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/json", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingJsonResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingLinks*(client: CloudflareClient,
                                                 accountId: string,
                                                 cacheTTL: float64 = default(float64),
                                                 browser: BrapiBrowserOption = browserKitesurf,
                                                 body: PostAccountsAccountIdBrowserRenderingLinksRequest): Future[PostAccountsAccountIdBrowserRenderingLinksResponse] {.async.} =
  ## Get links from a web page.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/links", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingLinksResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingMarkdown*(client: CloudflareClient,
                                                    accountId: string,
                                                    cacheTTL: float64 = default(float64),
                                                    browser: BrapiBrowserOption = browserKitesurf,
                                                    body: PostAccountsAccountIdBrowserRenderingMarkdownRequest): Future[PostAccountsAccountIdBrowserRenderingMarkdownResponse] {.async.} =
  ## Gets markdown of a webpage from provided URL or HTML. Control page loading with
  ## `gotoOptions` and `waitFor*` options.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/markdown", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingMarkdownResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingPdf*(client: CloudflareClient,
                                               accountId: string,
                                               cacheTTL: float64 = default(float64),
                                               browser: BrapiBrowserOption = browserKitesurf,
                                               body: PostAccountsAccountIdBrowserRenderingPdfRequest): Future[AsyncResponse] {.async.} =
  ## Fetches rendered PDF from provided URL or HTML. Check available options like
  ## `gotoOptions` and `waitFor*` to control page load behaviour.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/pdf", q)
  return res

proc getAccountsAccountIdBrowserRenderingRecordingSessionId*(client: CloudflareClient,
                                                             accountId: string,
                                                             sessionId: string): Future[GetAccountsAccountIdBrowserRenderingRecordingSessionIdResponse] {.async.} =
  ## Returns the recording data for a given session as a dictionary of events per
  ## targetId.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/recording/{sessionId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRenderingRecordingSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRenderingRecordingSessionIdNetwork*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    sessionId: string,
                                                                    format: string = default(string),
                                                                    target: string): Future[JsonNode] {.async.} =
  ## Returns network recording events for the requested target ID. Use ?format=har
  ## for a HAR JSON document.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  q["target"] = $target
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-rendering/recording/{sessionId}/network", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingScrape*(client: CloudflareClient,
                                                  accountId: string,
                                                  cacheTTL: float64 = default(float64),
                                                  browser: BrapiBrowserOption = browserKitesurf,
                                                  body: PostAccountsAccountIdBrowserRenderingScrapeRequest): Future[PostAccountsAccountIdBrowserRenderingScrapeResponse] {.async.} =
  ## Get meta attributes like height, width, text and others of selected elements.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/scrape", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingScrapeResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingScreenshot*(client: CloudflareClient,
                                                      accountId: string,
                                                      cacheTTL: float64 = default(float64),
                                                      browser: BrapiBrowserOption = browserKitesurf,
                                                      body: PostAccountsAccountIdBrowserRenderingScreenshotRequest): Future[PostAccountsAccountIdBrowserRenderingScreenshotResponse] {.async.} =
  ## Takes a screenshot of a webpage from provided URL or HTML. Control page loading
  ## with `gotoOptions` and `waitFor*` options. Customize screenshots with
  ## `viewport`, `fullPage`, `clip` and others.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/screenshot", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingScreenshotResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingScript*(client: CloudflareClient,
                                                  accountId: string,
                                                  keepAlive: float64 = default(float64),
                                                  lab: bool = false,
                                                  recording: bool = false,
                                                  browser: BrapiBrowserOption = browserKitesurf,
                                                  body: PostAccountsAccountIdBrowserRenderingScriptRequest): Future[PostAccountsAccountIdBrowserRenderingScriptResponse] {.async.} =
  ## Acquires a browser session and runs the provided code in it. The session stays
  ## open for reuse; close it with `DELETE /devtools/browser/:sessionId` or
  ## `browser.close()`, otherwise it ends at the idle timeout.

  var q = initOrderedTable[string, string]()
  q["keep_alive"] = $keepAlive
  q["lab"] = $lab
  q["recording"] = $recording
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/script", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingScriptResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingScriptSessionId*(client: CloudflareClient,
                                                           accountId: string,
                                                           sessionId: string,
                                                           body: PostAccountsAccountIdBrowserRenderingScriptSessionIdRequest): Future[PostAccountsAccountIdBrowserRenderingScriptSessionIdResponse] {.async.} =
  ## Runs the provided code in an existing browser session. The session stays open;
  ## close it with `DELETE /devtools/browser/:sessionId` or `browser.close()`,
  ## otherwise it ends at the idle timeout.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/script/{sessionId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingScriptSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRenderingSnapshot*(client: CloudflareClient,
                                                    accountId: string,
                                                    cacheTTL: float64 = default(float64),
                                                    browser: BrapiBrowserOption = browserKitesurf,
                                                    body: PostAccountsAccountIdBrowserRenderingSnapshotRequest): Future[PostAccountsAccountIdBrowserRenderingSnapshotResponse] {.async.} =
  ## Capture at least two formats from one prepared page: HTML, screenshot, Markdown,
  ## accessibility tree, PDF, links, scrape, or JSON. Defaults to HTML and
  ## screenshot. Format-specific options use the same fields as standalone actions.
  ## Scrape requires elements. JSON snapshots share one actionTimeout budget across
  ## navigation, captures, retries, and AI (default 60 seconds, maximum 120 seconds).
  ## Other snapshots retain existing timeout behavior. Formats use a fixed capture
  ## order, not array order; a live page may change between captures. Any format
  ## failure fails the request.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-rendering/snapshot", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRenderingSnapshotResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunAccessibilityTree*(client: CloudflareClient,
                                                       accountId: string,
                                                       cacheTTL: float64 = default(float64),
                                                       browser: BrapiBrowserOption = browserKitesurf,
                                                       body: PostAccountsAccountIdBrowserRunAccessibilityTreeRequest): Future[PostAccountsAccountIdBrowserRunAccessibilityTreeResponse] {.async.} =
  ## Returns the page's accessibility tree. Use `interestingOnly` to only return
  ## semantically meaningful nodes; use `root` to scope the tree to a
  ## CSS-selector-anchored subtree. Control page loading with `gotoOptions` and
  ## `waitFor*` options.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/accessibilityTree", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunAccessibilityTreeResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunBatch*(client: CloudflareClient,
                                           accountId: string,
                                           body: PostAccountsAccountIdBrowserRunBatchRequest): Future[PostAccountsAccountIdBrowserRunBatchResponse] {.async.} =
  ## Starts an asynchronous batch job that renders each supplied URL and returns the
  ## requested formats.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/batch", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunBatchResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunBatchJobId*(client: CloudflareClient,
                                               accountId: string, jobId: string,
                                               status: BrapiStatusOption = statusQueued,
                                               cursor: string = default(string),
                                               limit: int64 = 50): Future[GetAccountsAccountIdBrowserRunBatchJobIdResponse] {.async.} =
  ## Returns the status and paginated records of a batch job.

  var q = initOrderedTable[string, string]()
  q["status"] = $status
  q["cursor"] = $cursor
  q["limit"] = $limit
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/batch/{jobId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunBatchJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserRunBatchJobId*(client: CloudflareClient,
                                                  accountId: string,
                                                  jobId: string): Future[DeleteAccountsAccountIdBrowserRunBatchJobIdResponse] {.async.} =
  ## Cancels a running batch job and stops all queued tasks. Idempotent: cancelling
  ## an already-ended job returns 200 with its current status.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-run/batch/{jobId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserRunBatchJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunBatchJobIdRecordsRecordIdFormat*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    jobId: string,
                                                                    recordId: int64,
                                                                    format: Format): Future[string] {.async.} =
  ## Streams the raw stored output for a single format of a batch record.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/batch/{jobId}/records/{recordId}/{format}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, string)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunContent*(client: CloudflareClient,
                                             accountId: string,
                                             cacheTTL: float64 = default(float64),
                                             browser: BrapiBrowserOption = browserKitesurf,
                                             body: PostAccountsAccountIdBrowserRunContentRequest): Future[PostAccountsAccountIdBrowserRunContentResponse] {.async.} =
  ## Fetches rendered HTML content from provided URL or HTML. Check available options
  ## like `gotoOptions` and `waitFor*` to control page load behaviour.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/content", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunContentResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunCrawl*(client: CloudflareClient,
                                           accountId: string,
                                           cacheTTL: float64 = default(float64)): Future[PostAccountsAccountIdBrowserRunCrawlResponse] {.async.} =
  ## Starts a crawl job for the provided URL and its children. Check available
  ## options like `gotoOptions` and `waitFor*` to control page load behaviour.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/crawl", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunCrawlResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunCrawlJobId*(client: CloudflareClient,
                                               accountId: string, jobId: string,
                                               cacheTTL: float64 = default(float64),
                                               status: BrapiStatusOption = statusQueued,
                                               cursor: float64 = default(float64),
                                               limit: float64 = default(float64)): Future[GetAccountsAccountIdBrowserRunCrawlJobIdResponse] {.async.} =
  ## Returns the result of a crawl job.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["status"] = $status
  q["cursor"] = $cursor
  q["limit"] = $limit
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/crawl/{jobId}", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunCrawlJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserRunCrawlJobId*(client: CloudflareClient,
                                                  accountId: string,
                                                  jobId: string): Future[DeleteAccountsAccountIdBrowserRunCrawlJobIdResponse] {.async.} =
  ## Cancels an ongoing crawl job by setting its status to cancelled and stopping all
  ## queued URLs.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-run/crawl/{jobId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserRunCrawlJobIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunCrawlJobIdRecordsRecordIdFormat*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    jobId: string,
                                                                    recordId: int64,
                                                                    format: Format): Future[string] {.async.} =
  ## Streams the raw stored output for a single format of a crawl record.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/crawl/{jobId}/records/{recordId}/{format}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, string)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunDevtoolsBrowser*(client: CloudflareClient,
                                                     accountId: string,
                                                     keepAlive: float64 = default(float64),
                                                     lab: bool = false,
                                                     targets: bool = false,
                                                     liveViewUrlExpiresInMs: float64 = default(float64),
                                                     recording: bool = false,
                                                     body: PostAccountsAccountIdBrowserRunDevtoolsBrowserRequest): Future[PostAccountsAccountIdBrowserRunDevtoolsBrowserResponse] {.async.} =
  ## Acquires a browser and returns its session ID and websocket URL. Optionally
  ## accepts a JSON body with session guardrails to restrict outbound HTTP/S traffic.

  var q = initOrderedTable[string, string]()
  q["keep_alive"] = $keepAlive
  q["lab"] = $lab
  q["targets"] = $targets
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  q["recording"] = $recording
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/devtools/browser", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunDevtoolsBrowserResponse)
  else:
    raise newException(CloudflareClientError, body)

proc deleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionId*(client: CloudflareClient,
                                                                accountId: string,
                                                                sessionId: string): Future[DeleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdResponse] {.async.} =
  ## Closes an existing browser session.

  let res = await client.httpDELETE(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, DeleteAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJson*(client: CloudflareClient,
                                                                 accountId: string,
                                                                 sessionId: string,
                                                                 liveViewUrlExpiresInMs: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## Returns a list of all debuggable targets including tabs, pages, service workers,
  ## and other browser contexts.

  var q = initOrderedTable[string, string]()
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetId*(client: CloudflareClient,
                                                                                 sessionId: string,
                                                                                 accountId: string,
                                                                                 targetId: string): Future[GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetIdResponse] {.async.} =
  ## Activates (brings to front) a specific browser target by its ID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/activate/{targetId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonActivateTargetIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetId*(client: CloudflareClient,
                                                                              sessionId: string,
                                                                              accountId: string,
                                                                              targetId: string): Future[GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetIdResponse] {.async.} =
  ## Closes a specific browser target (tab, page, etc.) by its ID. Returns 'Target is
  ## closing' on success or an error if the target is not found.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/close/{targetId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonCloseTargetIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonList*(client: CloudflareClient,
                                                                     accountId: string,
                                                                     sessionId: string,
                                                                     liveViewUrlExpiresInMs: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## Returns a list of all debuggable targets including tabs, pages, service workers,
  ## and other browser contexts.

  var q = initOrderedTable[string, string]()
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/list", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetId*(client: CloudflareClient,
                                                                             accountId: string,
                                                                             sessionId: string,
                                                                             targetId: string): Future[GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetIdResponse] {.async.} =
  ## Returns the debuggable target with the given ID.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/list/{targetId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonListTargetIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc putAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNew*(client: CloudflareClient,
                                                                    accountId: string,
                                                                    sessionId: string,
                                                                    url: string = default(string),
                                                                    liveViewUrlExpiresInMs: float64 = default(float64)): Future[PutAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNewResponse] {.async.} =
  ## Opens a new tab in the browser. Optionally specify a URL to navigate to.

  var q = initOrderedTable[string, string]()
  q["url"] = $url
  q["liveViewUrlExpiresInMs"] = $liveViewUrlExpiresInMs
  let res = await client.httpPUT(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/new", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PutAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonNewResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocol*(client: CloudflareClient,
                                                                         accountId: string,
                                                                         sessionId: string): Future[GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocolResponse] {.async.} =
  ## Returns the complete Chrome DevTools Protocol schema including all domains,
  ## commands, events, and types. This schema describes the entire CDP API surface.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/protocol")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonProtocolResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersion*(client: CloudflareClient,
                                                                        accountId: string,
                                                                        sessionId: string): Future[GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersionResponse] {.async.} =
  ## Get browser version metadata.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/json/version")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdJsonVersionResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveView*(client: CloudflareClient,
                                                                      accountId: string,
                                                                      sessionId: string,
                                                                      body: PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewRequest): Future[PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewResponse] {.async.} =
  ## Generates time-limited URLs to view a remote browser session. Set `guardrails: {
  ## mode: 'readonly' }` to create a view-only link.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/devtools/browser/{sessionId}/live_view", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunDevtoolsBrowserSessionIdLiveViewResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsSession*(client: CloudflareClient,
                                                    accountId: string,
                                                    limit: float64 = default(float64),
                                                    offset: float64 = default(float64)): Future[seq[JsonNode]] {.async.} =
  ## List active browser sessions.

  var q = initOrderedTable[string, string]()
  q["limit"] = $limit
  q["offset"] = $offset
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/session", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, seq[JsonNode])
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunDevtoolsSessionSessionId*(client: CloudflareClient,
                                                             accountId: string,
                                                             sessionId: string): Future[GetAccountsAccountIdBrowserRunDevtoolsSessionSessionIdResponse] {.async.} =
  ## Get details for a specific browser session.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/devtools/session/{sessionId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunDevtoolsSessionSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunJson*(client: CloudflareClient,
                                          accountId: string,
                                          cacheTTL: float64 = default(float64),
                                          browser: BrapiBrowserOption = browserKitesurf,
                                          body: PostAccountsAccountIdBrowserRunJsonRequest): Future[PostAccountsAccountIdBrowserRunJsonResponse] {.async.} =
  ## Gets json from a webpage from a provided URL or HTML. Pass `prompt` or `schema`
  ## in the body. Control page loading with `gotoOptions` and `waitFor*` options.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/json", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunJsonResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunLinks*(client: CloudflareClient,
                                           accountId: string,
                                           cacheTTL: float64 = default(float64),
                                           browser: BrapiBrowserOption = browserKitesurf,
                                           body: PostAccountsAccountIdBrowserRunLinksRequest): Future[PostAccountsAccountIdBrowserRunLinksResponse] {.async.} =
  ## Get links from a web page.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/links", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunLinksResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunMarkdown*(client: CloudflareClient,
                                              accountId: string,
                                              cacheTTL: float64 = default(float64),
                                              browser: BrapiBrowserOption = browserKitesurf,
                                              body: PostAccountsAccountIdBrowserRunMarkdownRequest): Future[PostAccountsAccountIdBrowserRunMarkdownResponse] {.async.} =
  ## Gets markdown of a webpage from provided URL or HTML. Control page loading with
  ## `gotoOptions` and `waitFor*` options.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/markdown", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunMarkdownResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunPdf*(client: CloudflareClient,
                                         accountId: string,
                                         cacheTTL: float64 = default(float64),
                                         browser: BrapiBrowserOption = browserKitesurf,
                                         body: PostAccountsAccountIdBrowserRunPdfRequest): Future[AsyncResponse] {.async.} =
  ## Fetches rendered PDF from provided URL or HTML. Check available options like
  ## `gotoOptions` and `waitFor*` to control page load behaviour.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/pdf", q)
  return res

proc getAccountsAccountIdBrowserRunRecordingSessionId*(client: CloudflareClient,
                                                       accountId: string,
                                                       sessionId: string): Future[GetAccountsAccountIdBrowserRunRecordingSessionIdResponse] {.async.} =
  ## Returns the recording data for a given session as a dictionary of events per
  ## targetId.

  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/recording/{sessionId}")
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdBrowserRunRecordingSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdBrowserRunRecordingSessionIdNetwork*(client: CloudflareClient,
                                                              accountId: string,
                                                              sessionId: string,
                                                              format: string = default(string),
                                                              target: string): Future[JsonNode] {.async.} =
  ## Returns network recording events for the requested target ID. Use ?format=har
  ## for a HAR JSON document.

  var q = initOrderedTable[string, string]()
  q["format"] = $format
  q["target"] = $target
  let res = await client.httpGET(fmt"/accounts/{accountId}/browser-run/recording/{sessionId}/network", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, JsonNode)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunScrape*(client: CloudflareClient,
                                            accountId: string,
                                            cacheTTL: float64 = default(float64),
                                            browser: BrapiBrowserOption = browserKitesurf,
                                            body: PostAccountsAccountIdBrowserRunScrapeRequest): Future[PostAccountsAccountIdBrowserRunScrapeResponse] {.async.} =
  ## Get meta attributes like height, width, text and others of selected elements.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/scrape", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunScrapeResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunScreenshot*(client: CloudflareClient,
                                                accountId: string,
                                                cacheTTL: float64 = default(float64),
                                                browser: BrapiBrowserOption = browserKitesurf,
                                                body: PostAccountsAccountIdBrowserRunScreenshotRequest): Future[PostAccountsAccountIdBrowserRunScreenshotResponse] {.async.} =
  ## Takes a screenshot of a webpage from provided URL or HTML. Control page loading
  ## with `gotoOptions` and `waitFor*` options. Customize screenshots with
  ## `viewport`, `fullPage`, `clip` and others.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/screenshot", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunScreenshotResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunScript*(client: CloudflareClient,
                                            accountId: string,
                                            keepAlive: float64 = default(float64),
                                            lab: bool = false,
                                            recording: bool = false,
                                            browser: BrapiBrowserOption = browserKitesurf,
                                            body: PostAccountsAccountIdBrowserRunScriptRequest): Future[PostAccountsAccountIdBrowserRunScriptResponse] {.async.} =
  ## Acquires a browser session and runs the provided code in it. The session stays
  ## open for reuse; close it with `DELETE /devtools/browser/:sessionId` or
  ## `browser.close()`, otherwise it ends at the idle timeout.

  var q = initOrderedTable[string, string]()
  q["keep_alive"] = $keepAlive
  q["lab"] = $lab
  q["recording"] = $recording
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/script", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunScriptResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunScriptSessionId*(client: CloudflareClient,
                                                     accountId: string,
                                                     sessionId: string,
                                                     body: PostAccountsAccountIdBrowserRunScriptSessionIdRequest): Future[PostAccountsAccountIdBrowserRunScriptSessionIdResponse] {.async.} =
  ## Runs the provided code in an existing browser session. The session stays open;
  ## close it with `DELETE /devtools/browser/:sessionId` or `browser.close()`,
  ## otherwise it ends at the idle timeout.

  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/script/{sessionId}", body)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunScriptSessionIdResponse)
  else:
    raise newException(CloudflareClientError, body)

proc postAccountsAccountIdBrowserRunSnapshot*(client: CloudflareClient,
                                              accountId: string,
                                              cacheTTL: float64 = default(float64),
                                              browser: BrapiBrowserOption = browserKitesurf,
                                              body: PostAccountsAccountIdBrowserRunSnapshotRequest): Future[PostAccountsAccountIdBrowserRunSnapshotResponse] {.async.} =
  ## Capture at least two formats from one prepared page: HTML, screenshot, Markdown,
  ## accessibility tree, PDF, links, scrape, or JSON. Defaults to HTML and
  ## screenshot. Format-specific options use the same fields as standalone actions.
  ## Scrape requires elements. JSON snapshots share one actionTimeout budget across
  ## navigation, captures, retries, and AI (default 60 seconds, maximum 120 seconds).
  ## Other snapshots retain existing timeout behavior. Formats use a fixed capture
  ## order, not array order; a live page may change between captures. Any format
  ## failure fails the request.

  var q = initOrderedTable[string, string]()
  q["cacheTTL"] = $cacheTTL
  q["browser"] = $browser
  let res = await client.httpPOST(fmt"/accounts/{accountId}/browser-run/snapshot", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, PostAccountsAccountIdBrowserRunSnapshotResponse)
  else:
    raise newException(CloudflareClientError, body)
