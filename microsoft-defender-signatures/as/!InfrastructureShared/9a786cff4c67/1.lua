-- Threat: !InfrastructureShared
-- Name: 9a786cff4c67
-- Type: 21

if peattributes.isexe or peattributes.isdll then
  return mp.INFECTED
end
return mp.CLEAN
