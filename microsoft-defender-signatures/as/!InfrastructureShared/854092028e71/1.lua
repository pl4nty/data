-- Threat: !InfrastructureShared
-- Name: 854092028e71
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
