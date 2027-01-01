-- Threat: !InfrastructureShared
-- Name: b4b306438bba
-- Type: 21

if not (this_sigattrlog[3].matched and this_sigattrlog[2].matched and this_sigattrlog[1].matched) or type(this_sigattrlog[3].timestamp) ~= "number" or type(this_sigattrlog[2].timestamp) ~= "number" or type(this_sigattrlog[1].timestamp) ~= "number" or type(this_sigattrlog[3].utf8p1) ~= "string" or type(this_sigattrlog[2].utf8p1) ~= "string" or type(this_sigattrlog[2].utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_0 = this_sigattrlog[3].utf8p1
if l_0_0 ~= "Behavior:Win32/ServiceBinModifier.B" and l_0_0 ~= "Behavior:Win32/ServiceBinModifierNonFriendly.B" then
  return mp.CLEAN
end
local l_0_1 = this_sigattrlog[3].timestamp
local l_0_2 = this_sigattrlog[2].timestamp
local l_0_3 = this_sigattrlog[1].timestamp
local l_0_4 = this_sigattrlog[2].utf8p1
local l_0_5 = this_sigattrlog[2].utf8p2
local l_0_6 = string.lower(l_0_4)
local l_0_7, l_0_8 = string.find(l_0_6, "\\services\\", 1, true)
if l_0_8 == nil then
  return mp.CLEAN
end
local l_0_9, l_0_10 = string.find(l_0_6, "\\imagepath", l_0_8 + 1, true)
if l_0_9 == nil or l_0_10 ~= string.len(l_0_4) then
  return mp.CLEAN
end
local l_0_11 = l_0_9 - 1
while l_0_8 < l_0_11 and string.sub(l_0_4, l_0_11, l_0_11) == "\\" do
  l_0_11 = l_0_11 - 1
end
local l_0_12 = string.sub(l_0_4, l_0_8 + 1, l_0_11)
if string.len(l_0_12) < 12 or string.match(l_0_12, "^[A-Za-z]+$") == nil or string.find(l_0_12, "%u") == nil or string.find(l_0_12, "%l") == nil then
  return mp.CLEAN
end
local l_0_13 = string.find(string.lower(l_0_5), "\\temp\\", 1, true)
if l_0_13 == nil then
  return mp.CLEAN
end
local l_0_14 = string.sub(l_0_5, l_0_13 + 6)
local l_0_15 = string.match(l_0_14, "^([A-Za-z]+)$")
if l_0_15 == nil or l_0_15 ~= l_0_12 then
  return mp.CLEAN
end
local l_0_16 = 1200000000
local l_0_17 = l_0_2 - l_0_1
if l_0_17 < 0 then
  l_0_17 = -l_0_17
end
local l_0_18 = l_0_3 - l_0_1
if l_0_18 < 0 then
  l_0_18 = -l_0_18
end
if l_0_16 < l_0_17 or l_0_16 < l_0_18 then
  return mp.CLEAN
end
return mp.INFECTED
