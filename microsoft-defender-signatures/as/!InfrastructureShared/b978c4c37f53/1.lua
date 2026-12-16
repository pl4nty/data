-- Threat: !InfrastructureShared
-- Name: b978c4c37f53
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
