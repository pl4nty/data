-- Threat: !InfrastructureShared
-- Name: dbb3dec7ce34
-- Type: 21

local l_0_0 = {
  ["certutil.exe"] = true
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
for l_0_5, l_0_6 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false,
  this_sigattrlog[4] or false,
  this_sigattrlog[5] or false,
  this_sigattrlog[6] or false
}) do
  if l_0_4 == nil and l_0_6 and l_0_6.matched and type(l_0_6.utf8p1) == "string" and #l_0_6.utf8p1 < 1024 then
    l_0_4 = string.lower(l_0_6.utf8p1)
  end
end
if l_0_4 == nil then
  return mp.CLEAN
end
local l_0_7 = string.match(l_0_4, "%.([%w]+)$")
local l_0_8 = {
  aspx = true,
  ashx = true,
  asmx = true,
  asp = true,
  jsp = true,
  jspx = true,
  php = true,
  phtml = true,
  cshtml = true
}
if l_0_7 == nil or not l_0_8[l_0_7] then
  return mp.CLEAN
end
if string.find(l_0_4, "\\windows\\system32\\", 1, true) then
  return mp.CLEAN
end
local l_0_9 = bm.get_current_process_startup_info()
if type(l_0_9) ~= "table" or type(l_0_9.command_line) ~= "string" or #l_0_9.command_line > 4096 then
  return mp.CLEAN
end
local l_0_10 = MpCommon.CommandLineToArgv(l_0_9.command_line)
if type(l_0_10) ~= "table" then
  return mp.CLEAN
end
local l_0_11 = false
for l_0_12 = 2, #l_0_10 do
  local l_0_13 = l_0_10[l_0_12]
  if type(l_0_13) ~= "string" then
    return mp.CLEAN
  end
  l_0_13 = string.lower(l_0_13)
  if l_0_13 == "-decode" or l_0_13 == "/decode" or l_0_13 == "-decodehex" or l_0_13 == "/decodehex" then
    l_0_11 = true
    break
  end
end
if not l_0_11 then
  return mp.CLEAN
end
local l_0_14 = l_0_9.ppid
local l_0_15
local l_0_16 = 1
while l_0_16 <= 4 and l_0_14 ~= nil and l_0_15 == nil do
  local l_0_17, l_0_18 = pcall(mp.GetParentProcInfo, l_0_14)
  if not l_0_17 or type(l_0_18) ~= "table" or type(l_0_18.image_path) ~= "string" then
    l_0_14 = nil
  else
    local l_0_19 = string.match(string.lower(l_0_18.image_path), "([^\\]+)$") or ""
    if l_0_1[l_0_19] or string.match(l_0_19, "^tomcat%d*%.exe$") then
      l_0_15 = l_0_19
    else
      l_0_14 = l_0_18.ppid
    end
  end
  l_0_16 = l_0_16 + 1
end
if l_0_15 == nil then
  return mp.CLEAN
end
bm.add_related_string("ServerRoot", l_0_15, bm.RelatedStringBMReport)
bm.add_related_string("SafeKillTarget", l_0_3, bm.RelatedStringBMReport)
bm.add_related_string("WebshellDecodedPage", l_0_4, bm.RelatedStringBMReport)
if sysio.IsFileExists(l_0_4) then
  bm.add_related_file(l_0_4)
end
return mp.INFECTED
