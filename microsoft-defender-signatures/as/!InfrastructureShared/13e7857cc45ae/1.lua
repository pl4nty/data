-- Threat: !InfrastructureShared
-- Name: 13e7857cc45ae
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
