-- Threat: !InfrastructureShared
-- Name: 3961e6ed35c5
-- Type: 21

if peattributes.isexe and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
