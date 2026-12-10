-- Threat: !InfrastructureShared
-- Name: 105403b8e2bf2
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
