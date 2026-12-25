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
  GetAccountsAccountIdDevicesLogsPostureResponse* = object
    errors: seq[types.TeamsDevicesV4ResponseMessage]
    messages: seq[types.TeamsDevicesV4ResponseMessage]
    result: seq[types.TeamsDevicesDevicePostureLog]
    result_info: types.TeamsDevicesDevicePostureLogResultInfo
    success: bool
      ## Whether the API call was successful.
  GetAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheckResponse* = object
    errors: seq[types.TeamsDevicesV4ResponseMessage]
    messages: seq[types.TeamsDevicesV4ResponseMessage]
    result: seq[types.TeamsDevicesDevicePostureCheck]
    result_info: types.TeamsDevicesDevicePostureCheckResultInfo
    success: bool
      ## Whether the API call was successful.
  PosturePostureCategoryOption* = enum
    postureCategoryClient = "client"
    postureCategoryIntegration = "integration"


proc getAccountsAccountIdDevicesLogsPosture*(client: CloudflareClient,
                                             accountId: string, since: string,
                                             until: string,
                                             deviceId: string = default(string),
                                             ruleId: string = default(string),
                                             os: seq[string] = @[],
                                             result: bool = default(bool),
                                             page: int64 = 1,
                                             perPage: int64 = 25): Future[GetAccountsAccountIdDevicesLogsPostureResponse] {.async.} =
  ## Lists posture check results reported by an account's devices, newest first.

  var q = initOrderedTable[string, string]()
  q["since"] = $since
  q["until"] = $until
  q["device_id"] = $deviceId
  q["rule_id"] = $ruleId
  for v in os: q["os"] = $v
  q["result"] = $result
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/devices/logs/posture", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdDevicesLogsPostureResponse)
  else:
    raise newException(CloudflareClientError, body)

proc getAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheck*(client: CloudflareClient,
                                                                     accountId: string,
                                                                     deviceId: string,
                                                                     postureCategory: PosturePostureCategoryOption = postureCategoryClient,
                                                                     platform: bool = false,
                                                                     enrich: bool = true,
                                                                     page: int64 = 1,
                                                                     perPage: int64 = 10): Future[GetAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheckResponse] {.async.} =
  ## Lists the current posture check results of a device.

  var q = initOrderedTable[string, string]()
  q["posture_category"] = $postureCategory
  q["platform"] = $platform
  q["enrich"] = $enrich
  q["page"] = $page
  q["per_page"] = $perPage
  let res = await client.httpGET(fmt"/accounts/{accountId}/devices/physical-devices/{deviceId}/posture/check", q)
  let body = await res.body
  case res.code
  of Http200:
    result = fromJson(body, GetAccountsAccountIdDevicesPhysicalDevicesDeviceIdPostureCheckResponse)
  else:
    raise newException(CloudflareClientError, body)
