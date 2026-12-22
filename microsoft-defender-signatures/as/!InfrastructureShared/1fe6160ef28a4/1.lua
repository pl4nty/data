-- Threat: !InfrastructureShared
-- Name: 1fe6160ef28a4
-- Type: 21

if peattributes.ismsil == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
