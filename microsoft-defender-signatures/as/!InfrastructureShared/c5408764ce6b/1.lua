-- Threat: !InfrastructureShared
-- Name: c5408764ce6b
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
