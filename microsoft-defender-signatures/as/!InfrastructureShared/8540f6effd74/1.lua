-- Threat: !InfrastructureShared
-- Name: 8540f6effd74
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
