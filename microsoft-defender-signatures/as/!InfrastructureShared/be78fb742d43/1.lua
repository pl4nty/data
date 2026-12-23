-- Threat: !InfrastructureShared
-- Name: be78fb742d43
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
