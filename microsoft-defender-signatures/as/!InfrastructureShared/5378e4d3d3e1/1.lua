-- Threat: !InfrastructureShared
-- Name: 5378e4d3d3e1
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
