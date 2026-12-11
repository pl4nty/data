-- Threat: !InfrastructureShared
-- Name: 89d7c9560218
-- Type: 21

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 ~= nil and l_0_0.image_path ~= nil and string.find(string.lower(l_0_0.image_path), "w3wp.exe", -8, true) then
  local l_0_1 = l_0_0.ppid
  if l_0_1 == "" or l_0_1 == nil then
    return mp.CLEAN
  end
  local l_0_2 = mp.GetProcessCommandLine(l_0_1)
  if l_0_2 == "" or l_0_2 == nil then
    return mp.CLEAN
  end
  l_0_2 = string.lower(l_0_2)
  if string.find(l_0_2, "-ap \"msexchangepushnotificationsapppool", 1, true) then
    return mp.INFECTED
  end
end
return mp.CLEAN
