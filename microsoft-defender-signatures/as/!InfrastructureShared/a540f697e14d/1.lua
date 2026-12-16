-- Threat: !InfrastructureShared
-- Name: a540f697e14d
-- Type: 21

if peattributes.ismsil == true and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
