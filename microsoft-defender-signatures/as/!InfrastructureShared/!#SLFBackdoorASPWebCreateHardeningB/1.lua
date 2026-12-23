-- Threat: !InfrastructureShared
-- Name: !#SLF:Backdoor:ASP/WebCreateHardening.B
-- Type: 13
-- Includes: LuaFuncHelper
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint & (Lua:ASPXExt | Lua:ASHXExt)

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 then
  l_0_0 = MpCommon.PathToWin32Path(l_0_0)
  if l_0_0:sub(1, 4) == "\\\\?\\" then
    l_0_0 = l_0_0:sub(5)
  end
  l_0_0 = string.lower(l_0_0)
  local l_0_1 = false
  local l_0_2 = GetRollingQueueKeys("Blocked_ContainWebshellPath")
  if l_0_2 ~= nil and type(l_0_2) == "table" then
    for l_0_3, l_0_4 in ipairs(l_0_2) do
      if l_0_4 == l_0_0 then
        l_0_1 = true
        break
      end
    end
  end
  if l_0_1 then
    return mp.INFECTED
  end
end
return mp.CLEAN
