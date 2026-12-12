-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Script/ArtexNumberedWebHandler.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" then
  return mp.CLEAN
end
local l_0_1, l_0_2 = l_0_0:match("^([a-z0-9_-]+)%.([a-z]+)$")
if not l_0_1 or l_0_2 ~= "asp" and l_0_2 ~= "aspx" and l_0_2 ~= "ashx" and l_0_2 ~= "asmx" and l_0_2 ~= "jsp" and l_0_2 ~= "php" then
  return mp.CLEAN
end
local l_0_3 = l_0_1:match("^artx_?i?%d+[a-z0-9_]*$") or l_0_1:match("^artex_?i?%d+[a-z0-9_]*$") or l_0_1:match("^artexct%d+$") or l_0_1:match("^artexstub%d+$")
if l_0_3 then
  return mp.INFECTED
end
local l_0_5 = l_0_1 == "artex" or l_0_1 == "artex_ad" or l_0_1:match("^artex_[a-z][a-z]?[a-z]?%d[a-z0-9]*$") or l_0_1:match("^artex_[a-z][a-z]?[a-z]?_[a-z0-9]*%d[a-z0-9]*$")
if not l_0_5 then
  return mp.CLEAN
end
return mp.INFECTED
