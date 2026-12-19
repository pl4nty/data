-- Threat: !InfrastructureShared
-- Name: 2a78105eea31
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
