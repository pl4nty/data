-- Threat: !InfrastructureShared
-- Name: 4b782641edc3
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
