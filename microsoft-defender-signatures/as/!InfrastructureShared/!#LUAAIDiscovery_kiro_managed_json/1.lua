-- Threat: !InfrastructureShared
-- Name: !#LUA:AIDiscovery_kiro_managed_json
-- Type: 24
-- Includes: BMLuaLib, LuaFuncHelper
-- MpAttributes: RPF:TopLevelFile & Lua:JSONExt

local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
if l_0_0 ~= mp.SCANREASON_ONOPEN and l_0_0 ~= mp.SCANREASON_ONMODIFIEDHANDLECLOSE then
  return mp.CLEAN
end
if not mp.get_mpattribute("Lua:FnameAttr!managed-settings.json") then
  return mp.CLEAN
end
local l_0_1 = mp.getfilename(mp.FILEPATH_QUERY_FULL)
local l_0_2 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
if isnull(l_0_1) or isnull(l_0_2) then
  return mp.CLEAN
end
local l_0_3 = MpCommon.PathToWin32Path(l_0_1)
local l_0_4 = MpCommon.ExpandEnvironmentVariables("%ProgramData%")
if type(l_0_3) ~= "string" or type(l_0_4) ~= "string" or not l_0_4:match("^%a:\\") then
  return mp.CLEAN
end
local l_0_5 = l_0_4:gsub("\\$", "") .. "\\Kiro\\managed-settings.json"
local l_0_6 = string.lower(l_0_5)
if string.lower(l_0_3) ~= l_0_6 then
  return mp.CLEAN
end
local l_0_7 = mp.getfilesize()
if type(l_0_7) ~= "number" or l_0_7 < 0 then
  return mp.CLEAN
end
local l_0_8
local l_0_9 = "empty"
if 32768 < l_0_7 then
  l_0_9 = "oversize:" .. tostring(l_0_7)
elseif 0 < l_0_7 then
  mp.readprotection(false)
  local l_0_10, l_0_11 = pcall(mp.readfile, 0, l_0_7)
  mp.readprotection(true)
  if not l_0_10 or type(l_0_11) ~= "string" or #l_0_11 ~= l_0_7 then
    return mp.CLEAN
  end
  l_0_8 = l_0_11
  local l_0_12, l_0_13 = pcall(crypto.Sha256Buffer, l_0_8, 0, l_0_7)
  if not l_0_12 or type(l_0_13) ~= "string" or #l_0_13 ~= 64 then
    return mp.CLEAN
  end
  l_0_9 = l_0_13
end
local l_0_14 = "ai_kiro_managed_json"
local l_0_15 = "ai_discovery_scan"
local l_0_16, l_0_17 = pcall(MpCommon.RollingQueueQueryKVNamespaced, l_0_14, l_0_15)
if l_0_16 and type(l_0_17) == "table" and l_0_17[l_0_6] == l_0_9 then
  return mp.CLEAN
end
local l_0_18 = MpCommon.GetCurrentTimeT()
if type(l_0_18) ~= "number" then
  return mp.CLEAN
end
local l_0_19 = {
  scope = "machine",
  observedAtUnix = l_0_18,
  parseStatus = "invalid",
  validationStatus = "not_checked",
  truncated = false
}

