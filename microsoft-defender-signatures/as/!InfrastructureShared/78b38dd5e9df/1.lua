-- Threat: !InfrastructureShared
-- Name: 78b38dd5e9df
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0
if this_sigattrlog[1] ~= nil and this_sigattrlog[1].matched then
  l_0_0 = this_sigattrlog[1].utf8p1
elseif this_sigattrlog[2] ~= nil and this_sigattrlog[2].matched then
  l_0_0 = this_sigattrlog[2].utf8p1
end
if type(l_0_0) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
local l_0_2, l_0_3 = string.match(l_0_1, "^(.*)\\([^\\]+)$")
if l_0_2 == nil or l_0_3 == nil then
  return mp.CLEAN
end
if string.find(l_0_1, "\\rapid7\\insight agent\\", 1, true) then
  return mp.CLEAN
end
local l_0_4 = string.gsub(l_0_3, "%.gz$", "")
if not string.match(l_0_4, "%.hiv$") and not string.match(l_0_4, "%.save$") then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_4, "(sam)%.%a+$") or string.match(l_0_4, "(system)%.%a+$") or string.match(l_0_4, "(security)%.%a+$") or string.match(l_0_4, "(sys)%.%a+$") or string.match(l_0_4, "(sec)%.%a+$") or string.match(l_0_4, "^(sam)%d%d%d%d+%.") or string.match(l_0_4, "^(sys)%d%d%d%d+%.") or string.match(l_0_4, "^(sec)%d%d%d%d+%.") or string.match(l_0_4, "^(system)%d%d%d%d+%.")
if l_0_5 == nil then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_2, "\\([^\\]+)$") or ""
local l_0_7 = string.match(l_0_4, "^_?i%d%d%d+_") or string.match(l_0_4, "^%a+_i%d%d%d+_") or string.match(l_0_4, "^%a+%d%d%d%d+%.") or string.match(l_0_4, "^artx_") or string.match(l_0_4, "^artex_") or string.match(l_0_4, "^artx%d+_") or string.match(l_0_4, "^zz%d%d%d+_") or string.match(l_0_6, "^_?i%d%d%d+$") or string.match(l_0_6, "^%a+_i%d%d%d+$") or string.match(l_0_6, "^zz%d%d%d+$") or string.match(l_0_6, "^a%d%d%d%d+$")
if not l_0_7 then
  return mp.CLEAN
end

local function l_0_8(l_1_0)
  return string.match(l_1_0, "\\ir_agent%.exe$") ~= nil or string.match(l_1_0, "\\arcgispro%.exe$") ~= nil
end

local l_0_9 = bm.get_imagepath()
local l_0_10 = type(l_0_9) == "string" and string.lower(l_0_9) or ""
if l_0_8(l_0_10) then
  return mp.CLEAN
end
local l_0_11 = bm.get_current_process_startup_info()
local l_0_12 = type(l_0_11) == "table" and l_0_11.ppid or nil
for l_0_13 = 1, 2 do
  if l_0_12 == nil then
    break
  end
  local l_0_14, l_0_15 = pcall(mp.GetParentProcInfo, l_0_12)
  if not l_0_14 or type(l_0_15) ~= "table" then
    break
  end
  if type(l_0_15.image_path) == "string" and l_0_8(string.lower(l_0_15.image_path)) then
    return mp.CLEAN
  end
  l_0_12 = l_0_15.ppid
end
local l_0_16 = string.match(l_0_10, "([^\\]+)$") or "?"
local l_0_17 = {
  ["reg.exe"] = true,
  ["cmd.exe"] = true,
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true,
  ["certutil.exe"] = true
}
local l_0_18 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["sqlagent.exe"] = true,
  ["java.exe"] = true,
  ["javaw.exe"] = true,
  ["php-cgi.exe"] = true,
  ["php.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["postgres.exe"] = true,
  ["mysqld.exe"] = true,
  ["coldfusion.exe"] = true,
  ["svchost.exe"] = true,
  ["services.exe"] = true,
  ["lsass.exe"] = true,
  ["wsmprovhost.exe"] = true,
  ["wmiprvse.exe"] = true,
  ["explorer.exe"] = true,
  ["sftp-server.exe"] = true,
  ["sshd.exe"] = true
}
local l_0_19 = "other"
if l_0_17[l_0_16] then
  l_0_19 = "tool"
elseif l_0_18[l_0_16] or string.match(l_0_16, "^tomcat%d*%.exe$") then
  l_0_19 = "protected"
end
bm.add_related_string("ArtexForkWriterClass", l_0_19, bm.RelatedStringBMReport)
bm.add_related_string("ArtexForkWriter", l_0_16, bm.RelatedStringBMReport)
bm.add_related_file(l_0_0)
bm.add_related_string("ArtexForkHive", l_0_5, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1003.002", "ArtexForkHiveDumpAnyWriter")
return mp.INFECTED
