-- Threat: !InfrastructureShared
-- Name: 816176c1b752
-- Type: 21

if peattributes.isexe and mp.get_mpattribute("HSTR:GolangBinary") then
  return mp.INFECTED
end
return mp.CLEAN
