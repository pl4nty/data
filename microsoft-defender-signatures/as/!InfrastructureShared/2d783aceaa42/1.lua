-- Threat: !InfrastructureShared
-- Name: 2d783aceaa42
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
