-- Threat: !InfrastructureShared
-- Name: 4a78a78f8ed0
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
