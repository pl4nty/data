-- Threat: !InfrastructureShared
-- Name: 10261642dab3d
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true or peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
