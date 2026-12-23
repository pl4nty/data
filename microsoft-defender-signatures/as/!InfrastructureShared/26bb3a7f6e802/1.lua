-- Threat: !InfrastructureShared
-- Name: 26bb3a7f6e802
-- Type: 21
-- Includes: LuaFuncHelper, AppomalyHelpers, WebContainment

local l_0_0 = bm.get_current_process_startup_info()
if not (l_0_0 and l_0_0.ppid) or not GetAppomalyProcessAttribute(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1 = false
for l_0_2 = mp.SIGATTR_LOG_SZ, 1, -1 do
  local l_0_3 = sigattr_tail[l_0_2]
  if l_0_3.matched and l_0_3.attribute == 16384 and l_0_3.utf8p1 then
    local l_0_4 = not l_0_1
    l_0_1 = true
    local l_0_5 = "\\.(php|ps1|bat|aar|armx|asax|asbx|ascx|ashx|asmx|asp|aspq|aspx|axd|cfm|cgi|cshtm|cshtml|jsp|jar|js|jspx|phar|phtml|shtml|swf|vbhtm|vbhtml|php2|php3|php4|php5)$"
    local l_0_6 = string.lower(l_0_3.utf8p1:match("([^\\]+)$"))
    local l_0_7 = MpCommon.StringRegExpSearch(l_0_5, l_0_6)
    if l_0_7 then
      local l_0_8 = NormalizeDirectory(l_0_3.utf8p1) .. NormalizeFileName(l_0_6)
      AppendToRollingQueue("PFApp_Parent_FileDropped", l_0_0.ppid, l_0_8, 1800, 100, 0)
      if l_0_4 then
        local l_0_9, l_0_10 = Infrastructure_RecordWebDropEvidence(l_0_3.utf8p1, l_0_8, l_0_3.timestamp)
        if l_0_10 then
          bm.add_related_string("WebCorrelationError", l_0_10, bm.RelatedStringBMReport)
        end
      end
    end
  end
end
return mp.INFECTED
