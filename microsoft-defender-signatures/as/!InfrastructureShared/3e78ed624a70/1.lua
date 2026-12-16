-- Threat: !InfrastructureShared
-- Name: 3e78ed624a70
-- Type: 21

if peattributes == nil or peattributes.isexe ~= true then
  return mp.CLEAN
end
return mp.INFECTED
