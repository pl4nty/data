-- Threat: !InfrastructureShared
-- Name: 1c5406e1aff6d
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
