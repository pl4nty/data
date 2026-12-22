-- Threat: !InfrastructureShared
-- Name: 3d294926295e
-- Type: 21

local l_0_0 = mp.getfilesize()
if l_0_0 < 100000 then
  return mp.INFECTED
end
return mp.CLEAN
