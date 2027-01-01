-- Threat: !InfrastructureShared
-- Name: 6e78c3abc709
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
