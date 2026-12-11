-- Threat: !InfrastructureShared
-- Name: 59d7d0fa732d
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {
  "w3wp.exe",
  "php-cgi.exe",
  "iisexpress.exe"
}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
return mp.INFECTED
