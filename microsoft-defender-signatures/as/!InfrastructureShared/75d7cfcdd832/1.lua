-- Threat: !InfrastructureShared
-- Name: 75d7cfcdd832
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", {"w3wp.exe"}) then
  return mp.CLEAN
end
return mp.INFECTED
