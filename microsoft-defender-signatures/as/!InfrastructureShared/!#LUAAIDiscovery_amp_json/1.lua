-- Threat: !InfrastructureShared
-- Name: !#LUA:AIDiscovery_amp_json
-- Type: 24
-- Includes: BMLuaLib, LuaFuncHelper
-- MpAttributes: RPF:TopLevelFile

local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
if l_0_0 ~= mp.SCANREASON_ONOPEN and l_0_0 ~= mp.SCANREASON_ONMODIFIEDHANDLECLOSE then
  return mp.CLEAN
end
if not mp.get_mpattribute("Lua:FnameAttr!settings.json") and not mp.get_mpattribute("Lua:FnameAttr!settings.jsonc") then
  return mp.CLEAN
end
local l_0_1 = mp.get_mpattribute("Lua:LastFolder0!amp") and mp.get_mpattribute("Lua:LastFolder1!.config")
local l_0_2 = mp.get_mpattribute("Lua:LastFolder0!.amp")
if not l_0_1 and not l_0_2 then
  return mp.CLEAN
end
local l_0_3 = MpCommon.PathToWin32Path(mp.getfilename(mp.FILEPATH_QUERY_FULL))
local l_0_4 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
if isnull(l_0_3) or isnull(l_0_4) then
  return mp.CLEAN
end
local l_0_5 = mp.getfilesize()
if type(l_0_5) ~= "number" or l_0_5 <= 0 or 1024000 < l_0_5 then
  return mp.CLEAN
end
mp.readprotection(false)
local l_0_6 = mp.readfile(0, l_0_5)
mp.readprotection(true)
if type(l_0_6) ~= "string" or #l_0_6 ~= l_0_5 then
  return mp.CLEAN
end
local l_0_7 = safeJsonDeserialize(l_0_6)
if type(l_0_7) ~= "table" or type(l_0_7["amp.mcpServers"]) ~= "table" then
  return mp.CLEAN
end
local l_0_8 = {}
local l_0_9 = 0
for l_0_10, l_0_11 in pairs(l_0_7["amp.mcpServers"]) do
  l_0_9 = l_0_9 + 1
  if 128 < l_0_9 then
    return mp.CLEAN
  end
  if type(l_0_10) == "string" and l_0_10 ~= "" and type(l_0_11) == "table" then
    if type(l_0_11.command) == "string" and l_0_11.command ~= "" and l_0_11.url == nil then
      l_0_8[l_0_10] = {
        command = l_0_11.command
      }
    elseif type(l_0_11.url) == "string" and l_0_11.url ~= "" and l_0_11.command == nil then
      local l_0_12 = l_0_11.transport
      if l_0_12 == nil or l_0_12 == "http" or l_0_12 == "sse" or l_0_12 == "http-first" then
        local l_0_13 = string.match(l_0_11.url, "^[^?#]*")
        l_0_13 = string.gsub(l_0_13, "^([^:]+://)[^/]*@", "%1")
        if l_0_13 ~= "" then
          l_0_8[l_0_10] = {url = l_0_13, transport = l_0_12}
        end
      end
    end
  end
end
if next(l_0_8) == nil then
  return mp.CLEAN
end
local l_0_14 = McpParseHelper(l_0_8)
table.sort(l_0_14, function(l_1_0, l_1_1)
  return l_1_0.ServerName < l_1_1.ServerName
end)
local l_0_15 = safeJsonSerialize({
  configFilePath = l_0_3,
  mcpServers = {l_0_14}
})
if isnull(l_0_15) then
  return mp.CLEAN
end
local l_0_16 = "ai_amp_json"
local l_0_17 = l_0_16 .. "_" .. l_0_3
local l_0_18, l_0_19 = pcall(MpCommon.RollingQueueQueryKVNamespaced, l_0_16, "ai_discovery_scan")
if l_0_18 and l_0_19 ~= nil then
  for l_0_20, l_0_21 in pairs(l_0_19) do
    if l_0_20 == l_0_17 and l_0_21 == l_0_15 then
      return mp.CLEAN
    end
  end
end
AppendToRollingQueueNamespaced(l_0_16, "ai_discovery_scan", l_0_17, l_0_15, 86400, 100)
MpCommon.BmTriggerSig(tostring(l_0_4), "AIDiscovery_amp_json", l_0_15)
mp.set_mpattribute("MpDisableCaching")
return mp.INFECTED
