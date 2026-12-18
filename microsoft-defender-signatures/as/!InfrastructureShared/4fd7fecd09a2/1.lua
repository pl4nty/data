-- Threat: !InfrastructureShared
-- Name: 4fd7fecd09a2
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 30 or 65536 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = "(?:gzip\\s+-nc|gzip\\s+-cn|gzip\\s+-n\\s+-c|\\{gzip,-nc)"
local l_0_3 = "base64(?:\\s+-w\\s*0|\\s+-w0|,-w,0)"
local l_0_4 = "(?:tail\\s+-c\\s+\\+[0-9]{3,}|tail,-c,\\+[0-9]{3,}|head\\s+-c\\s+[0-9]{3,})"
if not MpCommon.StringRegExpSearch(l_0_2, l_0_1) then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch(l_0_3, l_0_1) then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch(l_0_4, l_0_1) then
  return mp.CLEAN
end
return mp.INFECTED
