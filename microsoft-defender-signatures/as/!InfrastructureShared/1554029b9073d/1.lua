-- Threat: !InfrastructureShared
-- Name: 1554029b9073d
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
