-- Threat: !InfrastructureShared
-- Name: 8f78ec87acfa
-- Type: 21

if peattributes == nil or peattributes.ismsil ~= true then
  return mp.CLEAN
end
return mp.INFECTED
