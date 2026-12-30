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
local l_0_3 = string.match(l_0_1, "([^\\]+)$") or ""
local l_0_5 = #l_0_3 == 12 and string.match(l_0_3, "^[a-z0-5]+%.msh$") ~= nil
local l_0_6 = false
local l_0_7 = bm.get_current_process_startup_info()
local l_0_8 = type(l_0_7) == "table" and l_0_7.ppid or nil
local l_0_9 = 1
while not l_0_6 and l_0_9 <= 4 and l_0_8 ~= nil do
  local l_0_10, l_0_11 = pcall(mp.GetParentProcInfo, l_0_8)
  if not l_0_10 or type(l_0_11) ~= "table" or type(l_0_11.image_path) ~= "string" then
    l_0_8 = nil
  elseif string.lower(string.sub(l_0_11.image_path, -17)) == "\\inetsrv\\w3wp.exe" then
    l_0_6 = true
  else
    l_0_8 = l_0_11.ppid
  end
  l_0_9 = l_0_9 + 1
end
if not l_0_6 then
  return mp.CLEAN
end
local l_0_12 = "name"
if l_0_3 ~= "meshagent.msh" then
  l_0_12 = "unverified"
  local l_0_13, l_0_14 = pcall(sysio.ReadFile, l_0_0.utf8p1, 0, 2048)
  if l_0_13 and type(l_0_14) == "string" and 0 < #l_0_14 then
    local l_0_15 = string.gsub(l_0_14, "%z", "")
    local l_0_16 = string.lower(l_0_15)
    if not string.find(l_0_16, "meshserver=", 1, true) and not string.find(l_0_16, "meshid=", 1, true) then
      return mp.CLEAN
    end
    l_0_12 = "content"
  end
  if l_0_5 and l_0_12 ~= "content" then
    return mp.CLEAN
  end
end
bm.add_related_string("IISRmmEvidence", l_0_12, bm.RelatedStringBMReport)
if string.match(l_0_1, "^%a:\\programdata\\") or string.match(l_0_1, "^%a:\\program files\\") or string.match(l_0_1, "^%a:\\program files %(x86%)\\") or string.match(l_0_1, "^%a:\\users\\public\\") or string.match(l_0_1, "^%a:\\windows\\") then
  bm.add_related_file(l_0_0.utf8p1)
end
bm.add_related_string("IISRmmConfigLeaf", string.match(l_0_1, "([^\\]+)$") or "?", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1219", "IISRmmImplant")
return mp.INFECTED
