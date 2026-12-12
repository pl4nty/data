-- Threat: !InfrastructureShared
-- Name: 8f786d4fee5c
-- Type: 21

if mp.getfilesize() > 20480 then
  return mp.CLEAN
end
if peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
