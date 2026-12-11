-- Threat: !InfrastructureShared
-- Name: 127b381a8cfc9
-- Type: 21

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]
local l_0_2 = this_sigattrlog[4]
local l_0_3 = this_sigattrlog[6]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.timestamp == nil then
  return mp.CLEAN
end
if not (l_0_1 ~= nil and l_0_1.matched) or l_0_1.timestamp == nil then
  return mp.CLEAN
end
if not (l_0_2 ~= nil and l_0_2.matched) or l_0_2.timestamp == nil then
  return mp.CLEAN
end
if not (l_0_3 ~= nil and l_0_3.matched) or l_0_3.timestamp == nil or type(l_0_3.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = l_0_0.timestamp
local l_0_5 = l_0_1.timestamp
if l_0_4 > l_0_5 then
  l_0_4, l_0_5 = l_0_5, l_0_4
end
local l_0_6 = 100000000
if l_0_5 == l_0_4 or l_0_6 < l_0_5 - l_0_4 then
  return mp.CLEAN
end
if l_0_5 > l_0_2.timestamp or l_0_6 < l_0_2.timestamp - l_0_5 then
  return mp.CLEAN
end
if l_0_3.timestamp < l_0_2.timestamp or l_0_6 < l_0_3.timestamp - l_0_5 then
  return mp.CLEAN
end
bm.add_related_file(l_0_3.utf8p1)
return mp.INFECTED
