-- Threat: !InfrastructureShared
-- Name: 7878e5aa1893
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
