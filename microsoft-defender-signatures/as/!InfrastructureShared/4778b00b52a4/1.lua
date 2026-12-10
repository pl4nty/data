-- Threat: !InfrastructureShared
-- Name: 4778b00b52a4
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
