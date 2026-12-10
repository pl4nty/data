-- Threat: !InfrastructureShared
-- Name: 5c780d5fa5dc
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
