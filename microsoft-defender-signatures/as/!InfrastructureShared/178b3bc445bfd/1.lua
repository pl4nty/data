-- Threat: !InfrastructureShared
-- Name: 178b3bc445bfd
-- Type: 21

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]
local l_0_2 = this_sigattrlog[5]
local l_0_3 = this_sigattrlog[7]
local l_0_4 = this_sigattrlog[4]

local function l_0_5(l_1_0)
  return l_1_0 ~= nil and l_1_0.matched == true and type(l_1_0.timestamp) == "number"
end

if not (l_0_5(l_0_0) and l_0_5(l_0_1) and l_0_5(l_0_2) and l_0_5(l_0_3)) or not l_0_5(l_0_4) then
  return mp.CLEAN
end
local l_0_6 = l_0_0.timestamp
local l_0_7 = l_0_1.timestamp
if l_0_6 > l_0_7 then
  l_0_6, l_0_7 = l_0_7, l_0_6
end
local l_0_8 = 100000000
if l_0_7 == l_0_6 or l_0_8 < l_0_7 - l_0_6 then
  return mp.CLEAN
end
if l_0_7 > l_0_2.timestamp or l_0_2.timestamp > l_0_7 + l_0_8 then
  return mp.CLEAN
end
if l_0_3.timestamp < l_0_2.timestamp or l_0_3.timestamp > l_0_7 + l_0_8 then
  return mp.CLEAN
end
if l_0_4.timestamp < l_0_3.timestamp or l_0_4.timestamp > l_0_7 + l_0_8 then
  return mp.CLEAN
end
if type(l_0_3.utf8p1) ~= "string" or type(l_0_4.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_9 = string.lower(l_0_3.utf8p1)
local l_0_10 = string.lower(l_0_4.utf8p1)
if l_0_9 == "" or l_0_9 ~= l_0_10 then
  return mp.CLEAN
end
bm.add_related_file(l_0_4.utf8p1)
return mp.INFECTED
