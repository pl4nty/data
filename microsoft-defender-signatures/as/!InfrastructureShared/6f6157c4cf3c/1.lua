-- Threat: !InfrastructureShared
-- Name: 6f6157c4cf3c
-- Type: 21

if mp.getfilesize() > 20480 then
  return mp.CLEAN
end
if peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
