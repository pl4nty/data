-- Threat: !InfrastructureShared
-- Name: 5bb35fa84aae
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.ppid) ~= "string" or l_0_0.ppid == "" or type(l_0_0.command_line) ~= "string" or #l_0_0.command_line == 0 or #l_0_0.command_line > 8192 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.command_line)
local l_0_2, l_0_3 = MpCommon.StringRegExpSearch("^[ \\t]*(?:\"[^\"\\r\\n]+\"|[^\\s\"\\r\\n]+)[ \\t]+([^\\r\\n]+)$", l_0_1)
if not l_0_2 or type(l_0_3) ~= "string" or l_0_3 == "" then
  return mp.CLEAN
end
local l_0_4
if this_sigattrlog[1].matched then
  local l_0_5, l_0_6, l_0_7, l_0_8 = MpCommon.StringRegExpSearch("^-(pd|pdf)[ \\t]+(\"(?:connectionstrings|appsettings|system\\.web/identity)\"|(?:connectionstrings|appsettings|system\\.web/identity))([ \\t].*)?$", l_0_3)
  if not l_0_5 then
    return mp.CLEAN
  end
  if l_0_6 == "pdf" then
    if not MpCommon.StringRegExpSearch("^[ \\t]+(?:\"[^\"\\r\\n]+\"|[^\"\\s\\r\\n]+)[ \\t]*$", l_0_8 or "") then
      return mp.CLEAN
    end
  elseif not MpCommon.StringRegExpSearch("^[ \\t]*(?:(?:-app|-site|-location)[ \\t]+(?:\"[^\"\\r\\n]+\"|[^\"\\s\\r\\n]+)[ \\t]*|-pkm[ \\t]*)*$", l_0_8 or "") then
    return mp.CLEAN
  end
  l_0_4 = "Decrypt:" .. string.gsub(l_0_7, "\"", "")
elseif this_sigattrlog[2].matched then
  local l_0_9 = MpCommon.StringRegExpSearch("^list[ \\t]+apppool(?:[ \\t]+(?:\"[^\"\\r\\n]+\"|[^/\\s\"'&|<>-][^\\s\"'&|<>]*))?[ \\t]+(?:\"[/-]text:\\*\"|[/-]text:(?:\"\\*\"|\\*))[ \\t]*$", l_0_3)
  local l_0_11 = not l_0_9 and MpCommon.StringRegExpSearch("^list[ \\t]+apppool[ \\t]+(?:\"[/-]text:\\*\"|[/-]text:(?:\"\\*\"|\\*))[ \\t]+(?:\"[^\"\\r\\n]+\"|[^/\\s\"'&|<>-][^\\s\"'&|<>]*)[ \\t]*$", l_0_3)
  if not l_0_9 and not l_0_11 then
    return mp.CLEAN
  end
  l_0_4 = "AppPoolAllProperties"
else
  return mp.CLEAN
end
if not IsProcNameInParentProcessTree(l_0_0.ppid, "\\w3wp.exe", 3) then
  return mp.CLEAN
end
bm.add_related_string("IisConfigSecretAction", l_0_4, bm.RelatedStringBMReport)
return mp.INFECTED
