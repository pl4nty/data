-- Threat: !InfrastructureShared
-- Name: 3c9d7ba9ed21d
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 ~= nil and l_0_0.image_path ~= nil and l_0_0.ppid ~= nil and string.find(string.lower(l_0_0.image_path), "sqlservr.exe", -12, true) and IsTacticObservedForPid(l_0_0.ppid, "TaintedSQLServer") then
  return mp.INFECTED
end
return mp.CLEAN
