-- Threat: !InfrastructureShared
-- Name: 84b3461c17c3
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]
if not (l_0_0 and l_0_0.matched and l_0_1) or not l_0_1.matched then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_1.timestamp) ~= "number" or l_0_0.timestamp <= 0 or l_0_1.timestamp <= l_0_0.timestamp or l_0_1.timestamp - l_0_0.timestamp > 600000000 then
  return mp.CLEAN
end
local l_0_2 = l_0_0.utf8p1
local l_0_3 = l_0_1.utf8p1
local l_0_4 = l_0_1.utf8p2
if type(l_0_2) ~= "string" or type(l_0_3) ~= "string" or type(l_0_4) ~= "string" or 1024 < #l_0_2 or 1024 < #l_0_3 or 1024 < #l_0_4 then
  return mp.CLEAN
end
local l_0_5 = MpCommon.PathToWin32Path(l_0_2)
local l_0_6 = MpCommon.PathToWin32Path(l_0_3)
if type(l_0_5) ~= "string" or type(l_0_6) ~= "string" then
  return mp.CLEAN
end
l_0_5 = string.lower(l_0_5)
local l_0_7 = l_0_5:match("^%a:\\.+\\([%w_%-]+)%.aspx$")
if not l_0_7 or 64 < #l_0_7 or contains(l_0_5, {
  "\\temporary asp.net files\\",
  "\\temp\\",
  "\\cache\\",
  "\\backup\\",
  "\\packages\\",
  "\\bin\\",
  "\\obj\\",
  "\\logs\\",
  "\\tests\\",
  "\\samples\\",
  "\\test\\",
  "\\..\\"
}) then
  return mp.CLEAN
end
l_0_6 = string.lower(l_0_6)
if not l_0_6:match("^%a:\\windows\\system32\\whoami%.exe$") and not l_0_6:match("^%a:\\windows\\syswow64\\whoami%.exe$") then
  return mp.CLEAN
end
local l_0_8, l_0_9 = pcall(MpCommon.CommandLineToArgv, l_0_4)
if not l_0_8 or type(l_0_9) ~= "table" or type(l_0_9[1]) ~= "string" or l_0_9[2] ~= nil then
  return mp.CLEAN
end
local l_0_10 = string.lower(l_0_9[1]):match("([^\\]+)$")
if l_0_10 ~= "whoami" and l_0_10 ~= "whoami.exe" then
  return mp.CLEAN
end
return mp.INFECTED
