-- Threat: !InfrastructureShared
-- Name: 3d786adaf2e4
-- Type: 21

if mp.get_mpattribute("Lua:VirTool:Win32/VMProtect.A") then
  return mp.INFECTED
end
return mp.CLEAN
