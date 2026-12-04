-- Threat: !InfrastructureShared
-- Name: 3e78a31e9dbf
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
