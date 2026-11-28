-- Threat: !InfrastructureShared
-- Name: 3578a0e520c5
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
