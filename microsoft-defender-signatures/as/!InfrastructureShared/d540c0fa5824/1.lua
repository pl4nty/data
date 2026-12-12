-- Threat: !InfrastructureShared
-- Name: d540c0fa5824
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
