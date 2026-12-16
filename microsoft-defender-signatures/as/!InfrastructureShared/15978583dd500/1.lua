-- Threat: !InfrastructureShared
-- Name: 15978583dd500
-- Type: 21

if peattributes.isexe and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
