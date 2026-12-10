-- Threat: !InfrastructureShared
-- Name: 347822c87bc6
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
