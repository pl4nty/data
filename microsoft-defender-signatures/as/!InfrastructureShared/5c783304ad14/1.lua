-- Threat: !InfrastructureShared
-- Name: 5c783304ad14
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
