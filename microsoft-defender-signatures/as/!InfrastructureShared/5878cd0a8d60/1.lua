-- Threat: !InfrastructureShared
-- Name: 5878cd0a8d60
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
