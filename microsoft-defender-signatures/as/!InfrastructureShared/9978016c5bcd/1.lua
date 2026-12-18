-- Threat: !InfrastructureShared
-- Name: 9978016c5bcd
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
