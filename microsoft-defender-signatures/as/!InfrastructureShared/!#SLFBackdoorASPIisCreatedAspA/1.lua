-- Threat: !InfrastructureShared
-- Name: !#SLF:Backdoor:ASP/IisCreatedAsp.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & Lua:NewFileContextDataPresent & (Lua:ASPXExt | Lua:ASHXExt)

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
if string.find(l_0_0, "\\temporary asp.net files\\", 1, true) then
  return mp.CLEAN
end
local l_0_1 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "^i%d%d%d+(.*)%.aspx$") or string.match(l_0_1, "_i%d%d%d+(.*)%.aspx$") or string.match(l_0_1, "^i%d%d%d+(.*)%.ashx$") or string.match(l_0_1, "_i%d%d%d+(.*)%.ashx$")
if l_0_2 == nil or 28 < #l_0_2 then
  return mp.CLEAN
end
if not mp.get_mpattribute("Lua:NewFileContextData:ProcName!w3wp.exe") and not mp.get_mpattribute("Lua:NewFileContextData:ProcName!iisexpress.exe") then
  return mp.CLEAN
end
return mp.INFECTED
