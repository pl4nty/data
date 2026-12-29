-- Threat: !InfrastructureShared
-- Name: 182916cadb0f
-- Type: 21

if not mp.get_mpattribute("MpIsPowerShellAMSIScan") and not mp.get_mpattribute("MpIsRunDialogAmsiScan") then
  return mp.CLEAN
end
if mp.get_mpattribute("SCRIPT:MaleficAms.AP") then
  return mp.CLEAN
end
local l_0_0 = mp.getfilesize()
if 512 < l_0_0 then
  return mp.CLEAN
end
local l_0_1 = mp.GetBruteMatchData()
local l_0_2 = ""
if l_0_1.is_header then
  l_0_2 = tostring(headerpage)
else
  l_0_2 = tostring(footerpage)
end
l_0_2 = string.lower(l_0_2)
l_0_2 = string.gsub(l_0_2, "%z", "")
l_0_2 = string.gsub(l_0_2, " ", "")
l_0_2 = string.gsub(l_0_2, "'%+'", "")
l_0_2 = string.gsub(l_0_2, "'", "")
l_0_2 = string.gsub(l_0_2, "`", "")
if string.find(l_0_2, ".cc/", 1, true) or string.find(l_0_2, ".beer/", 1, true) or string.find(l_0_2, ".icu/", 1, true) or string.find(l_0_2, ".sbs/", 1, true) or string.find(l_0_2, ".top/", 1, true) or string.find(l_0_2, "?sid=", 1, true) or string.find(l_0_2, ".jsdelivr.net/g", 1, true) or string.find(l_0_2, "/%x%x%x%x%x+") or string.find(l_0_2, "=%x%x%x%x%x+") then
  return mp.INFECTED
end
return mp.CLEAN
