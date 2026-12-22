-- Threat: !InfrastructureShared
-- Name: 15bd71b3c99b2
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
local l_0_3 = "(?i)(^|[^a-z0-9_])((artx|artex)(_?i)?[0-9]{2,}[a-z0-9_-]*|artex[0-9a-f]{16}|(artx|artex)_[0-9a-f]{6,}\\.b64|(pm|zz|zzz|mini|race|rce|mf)_i[0-9]{3,}[_a-z0-9]*|i[0-9]{3,}_(scan|probe|cmd|gp|ldr|enc|loader|dump|drop|srv[0-9]*|trg|p|who|shell|ask)([^a-z0-9]|$))"
if not MpCommon.StringRegExpSearch(l_0_3, l_0_2) then
  return mp.CLEAN
end
local l_0_4 = {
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
local l_0_5 = l_0_0
for l_0_6 = 1, 4 do
  local l_0_7
  if l_0_6 == 1 then
    l_0_7 = mp.GetParentProcInfo()
  else
    l_0_7 = mp.GetParentProcInfo(l_0_5)
  end
  if l_0_7 == nil or l_0_7.image_path == nil then
    break
  end
  local l_0_8 = string.match(string.lower(l_0_7.image_path), "([^\\]+)$")
  if l_0_8 ~= nil and l_0_4[l_0_8] then
    if l_0_8 == "java.exe" or l_0_8 == "javaw.exe" then
      local l_0_9 = l_0_2:match("^%s*\"([^\"]+)\"") or l_0_2:match("^%s*(%S+)") or ""
      local l_0_10 = l_0_9:match("([^\\/]+)$") or l_0_9
      if l_0_10:match("gcc%.exe$") or l_0_10:match("g%+%+%.exe$") or l_0_10:match("^cc[%w_]*%.exe$") or l_0_10 == "cproc.exe" or l_0_10 == "ld.exe" or l_0_10 == "as.exe" or l_0_10 == "ar.exe" or l_0_10:find("clang", 1, true) or l_0_10 == "iccarm.exe" or l_0_10:match("%-ld%.exe$") or l_0_10:match("%-as%.exe$") or l_0_10:match("%-ar%.exe$") then
        return mp.CLEAN
      end
      local l_0_11 = "(?i)(^|[^a-z0-9_])((artx|artex)(_?i)?[0-9]{2,}|artex[0-9a-f]{16})"
      if not MpCommon.StringRegExpSearch(l_0_11, l_0_2) then
        return mp.CLEAN
      end
    end
    if l_0_6 == 1 and l_0_8 == "java.exe" and l_0_2:find("\\toolbase\\_ldata\\", 1, true) then
      local l_0_12 = l_0_2:match("^%s*\"([^\"]+)\"") or l_0_2:match("^%s*(%S+)")
      if l_0_12 and not l_0_12:find("\\..\\", 1, true) and (l_0_12 == "c:\\toolbase\\_ldata\\hightec_ifx\\bin\\tricore-gcc.exe" or l_0_12:match("^c:\\toolbase\\_ldata\\hightec_ifx\\.+\\bin\\tricore%-gcc%.exe$") or l_0_12:match("^c:\\toolbase\\_ldata\\greenhills_arm\\[^\\]+\\ccarm%.exe$")) then
        local l_0_13, l_0_14 = l_0_2:gsub("%f[%w_]i%d%d%d+_p%f[^%w]", " ")
        if 0 < l_0_14 and not MpCommon.StringRegExpSearch(l_0_3, l_0_13) then
          return mp.CLEAN
        end
      end
    end
    return mp.INFECTED
  end
  if l_0_7.ppid == nil then
    break
  end
  l_0_5 = l_0_7.ppid
end
return mp.CLEAN
