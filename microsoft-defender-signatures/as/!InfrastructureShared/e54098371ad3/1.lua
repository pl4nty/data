-- Threat: !InfrastructureShared
-- Name: e54098371ad3
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
