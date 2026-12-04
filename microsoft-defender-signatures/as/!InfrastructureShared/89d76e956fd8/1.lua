-- Threat: !InfrastructureShared
-- Name: 89d76e956fd8
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", "w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
