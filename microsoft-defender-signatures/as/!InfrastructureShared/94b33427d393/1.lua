-- Threat: !InfrastructureShared
-- Name: 94b33427d393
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
local l_0_2 = string.match(l_0_1, "\\([^\\]+)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_1, "\\programdata\\(zz%d%d%d%d+probe)\\") or string.match(l_0_1, "\\programdata\\(zz%d%d%d%d+)\\")
local l_0_4 = string.match(l_0_1, "\\temp\\(zz%d%d%d%d+[%w_]*%.ps1)$") or string.match(l_0_1, "\\temp\\(zz%d%d%d%d+[%w_]*%.vbs)$")
if l_0_3 == nil and l_0_4 == nil then
  return mp.CLEAN
end
local l_0_5 = bm.get_imagepath()
local l_0_6 = type(l_0_5) == "string" and string.lower(l_0_5) or ""
if string.find(l_0_6, "\\sfapplications\\", 1, true) or string.find(l_0_6, "\\wfroot\\_app\\", 1, true) or string.find(l_0_6, "\\kryon robot\\", 1, true) or string.find(l_0_6, "\\x-ways forensics\\", 1, true) or string.match(l_0_6, "\\sqlps%.exe$") then
  return mp.CLEAN
end
if string.match(l_0_6, "\\javaw?%.exe$") then
  local l_0_7 = bm.get_current_process_startup_info()
  local l_0_8 = type(l_0_7) == "table" and type(l_0_7.command_line) == "string" and string.lower(l_0_7.command_line) or ""
  if string.find(l_0_8, "-agentlib:jdwp", 1, true) then
    return mp.CLEAN
  end
end
if l_0_3 ~= nil then
  local l_0_10 = string.match(l_0_2, "^zzd%d*%.dll$") or l_0_2 == "zzd_ran.txt" or string.match(l_0_2, "^bk_.+%.txt$") or string.match(l_0_2, "^cred_") or string.match(l_0_2, "^zz%d%d%d%d+")
  if not l_0_10 then
    return mp.CLEAN
  end
end
local l_0_11 = string.match(l_0_6, "([^\\]+)$") or "?"
local l_0_12 = {
  ["wscript.exe"] = true,
  ["cscript.exe"] = true,
  ["mshta.exe"] = true,
  ["rundll32.exe"] = true,
  ["reg.exe"] = true,
  ["cmd.exe"] = true,
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true,
  ["certutil.exe"] = true
}
local l_0_13 = {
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
local l_0_14 = "other"
if l_0_12[l_0_11] then
  l_0_14 = "tool"
elseif l_0_13[l_0_11] or string.match(l_0_11, "^tomcat%d*%.exe$") then
  l_0_14 = "protected"
end
bm.add_related_string("ArtexForkWriterClass", l_0_14, bm.RelatedStringBMReport)
bm.add_related_string("ArtexForkWriter", l_0_11, bm.RelatedStringBMReport)
bm.add_related_file(l_0_0)
bm.add_related_string("ArtexForkZzArtifact", l_0_2, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1555", "ArtexForkZzProbeStagingAnyWriter")
return mp.INFECTED
