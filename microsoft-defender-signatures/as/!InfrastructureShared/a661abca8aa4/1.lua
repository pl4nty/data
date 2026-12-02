-- Threat: !InfrastructureShared
-- Name: a661abca8aa4
-- Type: 21

local l_0_0 = mp.getfilesize()
if l_0_0 == 25951360 and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
