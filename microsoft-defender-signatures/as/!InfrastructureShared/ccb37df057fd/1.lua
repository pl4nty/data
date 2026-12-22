-- Threat: !InfrastructureShared
-- Name: ccb37df057fd
-- Type: 21

local l_0_0 = bm.get_imagepath()
if l_0_0 == nil then
  return mp.CLEAN
end
if string.find(l_0_0, "^/System/", 1, false) or string.find(l_0_0, "^/usr/", 1, false) and not string.find(l_0_0, "^/usr/local/", 1, false) then
  return mp.CLEAN
end
return mp.INFECTED
