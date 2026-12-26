-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:Linux/AnacronTrigger.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile

local l_0_0 = mp.getfilename(mp.FILEPATH_QUERY_FULL)
if type(l_0_0) ~= "string" or not string.match(l_0_0, "^/tmp/anacron%-[a-zA-Z0-9][a-zA-Z0-9][a-zA-Z0-9][a-zA-Z0-9][a-zA-Z0-9][a-zA-Z0-9][a-zA-Z0-9]$") then
  return mp.CLEAN
end
local l_0_1 = 4096
local l_0_2 = mp.getfilesize()
if type(l_0_2) ~= "number" or l_0_1 > l_0_2 then
  return mp.CLEAN
end
mp.readprotection(false)
local l_0_3, l_0_4 = pcall(mp.readfile, 0, l_0_1)
mp.readprotection(true)
if not l_0_3 or l_0_4 == nil then
  return mp.CLEAN
end
l_0_4 = tostring(l_0_4)
if #l_0_4 ~= l_0_1 then
  return mp.CLEAN
end
local l_0_5, l_0_6 = pcall(crypto.Sha256Buffer, l_0_4, 0, l_0_1)
if not l_0_5 or type(l_0_6) ~= "string" then
  return mp.CLEAN
end
if string.lower(l_0_6) == "d7f2db3b224f3a5fe4365534d3c64bbf893f5329beabd698d3c65fb93964d01d" then
  return mp.INFECTED
end
return mp.CLEAN
