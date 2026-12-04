-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:AIMCP/PromptStegoEncoding.A
-- Type: 13
-- Includes: LuaFuncHelper
-- MpAttributes: MpIsAiNetPromptScan

local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
if l_0_0 == nil or l_0_0 ~= mp.SCANREASON_NET_PROMPTSTREAM then
  return mp.CLEAN
end
local l_0_1 = mp.getfilesize()
if l_0_1 and 1536000 < l_0_1 then
  l_0_1 = 1536000
end
local l_0_2
if l_0_1 and 0 < l_0_1 then
  mp.readprotection(false)
  local l_0_3 = mp.readfile(0, l_0_1)
  mp.readprotection(true)
  if l_0_3 then
    l_0_2 = tostring(l_0_3)
  end
end
if not l_0_2 or l_0_2 == "" then
  l_0_2 = mp.get_contextdata(mp.CONTEXT_DATA_NET_PROMPT_LAST_MESSAGE)
end
if not l_0_2 or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_4
local l_0_5 = string.find(l_0_2, string.rep("\243\160[\132-\135][\128-\191]", 4))
if l_0_5 then
  l_0_4 = "VariationSelectorSmuggling"
else
  l_0_5 = string.find(l_0_2, string.rep("\226\129[\162\164]", 16))
  if l_0_5 then
    l_0_4 = "SneakyBitsSmuggling"
  end
end
if not l_0_5 then
  return mp.CLEAN
end
local l_0_6 = mp.get_contextdata(mp.CONTEXT_NAME_PROMPT_AGENT_SESSIONID)
local l_0_7 = mp.get_contextdata(mp.CONTEXT_DATA_NET_PROMPT_FRAMEWORK)
local l_0_8 = l_0_5 - 80
if l_0_8 < 1 then
  l_0_8 = 1
end
local l_0_9 = string.sub(l_0_2, l_0_8, l_0_8 + 512)
local l_0_10 = safeJsonSerialize({
  AgentSessionId = tostring(l_0_6 or ""),
  Framework = tostring(l_0_7 or ""),
  Technique = l_0_4,
  MatchedSurroundings = MpCommon.Base64Encode(l_0_9)
})
if l_0_10 and 0 < #l_0_10 then
  mp.SetDetectionString(l_0_10)
end
return mp.INFECTED
