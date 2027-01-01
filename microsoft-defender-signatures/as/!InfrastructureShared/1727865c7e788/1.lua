-- Threat: !InfrastructureShared
-- Name: 1727865c7e788
-- Type: 21

if peattributes.isexe == true or peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
