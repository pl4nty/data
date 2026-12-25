-- Threat: !InfrastructureShared
-- Name: 7378d98b4116
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
