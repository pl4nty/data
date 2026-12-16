-- Threat: !InfrastructureShared
-- Name: 5e78ff94f2a0
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
