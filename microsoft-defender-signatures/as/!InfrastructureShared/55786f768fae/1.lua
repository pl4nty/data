-- Threat: !InfrastructureShared
-- Name: 55786f768fae
-- Type: 21

if peattributes and peattributes.is_process then
  return mp.CLEAN
end
local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_0 or l_0_0 == "" then
  return mp.CLEAN
end
l_0_0 = string.lower(l_0_0)
if l_0_0:find("\\appdata\\roaming\\microsoft\\clr_", 1, true) or l_0_0:find("\\appdata\\roaming\\microsoft\\windows\\powershell\\", 1, true) or l_0_0:find("\\appdata\\roaming\\microsoft\\windows\\diagnostics\\", 1, true) or l_0_0:find("\\appdata\\roaming\\microsoft\\windows\\libraries\\", 1, true) then
  return mp.INFECTED
end
return mp.CLEAN
