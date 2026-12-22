-- Threat: !InfrastructureShared
-- Name: a540d5f7c8fd
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
