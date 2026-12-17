-- Threat: !InfrastructureShared
-- Name: c9b3f17901a4
-- Type: 21
-- Includes: TechniqueTracker

if IsTacticObservedForPid("BM", "TaintedIISInstance") then
  return mp.INFECTED
end
TrackPidAndTechniqueBM("BM", "T1505.003", "TaintedIISInstance", 3600)
return mp.INFECTED
