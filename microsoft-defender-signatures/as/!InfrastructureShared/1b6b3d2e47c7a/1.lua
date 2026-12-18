-- Threat: !InfrastructureShared
-- Name: 1b6b3d2e47c7a
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = this_sigattrlog[8]
if isnull(l_0_0) or isnull(l_0_0.utf8p1) then
  return mp.CLEAN
end
local l_0_1 = mp.ContextualExpandEnvironmentVariables(l_0_0.utf8p1)
if isnull(l_0_1) then
  return mp.CLEAN
end
l_0_1 = MpCommon.PathToWin32Path(l_0_1)
if isnull(l_0_1) then
  return mp.CLEAN
end
local l_0_2 = bm.get_imagepath()
if isnull(l_0_2) then
  return mp.CLEAN
end
l_0_2 = mp.ContextualExpandEnvironmentVariables(l_0_2)
if isnull(l_0_2) then
  return mp.CLEAN
end
l_0_2 = MpCommon.PathToWin32Path(l_0_2)
if isnull(l_0_2) then
  return mp.CLEAN
end
local l_0_3, l_0_4 = string.lower(l_0_1):match("^(.+)\\([^\\]+)$")
local l_0_5, l_0_6 = string.lower(l_0_2):match("^(.+)\\([^\\]+)$")
if not l_0_3 or not l_0_5 then
  return mp.CLEAN
end
if l_0_4 ~= "webview_support.dll" then
  return mp.CLEAN
end
if l_0_6 == "webview_support_browser.exe" then
  return mp.CLEAN
end
if l_0_3 ~= l_0_5 then
  return mp.CLEAN
end
if mp.IsKnownFriendlyFile(l_0_1, true, false) then
  return mp.CLEAN
end
bm.add_related_file(l_0_1)
bm.add_related_string("SuspiciousDLL", l_0_1, bm.RelatedStringBMReport)
bm.add_related_string("HostProcess", l_0_2, bm.RelatedStringBMReport)
return mp.INFECTED
