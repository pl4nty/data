-- Threat: !InfrastructureShared
-- Name: 11540bd4d08ce
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
