-- Threat: !InfrastructureShared
-- Name: 5e7810eca0a1
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
