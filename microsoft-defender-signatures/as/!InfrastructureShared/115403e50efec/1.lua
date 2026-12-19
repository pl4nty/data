-- Threat: !InfrastructureShared
-- Name: 115403e50efec
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
