-- Threat: !InfrastructureShared
-- Name: 17c7891891b65
-- Type: 21

if mp.getfilesize() > 20480 then
  return mp.CLEAN
end
if peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
