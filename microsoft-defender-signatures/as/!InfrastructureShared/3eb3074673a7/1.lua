-- Threat: !InfrastructureShared
-- Name: 3eb3074673a7
-- Type: 21

local l_0_0 = {
  ["cmd.exe"] = true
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
if #l_0_5 < 32 then
  return mp.CLEAN
end
local l_0_6 = false
local l_0_7 = {}
for l_0_8, l_0_9, l_0_10 in string.gmatch(l_0_5, "()%f[%w]echo%s+[\"']?(%x+)[\"']?()") do
  local l_0_11 = l_0_5:sub(l_0_10, l_0_10)
  if #l_0_9 == 8 and l_0_11:match("[;&%s]") then
    local l_0_12 = l_0_9:sub(1, 4)
    l_0_7[l_0_12] = l_0_7[l_0_12] and l_0_7[l_0_12] ~= l_0_9 and "*" or l_0_9
  elseif #l_0_9 == 12 and not l_0_11:match("[%w_]") then
    local l_0_13 = l_0_7[l_0_9:sub(9)]
    local l_0_14 = l_0_8 - 1
    while 0 < l_0_14 and l_0_5:sub(l_0_14, l_0_14):match("%s") do
      l_0_14 = l_0_14 - 1
    end
    if l_0_13 and l_0_13 ~= l_0_9:sub(1, 8) and 0 < l_0_14 and l_0_5:sub(l_0_14, l_0_14):match("[;&]") then
      l_0_6 = true
    end
  end
end
if not l_0_6 then
  return mp.CLEAN
end
local l_0_15 = l_0_2.ppid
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
bm.add_related_string("SafeKillTarget", l_0_4, bm.RelatedStringBMReport)
bm.add_related_string("ArtexHexFrame", "paired", bm.RelatedStringBMReport)
return mp.INFECTED
