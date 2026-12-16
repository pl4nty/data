-- Threat: !InfrastructureShared
-- Name: 5378e40899c9
-- Type: 21

if peattributes == nil or peattributes.isexe ~= true then
  return mp.CLEAN
end
return mp.INFECTED
