-- Threat: !InfrastructureShared
-- Name: !#LuaReportWebshellPath
-- Type: 28
-- Includes: LuaFuncHelper

if not mp.get_mpattribute("Lua:FileExtensionAttr!aspx") and not mp.get_mpattribute("Lua:FileExtensionAttr!ashx") and not mp.get_mpattribute("Lua:FileExtensionAttr!asmx") then
  return mp.CLEAN
end
if GetRollingQueue("ContainWebshellPath") then
  return mp.CLEAN
end
local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_0 then
  return mp.CLEAN
end
l_0_0 = MpCommon.PathToWin32Path(l_0_0)
if l_0_0:sub(1, 4) == "\\\\?\\" then
  l_0_0 = l_0_0:sub(5)
end
l_0_0 = string.lower(l_0_0)
local l_0_1 = MpCommon.ExpandEnvironmentVariables("%windir%\\system32\\inetsrv\\config\\applicationHost.config")
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = MpCommon.GetIisInstallPaths(l_0_1)
if l_0_2 == nil or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_3 = false
for l_0_4, l_0_5 in ipairs(l_0_2) do
  if l_0_5.Path ~= nil and l_0_5.Path ~= "" then
    l_0_5.Path = MpCommon.ExpandEnvironmentVariables(l_0_5.Path)
    if string.find(l_0_0, string.lower(l_0_5.Path), 1, true) then
      l_0_3 = true
      break
    end
  end
end
if l_0_3 then
  local l_0_6 = "Blocked_ContainWebshellPath"
  local l_0_7 = 3600
  AppendToRollingQueue(l_0_6, l_0_0, "1", l_0_7)
end
return mp.CLEAN
