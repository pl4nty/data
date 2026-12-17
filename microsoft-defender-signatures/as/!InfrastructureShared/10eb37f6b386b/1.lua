-- Threat: !InfrastructureShared
-- Name: 10eb37f6b386b
-- Type: 21
-- Includes: BMLuaLib

if not this_sigattrlog[2].matched then
  return mp.CLEAN
end
if not this_sigattrlog[3].matched then
  return mp.CLEAN
end
if not this_sigattrlog[4].matched then
  return mp.CLEAN
end
if not this_sigattrlog[6].matched then
  return mp.CLEAN
end
if not this_sigattrlog[7].matched then
  return mp.CLEAN
end
local l_0_0 = this_sigattrlog[2].timestamp
local l_0_1 = this_sigattrlog[3].timestamp
local l_0_2 = this_sigattrlog[4].timestamp
local l_0_3 = this_sigattrlog[6].timestamp
local l_0_4 = this_sigattrlog[7].timestamp
local l_0_5 = this_sigattrlog[3].utf8p1
local l_0_6 = this_sigattrlog[4].utf8p2
local l_0_7 = this_sigattrlog[7].utf8p2
if type(l_0_0) ~= "number" or type(l_0_1) ~= "number" or type(l_0_2) ~= "number" or type(l_0_3) ~= "number" or type(l_0_4) ~= "number" or type(l_0_5) ~= "string" or l_0_5 == "" or type(l_0_6) ~= "string" or type(l_0_7) ~= "string" then
  return mp.CLEAN
end
local l_0_8 = 432000000000
local l_0_9 = 6000000000
if l_0_0 > l_0_1 or l_0_8 < l_0_1 - l_0_0 or l_0_0 > l_0_2 or l_0_1 < l_0_2 or l_0_1 > l_0_3 or l_0_9 < l_0_3 - l_0_1 or l_0_3 > l_0_4 or l_0_9 < l_0_4 - l_0_3 then
  return mp.CLEAN
end
local l_0_10 = string.match(l_0_6, "DestIp=([^;]+)")
local l_0_11 = string.match(l_0_7, "DestIp=([^;]+)")
if l_0_10 == nil or l_0_11 == nil or l_0_10 == "" or l_0_11 == "" or string.lower(l_0_10) ~= string.lower(l_0_11) or not isPublicIP(l_0_11) then
  return mp.CLEAN
end
if sysio.IsFileExists(l_0_5) and mp.IsKnownFriendlyFile(l_0_5, true, false) then
  return mp.CLEAN
end
bm.add_related_file(l_0_5)
bm.add_related_string("IISDelayedPayloadDestination", l_0_11, bm.RelatedStringBMReport)
return mp.INFECTED
