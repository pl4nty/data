-- Threat: !InfrastructureShared
-- Name: 2378a72eaafd
-- Type: 21

if mp.get_mpattribute("Lua:VirTool:Win32/VMProtect.A") then
  return mp.INFECTED
end
return mp.CLEAN
