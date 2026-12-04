-- Threat: !InfrastructureShared
-- Name: 8db3850632c3
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local function l_0_0()
  return IsProcNameInParentProcessTree("BM", {"w3wp.exe"})
end

local l_0_1 = bm.get_current_process_startup_info()
if isnull(l_0_1) or type(l_0_1.command_line) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1.command_line)
local l_0_3 = l_0_2:find("set apppool", 1, true) or l_0_2:find("add apppool", 1, true) or l_0_2:find("set app pool", 1, true) or l_0_2:find("add app pool", 1, true)
local l_0_4 = l_0_2:find("identitytype", 1, true) and l_0_2:find("localsystem", 1, true)
if not l_0_3 or not l_0_4 then
  return mp.CLEAN
end
local l_0_5 = l_0_0()
if not l_0_5 then
  return mp.CLEAN
end
bm.add_related_string("iis_chokepoint", "appcmd_localsystem_apppool", bm.RelatedStringBMReport)
add_parents()
return mp.INFECTED
