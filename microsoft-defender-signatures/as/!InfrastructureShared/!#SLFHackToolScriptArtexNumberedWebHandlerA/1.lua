-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Script/ArtexNumberedWebHandler.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" then
  return mp.CLEAN
end
local l_0_1, l_0_2 = l_0_0:match("^([a-z0-9_-]+)%.([a-z]+)$")
if not l_0_1 or l_0_2 ~= "asp" and l_0_2 ~= "ashx" and l_0_2 ~= "asmx" then
  return mp.CLEAN
end
if l_0_1:match("^artx[0-9][0-9][0-9]") or l_0_1:match("^artex[-_]?i?[0-9][0-9][0-9]") then
  return mp.INFECTED
end
return mp.CLEAN
