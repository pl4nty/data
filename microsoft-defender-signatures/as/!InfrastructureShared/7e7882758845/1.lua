-- Threat: !InfrastructureShared
-- Name: 7e7882758845
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
