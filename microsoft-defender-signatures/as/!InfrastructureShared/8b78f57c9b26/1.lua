-- Threat: !InfrastructureShared
-- Name: 8b78f57c9b26
-- Type: 21

if mp.getfilesize() > 20480 then
  return mp.CLEAN
end
if peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
