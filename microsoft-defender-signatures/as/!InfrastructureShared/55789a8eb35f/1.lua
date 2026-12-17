-- Threat: !InfrastructureShared
-- Name: 55789a8eb35f
-- Type: 21

if peattributes.ismsil == true and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
