-- Threat: !InfrastructureShared
-- Name: 11fd7293fc736
-- Type: 21
-- Includes: ResearchData, LuaFuncHelper

local l_0_0 = mp.GetScannedPPID()
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if not l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.find(l_0_1, "echo", 1, true)
local l_0_3 = string.find(l_0_1, "|%s*base64%s+%-d")
l_0_3 = l_0_3 or string.find(l_0_1, "|%s*base64%s+%-%-decode")
local l_0_4 = string.find(l_0_1, "|%s*[bkdz]?a?sh")
local l_0_5 = string.find(l_0_1, ">+%s*/tmp/")
if not (l_0_2 and l_0_3) or not l_0_4 and not l_0_5 then
  return mp.CLEAN
end
if l_0_2 >= l_0_3 or l_0_4 and l_0_3 >= l_0_4 or l_0_5 and l_0_3 >= l_0_5 then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_1, "echo%s+(.-)%s*|%s*base64")
if not l_0_6 then
  return mp.CLEAN
end
l_0_6 = string.gsub(l_0_6, "^['\"]", "")
l_0_6 = string.gsub(l_0_6, "['\"]$", "")
local l_0_7 = string.gsub(l_0_6, "[^A-Za-z0-9+/=]", "")
local l_0_8 = #l_0_7
if l_0_8 < 10 or 131072 < l_0_8 then
  return mp.CLEAN
end
local l_0_9 = l_0_8 % 4
if l_0_9 == 1 then
  return mp.CLEAN
end
local l_0_10 = MpCommon.Base64Decode(l_0_7)
if l_0_10 and 0 < #l_0_10 then
  if string.match(l_0_10, "^sudo%s+lsof%s+%-a%s+%-p%s+%d+%s+%-d%s+cwd%s+%-Fn%s+2>/dev/null%s*|%s*sed%s+%-n%s+'s/%^n//p'%s*|%s*head%s+%-1%s*$") then
    return mp.CLEAN
  end
  local l_0_11 = math_min(#l_0_10, 1024)
  local l_0_12 = string.sub(l_0_10, 1, l_0_11)
  set_research_data("DecodedPayload", l_0_12, false)
  set_research_data("PayloadSize", tostring(#l_0_10), false)
end
return mp.INFECTED
