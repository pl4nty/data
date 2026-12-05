-- Threat: !InfrastructureShared
-- Name: 6fd76fe9b7b1
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetScannedPPID()
if l_0_0 == "" or l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if not l_0_1 then
  return mp.CLEAN
end
local l_0_2, l_0_3 = MpCommon.StringRegExpSearch("(?i)[^\\w\\d\\s]w[indowstyle]*\\s+(?:h[iden]*|1|m[inimized]*)\\s+", l_0_1)
if not l_0_2 then
  return mp.CLEAN
end
local l_0_4 = {"w3wp.exe"}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_4) then
  return mp.CLEAN
end
return mp.INFECTED
