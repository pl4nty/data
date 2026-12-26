-- Threat: !InfrastructureShared
-- Name: !#SLF:Backdoor:ASP/AofWebDrop.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpOnCloseNewlyCreatedHintRtpScan & SCPT:Artx_filename & SCPT:Artx_request & SCPT:Artx_response_redirectstandardoutput

local l_0_0, l_0_1 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_PATH), mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" or l_0_0 == "" or type(l_0_1) ~= "string" then
  return mp.CLEAN
end
if l_0_1 ~= "shell.aspx" and l_0_1 ~= "sh.aspx" and (not (#l_0_1 <= 40) or not l_0_1:match("^pwn[%w_%-]*%.aspx$")) and (#l_0_1 ~= 16 or not l_0_1:match("^g%x+%.aspx$")) and not l_0_1:match("^zz%d%d%d%d?%d?%d?%.aspx$") then
  return mp.CLEAN
end
l_0_0 = l_0_0:gsub("\\", "/") .. "/"
if l_0_0:find("/temporary asp.net files/", 1, true) then
  return mp.CLEAN
end
local l_0_2 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESSNAME)
if type(l_0_2) ~= "string" then
  return mp.CLEAN
end
l_0_2 = string.lower(l_0_2)
if l_0_2 == "w3wp.exe" or l_0_2 == "iisexpress.exe" or l_0_2 == "sqlservr.exe" then
  return mp.INFECTED
end
return mp.CLEAN
