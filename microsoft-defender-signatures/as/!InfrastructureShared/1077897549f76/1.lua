-- Threat: !InfrastructureShared
-- Name: 1077897549f76
-- Type: 21

if peattributes == nil or peattributes.ismsil ~= true then
  return mp.CLEAN
end
local l_0_0 = mp.getfilesize()
if type(l_0_0) ~= "number" or l_0_0 <= 0 or 524288 <= l_0_0 then
  return mp.CLEAN
end
local l_0_1 = mp.hstr_full_log()
if type(l_0_1) ~= "table" then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  return type(l_0_1[l_1_0]) == "table" and l_0_1[l_1_0].matched == true
end

if not l_0_2("VppAscii") and not l_0_2("VppWide") then
  return mp.CLEAN
end
local l_0_3 = 0
for l_0_4, l_0_5 in ipairs({
  "Started",
  "Alive",
  "AuthHeader",
  "RelayProtocol",
  "MinerUser"
}) do
  if l_0_2(l_0_5) then
    l_0_3 = l_0_3 + 1
  end
end
if l_0_3 < 2 then
  return mp.CLEAN
end
return mp.INFECTED
