-- Threat: !InfrastructureShared
-- Name: 5dd78088c119
-- Type: 21

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 ~= nil then
  local l_0_1 = string.lower(l_0_0.image_path)
  if string.find(l_0_1, "w3wp.exe", 1, true) or string.find(l_0_1, "php-cgi.exe", 1, true) or string.find(l_0_1, "iisexpress.exe", 1, true) then
    return mp.INFECTED
  end
end
return mp.CLEAN
