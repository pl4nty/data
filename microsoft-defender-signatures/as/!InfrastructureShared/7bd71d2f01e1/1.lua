-- Threat: !InfrastructureShared
-- Name: 7bd71d2f01e1
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", "w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
