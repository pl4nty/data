-- Threat: !InfrastructureShared
-- Name: 129b3f3b3e960
-- Type: 21
-- Includes: BMLuaLib, HvaLookupHelpers, WebContainment, TechniqueTracker

local l_0_0 = 0

local function l_0_1(l_1_0)
  if l_0_0 < 10 then
    l_0_0 = l_0_0 + 1
    local l_1_1, l_1_2 = pcall(Infrastructure_RecordWebContainmentSeed, {
      "ALF:Behavior/FollowWebshell.N!webshell"
    }, l_1_0)
    if not l_1_1 then
      bm.add_related_string("WebContainmentSeedError", tostring(l_1_2), bm.RelatedStringBMReport)
    end
  end
end

local l_0_2
if this_sigattrlog[1].matched then
  l_0_2 = this_sigattrlog[1].utf8p2
end
if l_0_2 ~= nil and string.find(l_0_2, "-ap \"", 1, true) then
  l_0_2 = string.lower(l_0_2):match("-ap \"([^\"]+)\"")
else
  local l_0_3 = bm.get_current_process_startup_info()
  if l_0_3 ~= nil and l_0_3.command_line ~= nil then
    l_0_2 = string.lower(l_0_3.command_line):match("-ap \"([^\"]+)\"")
  end
end
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_4
local l_0_5 = ExtractDeviceProperties()
if l_0_5.DeviceRoles and l_0_5.DeviceRoles.SharePointServer ~= nil or IsSharepointServer() then
  local l_0_6 = "C:\\Program Files\\Common Files\\microsoft shared\\Web Server Extensions\\15\\TEMPLATE\\LAYOUTS"
  local l_0_7 = "C:\\Program Files\\Common Files\\microsoft shared\\Web Server Extensions\\16\\TEMPLATE\\LAYOUTS"
  if sysio.IsFolderExists(l_0_6) then
    l_0_4 = l_0_6
  elseif sysio.IsFolderExists(l_0_7) then
    l_0_4 = l_0_7
  end
  if l_0_4 == nil then
    return mp.CLEAN
  end
  mp.TriggerScanResource("folder", l_0_4)
  local l_0_8 = sysio.FindFiles(l_0_4, "*.aspx", 0)
  for l_0_9, l_0_10 in pairs(l_0_8) do
    l_0_1(l_0_10)
    mp.ReportLowfi(l_0_10, 2037457591)
  end
  return mp.INFECTED
end
local l_0_11 = MpCommon.ExpandEnvironmentVariables("%windir%\\system32\\inetsrv\\config\\applicationHost.config")
if l_0_11 == nil or l_0_11 == "" then
  return mp.CLEAN
end
local l_0_12 = MpCommon.GetIisInstallPaths(l_0_11)
if l_0_12 == nil or l_0_12 == "" then
  return mp.CLEAN
end
local l_0_13 = false
local l_0_14 = false
local l_0_15 = "["
local l_0_16 = ""

function merge_tables(...)
  local l_2_0 = {}
  for l_2_1, l_2_2 in ipairs({
    ...
  }) do
    for l_2_3, l_2_4 in ipairs(l_2_2) do
      table.insert(l_2_0, l_2_4)
    end
  end
  return l_2_0
end

for l_0_17, l_0_18 in ipairs(l_0_12) do
  if l_0_18.PoolName ~= nil and l_0_18.PoolName ~= "" and l_0_18.Path ~= nil and l_0_18.Path ~= "" and string.lower(l_0_18.PoolName) == l_0_2 then
    l_0_15 = l_0_15 .. l_0_18.Path .. "|"
    mp.TriggerScanResource("folder", l_0_18.Path)
    local l_0_19 = sysio.FindFiles(l_0_18.Path, "*.aspx", -1)
    local l_0_20 = sysio.FindFiles(l_0_18.Path, "*.asp", -1)
    local l_0_21 = sysio.FindFiles(l_0_18.Path, "*.ashx", -1)
    local l_0_22 = sysio.FindFiles(l_0_18.Path, "*.jsp", -1)
    local l_0_23 = sysio.FindFiles(l_0_18.Path, "*.php", -1)
    local l_0_24 = l_0_18.Path .. "\\web.config"
    if sysio.IsFileExists(l_0_24) then
      l_0_16 = l_0_16 .. l_0_24 .. "|"
      l_0_14 = true
    end
    local l_0_25 = merge_tables(l_0_19, l_0_20, l_0_21, l_0_22, l_0_23)
    if l_0_25 then
      l_0_13 = true
      for l_0_26, l_0_27 in pairs(l_0_25) do
        if string.find(l_0_27, "\\owa\\auth\\errorFE.aspx", 1, true) == nil and string.find(l_0_27, "\\ecp\\auth\\TimeoutLogout.aspx", 1, true) == nil then
          l_0_1(l_0_27)
          if checkFileLastWriteTime(l_0_27, 900) == false then
            local l_0_28 = sysio.GetFileSize(l_0_27)
            l_0_28 = 512 < l_0_28 and 512 or l_0_28
            local l_0_29 = tostring(sysio.ReadFile(l_0_27, 0, l_0_28))
            local l_0_30, l_0_31 = MpCommon.StringRegExpSearch("(?i)(#include file=\"|CodeBehind=\"|Inherits=\"|<%@ Register|CodeFile=\"|MasterPageFile=\"|WORKFLOW AUTOMATICALLY GENERATED SERVER CODE|UEditorHandler|CKEditor)", l_0_29)
            if l_0_30 == false then
              bm.trigger_sig("ImplantWebAppPath", l_0_27)
              mp.ReportLowfi(l_0_27, 2037457591)
            end
          end
        end
      end
    end
  end
end
if l_0_14 then
  bm.trigger_sig("webconfig_paths", l_0_16)
end
if l_0_13 then
  l_0_15 = l_0_15 .. "]"
  bm.add_related_string("webshellpaths", l_0_15, bm.RelatedStringBMReport)
  return mp.INFECTED
end
return mp.CLEAN
