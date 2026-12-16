-- Threat: !InfrastructureShared
-- Name: b978e6c7925e
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
