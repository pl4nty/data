-- Threat: !InfrastructureShared
-- Name: b278ba1ddf15
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
