-- Threat: !InfrastructureShared
-- Name: 10540c8db15a0
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
