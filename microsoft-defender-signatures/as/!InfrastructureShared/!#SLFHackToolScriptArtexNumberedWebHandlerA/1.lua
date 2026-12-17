-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Script/ArtexNumberedWebHandler.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" or #l_0_0 < 7 then
  return mp.CLEAN
end
local l_0_1
if l_0_0:sub(-5) == ".aspx" or l_0_0:sub(-5) == ".ashx" or l_0_0:sub(-5) == ".asmx" then
  l_0_1 = l_0_0:sub(1, -6)
elseif l_0_0:sub(-4) == ".asp" or l_0_0:sub(-4) == ".jsp" or l_0_0:sub(-4) == ".php" then
  l_0_1 = l_0_0:sub(1, -5)
elseif l_0_0:sub(-6) == ".phtml" then
  l_0_1 = l_0_0:sub(1, -7)
else
  return mp.CLEAN
end
local l_0_2 = l_0_1
local l_0_3, l_0_4 = l_0_1:match("^([a-z0-9_-]+)%.([a-z]+)$")
if l_0_3 and (l_0_4 == "jpg" or l_0_4 == "jpeg" or l_0_4 == "png" or l_0_4 == "gif" or l_0_4 == "bmp" or l_0_4 == "txt" or l_0_4 == "bak" or l_0_4 == "old" or l_0_4 == "tmp" or l_0_4 == "xml" or l_0_4 == "pdf") then
  l_0_2 = l_0_3
end
if not l_0_2:match("^[a-z0-9_-]+$") then
  return mp.CLEAN
end
local l_0_5 = l_0_2:match("^artx_?i?%d+[a-z0-9_]*$") or l_0_2:match("^artex_?i?%d+[a-z0-9_]*$") or l_0_2:match("^artexct%d+$") or l_0_2:match("^artexstub%d+$")
if l_0_5 then
  return mp.INFECTED
end
local l_0_7 = l_0_2 == "artex" or l_0_2 == "artex_ad" or l_0_2:match("^artex_[a-z][a-z]?[a-z]?%d[a-z0-9]*$") or l_0_2:match("^artex_[a-z][a-z]?[a-z]?_[a-z0-9]*%d[a-z0-9]*$")
if not l_0_7 then
  return mp.CLEAN
end
return mp.INFECTED
