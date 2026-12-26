-- Threat: !InfrastructureShared
-- Name: 112b351396a2b
-- Type: 21

local l_0_0 = this_sigattrlog[3]
local l_0_1 = this_sigattrlog[4]
local l_0_2 = this_sigattrlog[5]
if not (l_0_0 and l_0_0.matched and l_0_1 and l_0_1.matched and l_0_2) or not l_0_2.matched then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_1.timestamp) ~= "number" or type(l_0_2.timestamp) ~= "number" or l_0_0.timestamp <= 0 or l_0_1.timestamp < l_0_0.timestamp or l_0_2.timestamp <= l_0_1.timestamp or l_0_2.timestamp - l_0_0.timestamp > 50000000 then
  return mp.CLEAN
end
local l_0_3 = l_0_0.utf8p1
local l_0_4 = l_0_1.utf8p1
local l_0_5 = l_0_2.utf8p2
if type(l_0_3) ~= "string" or type(l_0_4) ~= "string" or type(l_0_5) ~= "string" or 1024 < #l_0_3 or 1024 < #l_0_4 or 32768 < #l_0_5 then
  return mp.CLEAN
end
local l_0_6 = MpCommon.PathToWin32Path(l_0_3)
local l_0_7 = MpCommon.PathToWin32Path(l_0_4)
if type(l_0_6) ~= "string" or type(l_0_7) ~= "string" then
  return mp.CLEAN
end
l_0_6 = string.lower(l_0_6)
if l_0_6 ~= string.lower(l_0_7) then
  return mp.CLEAN
end
local l_0_8, l_0_9 = l_0_6:match("^%a:\\programdata\\([%w_%-]+)\\([%w_%-]+)%.exe$")
if not l_0_8 or 48 < #l_0_8 or 80 < #l_0_9 then
  return mp.CLEAN
end
local l_0_10, l_0_11 = pcall(MpCommon.CommandLineToArgv, l_0_5)
if not l_0_10 or type(l_0_11) ~= "table" or type(l_0_11[2]) ~= "string" or type(l_0_11[3]) ~= "string" or type(l_0_11[4]) ~= "string" or string.lower(l_0_11[2]) ~= "/query" or string.lower(l_0_11[3]) ~= "/tn" or not l_0_11[4]:find("%S") then
  return mp.CLEAN
end
if mp.IsKnownFriendlyFile(l_0_7, true, false) then
  return mp.CLEAN
end
return mp.INFECTED
