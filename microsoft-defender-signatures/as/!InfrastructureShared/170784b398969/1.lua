-- Threat: !InfrastructureShared
-- Name: 170784b398969
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
