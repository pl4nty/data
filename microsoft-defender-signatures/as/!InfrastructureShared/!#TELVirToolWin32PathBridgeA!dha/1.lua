-- Threat: !InfrastructureShared
-- Name: !#TEL:VirTool:Win32/PathBridge.A!dha
-- Type: 12
-- Includes: Path
-- MpAttributes: RPF:TopLevelFile & !MpIsAMSIScan

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 == nil then
  return mp.CLEAN
end
if l_0_0 ~= "vpn_bridge.config" and l_0_0 ~= "vpn_bridge.config.log" then
  return mp.CLEAN
end
local l_0_1 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_1 == nil then
  return mp.CLEAN
end
l_0_1 = normalize_path(l_0_1)
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
if l_0_1:sub(-1) ~= "\\" then
  l_0_1 = l_0_1 .. "\\"
end
local l_0_3 = l_0_1:find("c:\\programdata\\", 1, true) ~= nil or l_0_1:find("\\public\\libraries\\", 1, true) ~= nil or l_0_1:find("\\windows\\help\\", 1, true) ~= nil or l_0_1:find("\\windows\\inf\\", 1, true) ~= nil or l_0_1:find("\\public\\music\\", 1, true) ~= nil
if not l_0_3 then
  return mp.CLEAN
end
return mp.INFECTED
