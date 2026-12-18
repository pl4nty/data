-- Threat: !InfrastructureShared
-- Name: 9f7851e5e916
-- Type: 21

if peattributes == nil or peattributes.ismsil ~= true then
  return mp.CLEAN
end
return mp.INFECTED
