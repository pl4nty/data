-- Threat: !InfrastructureShared
-- Name: 6fd72cca5bd3
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", "w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
