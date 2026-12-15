-- Threat: !InfrastructureShared
-- Name: 9540e3f5837a
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
