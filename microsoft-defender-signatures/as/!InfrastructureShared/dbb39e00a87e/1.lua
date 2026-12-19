-- Threat: !InfrastructureShared
-- Name: dbb39e00a87e
-- Type: 21

local l_0_0 = {
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true,
  ["cmd.exe"] = true,
  ["certutil.exe"] = true,
  ["curl.exe"] = true,
  ["bitsadmin.exe"] = true
}
local l_0_1 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["php-cgi.exe"] = true,
  ["httpd.exe"] = true
}
local l_0_2 = string.lower(bm.get_imagepath() or "")
local l_0_3 = string.match(l_0_2, "([^\\]+)$") or l_0_2
if not l_0_0[l_0_3] then
  return mp.CLEAN
end
local l_0_4
local l_0_5 = false
for l_0_6, l_0_7 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false,
  this_sigattrlog[4] or false,
  this_sigattrlog[5] or false,
  this_sigattrlog[6] or false
}) do
  if l_0_7 and l_0_7.matched then
    if not l_0_4 then
      l_0_4 = l_0_7
    elseif type(l_0_7.timestamp) ~= "number" or type(l_0_4.timestamp) ~= "number" then
      if l_0_7.utf8p1 ~= l_0_4.utf8p1 then
        return mp.CLEAN
      end
    elseif l_0_7.timestamp > l_0_4.timestamp then
      l_0_4, l_0_5 = l_0_7, false
    elseif l_0_7.timestamp == l_0_4.timestamp and l_0_7.utf8p1 ~= l_0_4.utf8p1 then
      l_0_5 = true
    end
  end
end
if not l_0_4 or l_0_5 or type(l_0_4.utf8p1) ~= "string" or #l_0_4.utf8p1 >= 1024 then
  return mp.CLEAN
end
local l_0_8 = string.lower(l_0_4.utf8p1)
local l_0_9 = string.match(l_0_8, "([^\\]+)$")
if l_0_9 == nil then
  return mp.CLEAN
end
local l_0_10 = string.match(l_0_9, "%.([a-z]+)$")
local l_0_11 = {
  aspx = true,
  ashx = true,
  asmx = true,
  asp = true,
  jsp = true,
  php = true
}
if not l_0_10 or not l_0_11[l_0_10] then
  return mp.CLEAN
end
local l_0_12 = string.match(l_0_9, "^artx") or string.match(l_0_9, "^artex") or string.match(l_0_9, "^arx%d+%.") or string.match(l_0_9, "^pm_i%d+") or string.match(l_0_9, "^mf_i%d%d%d+[._%a]") or string.match(l_0_9, "^i%d%d%d+[.%a]") or string.match(l_0_9, "^i%d%d%d+_") or string.match(l_0_9, "^cmd%d%d%d+%.") or string.match(l_0_9, "^zzartx%d+%.") or string.match(l_0_9, "^%a+_i%d%d%d+") or string.match(l_0_9, "^%a+_%a+_i%d%d%d+")
if not l_0_12 then
  return mp.CLEAN
end
if l_0_10 == "php" then
  if string.find(l_0_8, "\\cache\\ses\\", 1, true) then
    return mp.CLEAN
  end
  if string.match(l_0_8, "\\logs\\%d%d%d%d\\%d%d\\i%d+%.php$") then
    return mp.CLEAN
  end
  local l_0_13 = string.match(l_0_9, "([0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v]*)")
  if l_0_13 and #l_0_13 <= 28 and string.find(l_0_13, "[g-v]") then
    return mp.CLEAN
  end
end
local l_0_14 = bm.get_current_process_startup_info()
if type(l_0_14) ~= "table" or l_0_14.ppid == nil then
  return mp.CLEAN
end
local l_0_15 = l_0_14.ppid
local l_0_16
local l_0_17 = 1
while l_0_17 <= 4 and l_0_15 ~= nil and l_0_16 == nil do
  local l_0_18, l_0_19 = pcall(mp.GetParentProcInfo, l_0_15)
  if not l_0_18 or type(l_0_19) ~= "table" or type(l_0_19.image_path) ~= "string" then
    l_0_15 = nil
  else
    local l_0_20 = string.match(string.lower(l_0_19.image_path), "([^\\]+)$") or ""
    if l_0_1[l_0_20] or string.match(l_0_20, "^tomcat%d*%.exe$") then
      l_0_16 = l_0_20
    else
      l_0_15 = l_0_19.ppid
    end
  end
  l_0_17 = l_0_17 + 1
end
if l_0_16 == nil then
  return mp.CLEAN
end
bm.add_related_string("ServerRoot", l_0_16, bm.RelatedStringBMReport)
bm.add_related_string("SafeKillTarget", l_0_3, bm.RelatedStringBMReport)
bm.add_related_string("ArtexPage", l_0_8, bm.RelatedStringBMReport)
if sysio.IsFileExists(l_0_8) then
  bm.add_related_file(l_0_8)
end
return mp.INFECTED
