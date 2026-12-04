-- Threat: !InfrastructureShared
-- Name: 5540e9029948
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
