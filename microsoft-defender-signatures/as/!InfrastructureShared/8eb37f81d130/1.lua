-- Threat: !InfrastructureShared
-- Name: 8eb37f81d130
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0, l_0_1, l_0_2 = pcall(bm.get_process_relationships)
if l_0_0 then
  for l_0_3, l_0_4 in ipairs(l_0_1) do
    if l_0_4.image_path ~= nil and l_0_4.ppid ~= nil then
      local l_0_5 = string.lower(l_0_4.image_path)
      if string.find(l_0_5, "\\sqlservr.exe", -13, true) then
        if IsTacticObservedForPid(l_0_4.ppid, "TaintedSQLServer") then
          return mp.INFECTED
        end
        TrackPidAndTechniqueBM(l_0_4.ppid, "T1505.001", "TaintedSQLServer", 3600)
        return mp.INFECTED
      end
    end
  end
end
return mp.CLEAN
