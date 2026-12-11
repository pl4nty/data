-- Threat: !InfrastructureShared
-- Name: 45d723fb81b0
-- Type: 21
-- Includes: TechniqueTracker

if not IsProcNameInParentProcessTree("cmdhstr", "w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
