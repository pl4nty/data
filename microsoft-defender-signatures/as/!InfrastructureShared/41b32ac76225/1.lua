-- Threat: !InfrastructureShared
-- Name: 41b32ac76225
-- Type: 21

if not this_sigattrlog[1].matched then
  return mp.CLEAN
end
if not this_sigattrlog[2].matched then
  return mp.CLEAN
end
if not this_sigattrlog[3].matched then
  return mp.CLEAN
end
local l_0_0 = this_sigattrlog[3]
local l_0_1 = l_0_0.utf8p1
local l_0_2 = l_0_0.utf8p2
if l_0_1 == nil or l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = tonumber(l_0_1)
local l_0_4 = tonumber(l_0_2)
if l_0_3 == nil or l_0_3 <= 0 then
  return mp.CLEAN
end
if l_0_4 == nil or l_0_4 <= 0 then
  return mp.CLEAN
end
local l_0_5, l_0_6 = pcall(bm.VirtualQuery, l_0_4)
if not l_0_5 or type(l_0_6) ~= "table" then
  return mp.CLEAN
end
if l_0_6.state_type == nil or l_0_6.prot == nil then
  return mp.CLEAN
end
if mp.bitand(l_0_6.state_type, mp.SMS_MBI_COMMIT) == 0 then
  return mp.CLEAN
end
if mp.bitand(l_0_6.state_type, mp.SMS_MBI_PRIVATE) == 0 then
  return mp.CLEAN
end
if mp.bitand(l_0_6.prot, 255) ~= 64 then
  return mp.CLEAN
end
return mp.INFECTED
