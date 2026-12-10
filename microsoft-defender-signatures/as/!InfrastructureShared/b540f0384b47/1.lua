-- Threat: !InfrastructureShared
-- Name: b540f0384b47
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
