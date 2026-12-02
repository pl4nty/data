-- Threat: !InfrastructureShared
-- Name: 476125e8e467
-- Type: 21

if peattributes.isexe == true and peattributes.isdll == false then
  return mp.INFECTED
end
return mp.CLEAN
