-- Threat: !InfrastructureShared
-- Name: 75780c7945f6
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
