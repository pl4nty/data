-- Threat: !InfrastructureShared
-- Name: 32b3a5581482
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
if string.find(l_0_0, "\\workbuddy\\", 1, true) or string.match(l_0_0, "\\sandbox%-cli%.exe$") then
  return mp.CLEAN
end
return mp.INFECTED
