-- Threat: !InfrastructureShared
-- Name: 31789e2d0ccc
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
