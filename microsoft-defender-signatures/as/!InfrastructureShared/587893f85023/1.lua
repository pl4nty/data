-- Threat: !InfrastructureShared
-- Name: 587893f85023
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true and mp.getfilesize() < 500000 then
  return mp.INFECTED
end
return mp.CLEAN
