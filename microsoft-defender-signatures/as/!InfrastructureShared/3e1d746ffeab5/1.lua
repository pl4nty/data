-- Threat: !InfrastructureShared
-- Name: 3e1d746ffeab5
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 ~= nil and l_0_0.image_path ~= nil and l_0_0.ppid ~= nil and string.find(string.lower(l_0_0.image_path), "w3wp.exe", -8, true) and IsTacticObservedForPid(l_0_0.ppid, "TaintedIISInstance") then
  return mp.INFECTED
end
return mp.CLEAN
