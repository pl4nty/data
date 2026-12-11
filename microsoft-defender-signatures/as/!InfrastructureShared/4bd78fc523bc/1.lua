-- Threat: !InfrastructureShared
-- Name: 4bd78fc523bc
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", "w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
