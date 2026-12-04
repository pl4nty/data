-- Threat: !InfrastructureShared
-- Name: a5403fdae5e1
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
