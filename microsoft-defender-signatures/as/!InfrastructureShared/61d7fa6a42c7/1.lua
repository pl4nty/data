-- Threat: !InfrastructureShared
-- Name: 61d7fa6a42c7
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {
  "w3wp.exe",
  "wsmprovhost.exe",
  "java.exe"
}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
return mp.INFECTED
