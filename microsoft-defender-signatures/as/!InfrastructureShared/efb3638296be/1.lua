-- Threat: !InfrastructureShared
-- Name: efb3638296be
-- Type: 21

local l_0_0 = {
  ["cmd.exe"] = true,
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true
}
local l_0_1 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["php-cgi.exe"] = true,
  ["httpd.exe"] = true
}
local l_0_2 = bm.get_current_process_startup_info()
if type(l_0_2) ~= "table" or type(l_0_2.command_line) ~= "string" or #l_0_2.command_line > 4096 then
  return mp.CLEAN
end
local l_0_3 = string.lower(bm.get_imagepath() or "")
local l_0_4 = string.match(l_0_3, "([^\\]+)$") or l_0_3
if not l_0_0[l_0_4] then
  return mp.CLEAN
end
local l_0_5
for l_0_6, l_0_7 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false,
  this_sigattrlog[4] or false,
  this_sigattrlog[5] or false,
  this_sigattrlog[6] or false
}) do
  if l_0_5 == nil and l_0_7 and l_0_7.matched and type(l_0_7.utf8p1) == "string" and #l_0_7.utf8p1 < 1024 then
    l_0_5 = string.lower(l_0_7.utf8p1)
  end
end
if l_0_5 == nil then
  return mp.CLEAN
end
if string.find(l_0_5, "startexperiences", 1, true) or string.find(l_0_5, "\\plesk\\admin\\", 1, true) then
  return mp.CLEAN
end
local l_0_8 = string.match(l_0_5, "([^\\]+)$")
if l_0_8 == nil then
  return mp.CLEAN
end
local l_0_9 = string.match(l_0_8, "^i%d%d%d+_probe%.%w+$") or string.match(l_0_8, "^i%d%d%d+_scan%.%w+$") or string.match(l_0_8, "^artex_%x%x%x%x%x%x+%.b64$") or string.match(l_0_8, "^artx_%x%x%x%x%x%x+%.b64$") or string.match(l_0_8, "^artx_?i%d%d%d+_[%w_]+%.%w+$") or string.match(l_0_8, "^pm_i%d%d%d+_[%w_]+%.%w+$")
if not l_0_9 then
  return mp.CLEAN
end
local l_0_10 = l_0_2.ppid
local l_0_11
local l_0_12 = 1
while l_0_12 <= 4 and l_0_10 ~= nil and l_0_11 == nil do
  local l_0_13, l_0_14 = pcall(mp.GetParentProcInfo, l_0_10)
  if not l_0_13 or type(l_0_14) ~= "table" or type(l_0_14.image_path) ~= "string" then
    l_0_10 = nil
  else
    local l_0_15 = string.match(string.lower(l_0_14.image_path), "([^\\]+)$") or ""
    if l_0_1[l_0_15] or string.match(l_0_15, "^tomcat%d*%.exe$") then
      l_0_11 = l_0_15
    else
      l_0_10 = l_0_14.ppid
    end
  end
  l_0_12 = l_0_12 + 1
end
if l_0_11 == nil then
  return mp.CLEAN
end
bm.add_related_string("ServerRoot", l_0_11, bm.RelatedStringBMReport)
bm.add_related_string("SafeKillTarget", l_0_4, bm.RelatedStringBMReport)
bm.add_related_string("ArtexArtifact", l_0_5, bm.RelatedStringBMReport)
if sysio.IsFileExists(l_0_5) then
  bm.add_related_file(l_0_5)
end
return mp.INFECTED
