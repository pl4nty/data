-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Script/NumberedWebPage.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" or #l_0_0 < 7 then
  return mp.CLEAN
end
local l_0_1, l_0_2
if l_0_0:sub(-5) == ".aspx" or l_0_0:sub(-5) == ".ashx" or l_0_0:sub(-5) == ".asmx" then
  l_0_1, l_0_2 = l_0_0:sub(1, -6), l_0_0:sub(-4)
elseif l_0_0:sub(-4) == ".asp" or l_0_0:sub(-4) == ".jsp" or l_0_0:sub(-4) == ".php" then
  l_0_1, l_0_2 = l_0_0:sub(1, -5), l_0_0:sub(-3)
elseif l_0_0:sub(-6) == ".phtml" then
  l_0_1, l_0_2 = l_0_0:sub(1, -7), "phtml"
else
  return mp.CLEAN
end
local l_0_3 = l_0_1
local l_0_4, l_0_5 = l_0_1:match("^([a-z0-9_-]+)%.([a-z]+)$")
if l_0_4 and (l_0_5 == "jpg" or l_0_5 == "jpeg" or l_0_5 == "png" or l_0_5 == "gif" or l_0_5 == "bmp" or l_0_5 == "txt" or l_0_5 == "bak" or l_0_5 == "old" or l_0_5 == "tmp" or l_0_5 == "xml" or l_0_5 == "pdf") then
  l_0_3 = l_0_4
end
if not l_0_3:match("^[a-z0-9_-]+$") then
  return mp.CLEAN
end
if l_0_2 == "php" and 14 < #l_0_3 then
  return mp.CLEAN
end
if (l_0_2 == "php" or l_0_2 == "phtml") and l_0_3:match("^i[0-9][0-9][0-9]$") then
  return mp.CLEAN
end
if l_0_3:match("^i[0-9][0-9][0-9]") then
  return mp.INFECTED
end
local l_0_6 = l_0_3:match("^([a-z][a-z][a-z]?[a-z]?)_i[0-9][0-9][0-9]")
if l_0_6 and l_0_6 ~= "artx" then
  return mp.INFECTED
end
if l_0_3:match("^[a-z]_i[0-9][0-9][0-9][0-9][0-9]") then
  return mp.INFECTED
end
if l_0_3:match("^[a-z][a-z]?[a-z]?[a-z]?_[a-z][a-z]?[a-z]?[a-z]?_i[0-9][0-9][0-9][0-9][0-9]") then
  return mp.INFECTED
end
if l_0_3:match("^upload_[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]+_i[0-9][0-9][0-9][0-9]") then
  return mp.INFECTED
end
return mp.CLEAN
