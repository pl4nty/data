-- Threat: !InfrastructureShared
-- Name: 427808bf26c5
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