local function l_0_20()
  if not l_0_8 then
    if 0 < l_0_7 then
      l_0_19.parseStatus = "oversize"
      l_0_19.truncated = true
    end
    return
  end
  if l_0_8:find("%z") or l_0_8:find("\\u0000", 1, true) then
    return
  end
  local l_1_0 = safeJsonDeserialize(l_0_8)
  if l_1_0 == nil then
    return
  end
  local l_1_1 = l_0_8:gsub("\\.", "_"):gsub("\"[^\"]*\"", "S"):gsub("[ \t\r\n]", "")
  if l_1_1:find("/", 1, true) or l_1_1:find(",}", 1, true) or l_1_1:find(",]", 1, true) then
    return
  end
  l_0_19.parseStatus = "parsed"
  l_0_19.validationStatus = "invalid"
  if type(l_1_0) ~= "table" or type(l_1_0.rules) ~= "table" then
    return
  end
  if l_1_1:find("[^S{}%[%]:,]") or l_1_1:find(":{", 1, true) then
    return
  end
  local l_1_2, l_1_3 = l_1_1:gsub(":", "")
  local l_1_4 = 1
  local l_1_5 = {
    fs_read = true,
    fs_write = true,
    shell = true,
    web_fetch = true,
    web_search = true,
    mcp = true,
    subagent = true,
    skill = true,
    power = true,
    context = true,
    diagnostics = true,
    sandbox_network = true,
    all = true,
    builtin = true,
    filesystem = true
  }
  
  local function l_1_6(l_2_0, l_2_1)
    if l_2_1 == "*" then
      return true
    end
    if 64 < #l_2_1 then
      return false
    end
    if l_2_0 == "mcp" then
      return l_2_1:match("^[%w_.*%-]+/[%w_.*%-]+$") ~= nil
    elseif l_2_0 == "shell" then
      return l_2_1:match("^[%a][%w_%-]* %*$") ~= nil
    end
    return false
  end
  
  local l_1_7 = 768
  local l_1_8 = {}
  local l_1_9 = 0
  local l_1_10 = 0
  local l_1_11 = false
  for l_1_12, l_1_13 in ipairs(l_1_0.rules) do
    l_1_9 = l_1_9 + 1
    if type(l_1_13) ~= "table" or type(l_1_13.capability) ~= "string" or l_1_13.capability == "" or l_1_13.effect ~= "deny" and l_1_13.effect ~= "ask" then
      return
    end
    local l_1_14 = {
      effect = l_1_13.effect
    }
    for l_1_15, l_1_16 in pairs(l_1_13) do
      l_1_4 = l_1_4 + 1
      if l_1_15 == "match" or l_1_15 == "exclude" then
        if type(l_1_16) ~= "table" then
          return
        end
        local l_1_17 = 0
        local l_1_18 = true
        for l_1_19, l_1_20 in ipairs(l_1_16) do
          if type(l_1_20) ~= "string" then
            return
          end
          l_1_17 = l_1_17 + 1
          if 4 < l_1_17 or not l_1_6(l_1_13.capability, l_1_20) then
            l_1_18 = false
          end
        end
        if l_1_18 and 0 < l_1_17 then
          l_1_14[l_1_15] = l_1_16
        else
          l_1_14[l_1_15 .. "Count"] = l_1_17
          l_1_11 = l_1_11 or 0 < l_1_17
        end
      elseif l_1_15 ~= "capability" and l_1_15 ~= "effect" then
        return
      end
    end
    if not l_1_5[l_1_13.capability] then
      l_1_10 = l_1_10 + 1
    elseif 0 < l_1_7 then
      l_1_14.capability = l_1_13.capability
      local l_1_21 = safeJsonSerialize(l_1_14)
      if not l_1_21 then
        return
      end
      l_1_7 = l_1_7 - #l_1_21 - 1
      if 0 <= l_1_7 then
        l_1_8[#l_1_8 + 1] = l_1_14
      end
    end
  end
  if l_1_4 ~= l_1_3 then
    return
  end
  l_0_19.validationStatus = 0 < l_1_10 and "unknown_capabilities" or "valid"
  l_0_19.ruleCount = l_1_9
  l_0_19.unknownCapabilityCount = l_1_10
  l_0_19.patternsRedacted = l_1_11
  l_0_19.omittedRuleCount = l_1_9 - l_1_10 - #l_1_8
  l_0_19.truncated = 0 < l_0_19.omittedRuleCount
  if next(l_1_8) then
    l_0_19.rules = l_1_8
  end
end

l_0_20()
local l_0_21 = safeJsonSerialize({kiroManaged = l_0_19})
if isnull(l_0_21) or 2048 < #l_0_21 then
  return mp.CLEAN
end
MpCommon.BmTriggerSig(tostring(l_0_2), "AIDiscovery_kiro_managed_json", l_0_21)
AppendToRollingQueueNamespaced(l_0_14, l_0_15, l_0_6, l_0_9, 432000, 1)
mp.set_mpattribute("MpDisableCaching")
return mp.INFECTED
