-- Threat: !InfrastructureShared
-- Name: 22783083a3dc
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
