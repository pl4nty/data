-- Threat: !InfrastructureShared
-- Name: 217871e2935c
-- Type: 21

if peattributes.isexe == true and peattributes.isdll == false then
  return mp.INFECTED
end
return mp.CLEAN
