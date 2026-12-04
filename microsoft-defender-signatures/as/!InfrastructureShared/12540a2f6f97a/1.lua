-- Threat: !InfrastructureShared
-- Name: 12540a2f6f97a
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
