-- Threat: !InfrastructureShared
-- Name: d6b370b93312
-- Type: 21

local l_0_0 = this_sigattrlog[5]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.ppid == nil then
  return mp.CLEAN
end
local l_0_1 = mp.GetParentProcInfo(l_0_0.ppid)
if l_0_1 == nil or type(l_0_1.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = string.match(string.lower(l_0_1.image_path), "([^\\]+)$")
if l_0_2 ~= "cmd.exe" and l_0_2 ~= "powershell.exe" and l_0_2 ~= "pwsh.exe" then
  return mp.CLEAN
end
return mp.INFECTED
