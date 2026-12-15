-- Threat: !InfrastructureShared
-- Name: 71782dd3dae5
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
