-- Threat: !InfrastructureShared
-- Name: ae787c19b65d
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
