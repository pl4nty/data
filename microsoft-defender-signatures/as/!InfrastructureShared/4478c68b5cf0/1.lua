-- Threat: !InfrastructureShared
-- Name: 4478c68b5cf0
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
