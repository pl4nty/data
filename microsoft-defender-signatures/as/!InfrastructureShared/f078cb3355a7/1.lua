-- Threat: !InfrastructureShared
-- Name: f078cb3355a7
-- Type: 21

if mp.getfilesize() > 20480 then
  return mp.CLEAN
end
if peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
