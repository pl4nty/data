-- Threat: !InfrastructureShared
-- Name: 6c7810dc0759
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
