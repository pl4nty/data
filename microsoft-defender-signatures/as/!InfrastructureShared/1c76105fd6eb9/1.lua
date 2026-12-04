-- Threat: !InfrastructureShared
-- Name: 1c76105fd6eb9
-- Type: 21

local l_0_0 = mp.getfilesize()
if 110592 <= l_0_0 and l_0_0 <= 112640 and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
