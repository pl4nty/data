-- Threat: !InfrastructureShared
-- Name: 3778ede08c1c
-- Type: 21

if peattributes == nil or peattributes.isexe ~= true then
  return mp.CLEAN
end
return mp.INFECTED
