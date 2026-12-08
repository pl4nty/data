-- Threat: !InfrastructureShared
-- Name: 3478e1b67dbe
-- Type: 21

if peattributes.ismsil == true and mp.getfilesize() < 2000000 then
  return mp.INFECTED
end
return mp.CLEAN
