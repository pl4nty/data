-- Threat: !InfrastructureShared
-- Name: 81b3795d7a0a
-- Type: 21
-- Includes: TechniqueTracker

if IsTacticObservedForPid("BM", "TaintedIISInstance") then
  return mp.INFECTED
end
TrackPidAndTechniqueBM("BM", "T1505.003", "TaintedIISInstance", 3600)
return mp.INFECTED
