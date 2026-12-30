-- Threat: !InfrastructureShared
-- Name: 8278d7b85536
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
