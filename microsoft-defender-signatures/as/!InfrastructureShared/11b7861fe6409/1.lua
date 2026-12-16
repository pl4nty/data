-- Threat: !InfrastructureShared
-- Name: 11b7861fe6409
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
