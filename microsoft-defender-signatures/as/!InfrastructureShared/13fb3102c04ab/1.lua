-- Threat: !InfrastructureShared
-- Name: 13fb3102c04ab
-- Type: 21

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[6] or false,
  this_sigattrlog[7] or false,
  this_sigattrlog[8] or false,
  this_sigattrlog[9] or false,
  this_sigattrlog[10] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 then
    l_0_0 = string.lower(l_0_2.utf8p1)
    break
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
if string.find(l_0_0, "startexperiences", 1, true) then
  return mp.CLEAN
end
local l_0_3 = this_sigattrlog[3]
if l_0_3 and l_0_3.matched and l_0_3.utf8p1 and string.find(string.lower(l_0_3.utf8p1), "\\plesk\\admin\\", 1, true) then
  return mp.CLEAN
end
if string.find(l_0_0, "\\plesk\\admin\\", 1, true) then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_0, "([^\\]+)$")
if l_0_4 == nil then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_4, "^artx_?i%d%d%d+_[%w_]+%.%w+$") or string.match(l_0_4, "^artx%d%d+[%w_%-]*%.%w+$") or string.match(l_0_4, "^artex_%x%x%x%x%x%x+%.b64$") or string.match(l_0_4, "^artx_%x%x%x%x%x%x+%.b64$") or string.match(l_0_4, "^pm_i%d%d%d+_[%w_]+%.%w+$") or string.match(l_0_4, "^i%d%d%d+_scan%.%w+$") or string.match(l_0_4, "^i%d%d%d+_probe%.%w+$")
if not l_0_5 then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_4, "^artx%d%d%w*%.(%w+)$")
if l_0_6 then
  local l_0_7 = l_0_0:sub(1, #l_0_0 - #l_0_4)
  if (l_0_6 == "post" or l_0_6 == "res") and l_0_7:find("\\temporary asp.net files\\", 1, true) and l_0_4:match("^artx%d+%a%a%.") then
    return mp.CLEAN
  end
  if l_0_6 == "newcfg" and l_0_7:match("\\appdata\\local\\temp\\$") and l_0_4:match("^artx%d%d%d%a%.newcfg$") then
    return mp.CLEAN
  end
  if l_0_6 == "zip" and l_0_7:match("\\aterm\\archive\\data\\out\\$") and #l_0_4 == 22 and l_0_4:match("^artx%d+%.zip$") then
    return mp.CLEAN
  end
  if l_0_6 == "xml" and l_0_7:match("\\svc\\xml\\applicationresponse\\%d+\\$") and l_0_4:match("^artx(%d+)tx%1%.xml$") then
    return mp.CLEAN
  end
end
local l_0_8 = string.match(l_0_4, "^artx[%w][%w][%w][%w]%.(%a+)$")
if l_0_8 == "post" or l_0_8 == "res" or l_0_8 == "tmp" or l_0_8 == "newcfg" then
  local l_0_9 = l_0_0:sub(1, #l_0_0 - #l_0_4)
  if l_0_9:find("\\temporary asp.net files\\", 1, true) or l_0_9:find("\\uploads\\", 1, true) or l_0_9:find("\\appdata\\local\\temp\\", 1, true) then
    return mp.CLEAN
  end
  if (l_0_8 == "newcfg" or l_0_8 == "tmp") and l_0_9:match("^%a:\\windows\\temp\\$") then
    local l_0_10 = string.match(string.lower(bm.get_imagepath() or ""), "([^\\]+)$") or ""
    if l_0_10 == "w3wp.exe" or l_0_10 == "inetinfo.exe" then
      return mp.CLEAN
    end
  end
end
bm.add_related_string("ArtexArtifact", l_0_0, bm.RelatedStringBMReport)
return mp.INFECTED
