-- Threat: !InfrastructureShared
-- Name: 32b352e9a6d8
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or type(l_0_0.utf8p1) ~= "string" or #l_0_0.utf8p1 > 1024 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p1)
if string.sub(l_0_1, -4) ~= ".msh" then
  return mp.CLEAN
end
if string.find(l_0_1, "\\logfiles\\", 1, true) or string.find(l_0_1, "\\logs\\", 1, true) or string.find(l_0_1, "\\log\\", 1, true) then
  return mp.CLEAN
end
local l_0_2 = string.lower(bm.get_imagepath() or "")
if string.sub(l_0_2, -17) == "\\inetsrv\\w3wp.exe" then
  return mp.CLEAN
end
if string.match(l_0_2, "\\dotnet%.exe$") or string.find(l_0_2, "\\spm_log-backend\\", 1, true) then
  return mp.CLEAN
end
local l_0_3 = false
local l_0_4 = bm.get_current_process_startup_info()
local l_0_5 = type(l_0_4) == "table" and l_0_4.ppid or nil
local l_0_6 = 1
while not l_0_3 and l_0_6 <= 4 and l_0_5 ~= nil do
  local l_0_7, l_0_8 = pcall(mp.GetParentProcInfo, l_0_5)
  if not l_0_7 or type(l_0_8) ~= "table" or type(l_0_8.image_path) ~= "string" then
    l_0_5 = nil
  elseif string.lower(string.sub(l_0_8.image_path, -17)) == "\\inetsrv\\w3wp.exe" then
    l_0_3 = true
  else
    l_0_5 = l_0_8.ppid
  end
  l_0_6 = l_0_6 + 1
end
if not l_0_3 then
  return mp.CLEAN
end
if string.match(l_0_1, "^%a:\\programdata\\") or string.match(l_0_1, "^%a:\\program files\\") or string.match(l_0_1, "^%a:\\program files %(x86%)\\") or string.match(l_0_1, "^%a:\\users\\public\\") or string.match(l_0_1, "^%a:\\windows\\") then
  bm.add_related_file(l_0_0.utf8p1)
end
bm.add_related_string("IISRmmConfigLeaf", string.match(l_0_1, "([^\\]+)$") or "?", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1219", "IISRmmImplant")
return mp.INFECTED
