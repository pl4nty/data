-- Threat: !InfrastructureShared
-- Name: 19296280c8b7
-- Type: 21

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 and (string.find(l_0_0, "\\install\\", 1, true) and string.find(l_0_0, "\\tempfile\\", 1, true) or string.find(l_0_0, "\\appdata\\temp\\upgrade\\", 1, true)) then
  return mp.CLEAN
end
local l_0_1 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_1 and (string.find(l_0_1, "%.as[ac]x$") or string.find(l_0_1, "%.cshtml$")) then
  mp.set_mpattribute("Lua:ArtexSm.AspNetExt")
end
return mp.INFECTED
