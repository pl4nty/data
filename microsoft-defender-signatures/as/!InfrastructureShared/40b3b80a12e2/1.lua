-- Threat: !InfrastructureShared
-- Name: 40b3b80a12e2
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
local l_0_2 = bm.get_current_process_startup_info()
if type(l_0_2) ~= "table" or type(l_0_2.command_line) ~= "string" or #l_0_2.command_line > 4096 then
  return mp.CLEAN
end
local l_0_3 = string.lower(bm.get_imagepath() or "")
local l_0_4 = string.match(l_0_3, "([^\\]+)$") or l_0_3
if not l_0_0[l_0_4] then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_2.command_line)
local l_0_6 = string.match(l_0_5, "%s[%-/]decode%s+(.+)$")
if not l_0_6 then
  return mp.CLEAN
end

local function l_0_7(l_1_0)
  if string.sub(l_1_0, 1, 1) == "\"" then
    return string.match(l_1_0, "^\"([^\"]+)\"(%s.*)$")
  end
  return string.match(l_1_0, "^([^%s\"]+)(%s.*)$")
end

local l_0_8, l_0_9 = l_0_7(l_0_6 .. " ")
if not l_0_9 then
  return mp.CLEAN
end
local l_0_10, l_0_11 = l_0_7((l_0_9:gsub("^%s+", "")))
if not l_0_11 or string.find(l_0_11, "%S") then
  return mp.CLEAN
end
if l_0_8 == nil or l_0_10 == nil then
  return mp.CLEAN
end
local l_0_12 = string.match(l_0_10, "%.([%w]+)$")
local l_0_13 = {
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
if l_0_12 == nil or not l_0_13[l_0_12] then
  return mp.CLEAN
end
if string.find(l_0_10, "\\windows\\system32\\", 1, true) then
  return mp.CLEAN
end
local l_0_14 = l_0_2.ppid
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
bm.add_related_string("SafeKillTarget", l_0_4, bm.RelatedStringBMReport)
bm.add_related_string("WebshellDecodedPage", l_0_10, bm.RelatedStringBMReport)
bm.add_related_string("WebshellEncodedSource", l_0_8, bm.RelatedStringBMReport)
return mp.INFECTED
