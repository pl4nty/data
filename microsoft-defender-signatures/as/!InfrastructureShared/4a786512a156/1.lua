-- Threat: !InfrastructureShared
-- Name: 4a786512a156
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
