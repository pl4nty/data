-- Threat: !InfrastructureShared
-- Name: d7d7c4aedf94
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", {"w3wp.exe"}) then
  return mp.CLEAN
end
return mp.INFECTED
