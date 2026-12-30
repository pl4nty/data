-- Threat: !InfrastructureShared
-- Name: e540b121126b
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
