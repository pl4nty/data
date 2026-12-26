-- Threat: !InfrastructureShared
-- Name: 8b78eb06b99b
-- Type: 21

if peattributes == nil or peattributes.isexe ~= true then
  return mp.CLEAN
end
return mp.INFECTED
