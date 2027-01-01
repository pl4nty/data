-- Threat: !InfrastructureShared
-- Name: 191785dda21b0
-- Type: 21

if mp.getfilesize() > 20480 then
  return mp.CLEAN
end
if peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
