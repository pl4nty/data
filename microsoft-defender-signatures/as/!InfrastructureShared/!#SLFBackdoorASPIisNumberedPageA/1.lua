-- Threat: !InfrastructureShared
-- Name: !#SLF:Backdoor:ASP/IisNumberedPage.A
-- Type: 13
-- Includes: TechniqueTracker
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint & Lua:NewFileContextDataPresent & Lua:ASPXExt & SCPT:Artx_filename & SCPT:Artx_request & SCPT:Artx_response_redirectstandardoutput

if mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) ~= mp.SCANREASON_ONMODIFIEDHANDLECLOSE then
  return mp.CLEAN
end
if mp.get_contextdata(mp.CONTEXT_DATA_NEWLYCREATEDHINT) ~= true then
  return mp.CLEAN
end
local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" or 17 < #l_0_0 then
  return mp.CLEAN
end
local l_0_1 = string.match(l_0_0, "^[a-z]([0-9]+)%.aspx$") or string.match(l_0_0, "^mini_i([0-9]+)%.aspx$") or string.match(l_0_0, "^artx([0-9]+)%.aspx$")
if l_0_1 == nil or #l_0_1 < 3 or 6 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_2) ~= "string" or l_0_2 == "" then
  return mp.CLEAN
end
if string.find(l_0_2, "\\temporary asp.net files\\", 1, true) then
  return mp.CLEAN
end
local l_0_3 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
if type(l_0_3) ~= "string" or not string.match(l_0_3, "^pid:[1-9]%d*,ProcessStart:[1-9]%d*$") then
  return mp.CLEAN
end
local l_0_4 = MpCommon.GetImagePathFromPid(l_0_3)
if type(l_0_4) ~= "string" or l_0_4 == "" then
  return mp.CLEAN
end
local l_0_5 = string.match(string.lower(l_0_4), "([^\\\\]+)$")
local l_0_7 = l_0_5 == "w3wp.exe" or l_0_5 == "iisexpress.exe"
if not l_0_7 and not IsProcNameInParentProcessTree(l_0_3, {
  "\\w3wp.exe",
  "\\iisexpress.exe"
}, 3) then
  return mp.CLEAN
end
return mp.INFECTED
