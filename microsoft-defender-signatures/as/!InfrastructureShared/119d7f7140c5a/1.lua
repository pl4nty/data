-- Threat: !InfrastructureShared
-- Name: 119d7f7140c5a
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 12 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
local l_0_3 = string.lower(string.match(l_0_1, "^%s*\"([^\"]+)\"") or string.match(l_0_1, "^%s*(%S+)") or "")
local l_0_4 = string.gsub(string.match(l_0_3, "([^\\/]+)$") or l_0_3, "%.exe$", "")
local l_0_5 = {
  cmd = true,
  powershell = true,
  pwsh = true,
  certutil = true,
  curl = true,
  bitsadmin = true,
  reg = true,
  schtasks = true,
  cscript = true,
  wscript = true,
  mshta = true,
  rundll32 = true,
  regsvr32 = true
}
if not l_0_5[l_0_4] then
  return mp.CLEAN
end
for l_0_6, l_0_7 in ipairs({
  "\\jenkins\\",
  "\\_work\\",
  "@tmp\\durable-",
  "\\teamcity\\",
  "\\toolbase\\",
  ".csproj",
  ".vcxproj",
  "msbuild"
}) do
  if string.find(l_0_2, l_0_7, 1, true) then
    return mp.CLEAN
  end
end
local l_0_8 = "(?i)(^|[^a-z0-9_])((artx|artex)(_?i)?[0-9]{2,}[a-z0-9_-]*|artex[0-9a-f]{16}|(artx|artex)_[0-9a-f]{6,}\\.b64|(pm|zz|zzz|mini|race|rce|mf)_i[0-9]{3,}[_a-z0-9]*|i[0-9]{3,}_(scan|probe|cmd|gp|ldr|enc|loader|dump|drop|srv[0-9]*|trg|who|ask)([^a-z0-9]|$))"
if not MpCommon.StringRegExpSearch(l_0_8, l_0_2) then
  return mp.CLEAN
end
local l_0_9 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["sqlagent.exe"] = true,
  ["java.exe"] = true,
  ["javaw.exe"] = true,
  ["tomcat.exe"] = true,
  ["tomcat8.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["php-cgi.exe"] = true,
  ["php.exe"] = true,
  ["httpd.exe"] = true,
  ["postgres.exe"] = true,
  ["nginx.exe"] = true,
  ["mt5access64.exe"] = true,
  ["mtdcsrv.exe"] = true,
  ["sapwebdisp.exe"] = true
}
local l_0_10 = l_0_0
for l_0_11 = 1, 4 do
  local l_0_12
  if l_0_11 == 1 then
    l_0_12 = mp.GetParentProcInfo()
  else
    l_0_12 = mp.GetParentProcInfo(l_0_10)
  end
  if l_0_12 == nil or l_0_12.image_path == nil then
    break
  end
  local l_0_13 = string.match(string.lower(l_0_12.image_path), "([^\\]+)$")
  if l_0_13 ~= nil and l_0_9[l_0_13] then
    if l_0_13 == "java.exe" or l_0_13 == "javaw.exe" or l_0_13 == "mt5access64.exe" or l_0_13 == "mtdcsrv.exe" or l_0_13 == "sapwebdisp.exe" then
      local l_0_14 = l_0_2:match("^%s*\"([^\"]+)\"") or l_0_2:match("^%s*(%S+)") or ""
      local l_0_15 = l_0_14:match("([^\\/]+)$") or l_0_14
      if l_0_15:match("gcc%.exe$") or l_0_15:match("g%+%+%.exe$") or l_0_15:match("^cc[%w_]*%.exe$") or l_0_15 == "cproc.exe" or l_0_15 == "ld.exe" or l_0_15 == "as.exe" or l_0_15 == "ar.exe" or l_0_15:find("clang", 1, true) or l_0_15 == "iccarm.exe" or l_0_15:match("%-ld%.exe$") or l_0_15:match("%-as%.exe$") or l_0_15:match("%-ar%.exe$") then
        return mp.CLEAN
      end
      local l_0_16 = "(?i)(^|[^a-z0-9_])((artx|artex)(_?i)?[0-9]{2,}|artex[0-9a-f]{16})"
      if not MpCommon.StringRegExpSearch(l_0_16, l_0_2) then
        return mp.CLEAN
      end
    end
    return mp.INFECTED
  end
  if l_0_12.ppid == nil then
    break
  end
  l_0_10 = l_0_12.ppid
end
return mp.CLEAN
