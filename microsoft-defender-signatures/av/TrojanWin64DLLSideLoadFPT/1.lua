-- Threat: Trojan:Win64/DLLSideLoad.FPT
-- Type: 13
-- MpAttributes: Lua:DllSideLoad.FpTableProfile & LUA:PEAnomaly_DifferentPEandDebugDirTimeStamp

local l_0_0 = versioning.GetOrgID()
if type(l_0_0) ~= "string" or l_0_0:lower() ~= "73284de8-51d8-4472-a3a4-7d73a30b7aef" then
  return mp.CLEAN
end
if versioning.IsSampled(1000, false, false, false) ~= true then
  return mp.CLEAN
end
return mp.INFECTED
