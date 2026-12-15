-- Threat: !InfrastructureShared
-- Name: 2e619c1e23b0
-- Type: 21

if peattributes.isexe == true and peattributes.isdll == false then
  return mp.INFECTED
end
return mp.CLEAN
