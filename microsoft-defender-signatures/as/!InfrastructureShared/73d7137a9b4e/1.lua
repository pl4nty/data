-- Threat: !InfrastructureShared
-- Name: 73d7137a9b4e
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
