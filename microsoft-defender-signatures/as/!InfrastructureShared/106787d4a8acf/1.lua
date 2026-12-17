-- Threat: !InfrastructureShared
-- Name: 106787d4a8acf
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
