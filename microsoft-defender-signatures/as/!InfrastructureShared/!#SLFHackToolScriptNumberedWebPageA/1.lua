-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Script/NumberedWebPage.A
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
if l_0_2 == "php" and 14 < #l_0_1 then
  return mp.CLEAN
end
if l_0_1:match("^i[0-9][0-9][0-9]") then
  return mp.INFECTED
end
local l_0_3 = l_0_1:match("^([a-z][a-z][a-z]?[a-z]?)_i[0-9][0-9][0-9]")
if l_0_3 and l_0_3 ~= "artx" then
  return mp.INFECTED
end
return mp.CLEAN
