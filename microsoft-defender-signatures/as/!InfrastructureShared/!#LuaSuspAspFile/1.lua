-- Threat: !InfrastructureShared
-- Name: !#Lua:SuspAspFile
-- Type: 12
-- MpAttributes: (RPF:TopLevelFile & MpNewlyCreatedHint) & (Lua:ASPExt | Lua:ASPXExt | Lua:ASHXExt)

local l_0_0 = mp.getfilesize()
if l_0_0 == nil or 4096 < l_0_0 then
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
mp.set_mpattribute("Lua:SuspAspFile")
return mp.CLEAN
