-- Threat: !InfrastructureShared
-- Name: c178f8474d19
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
