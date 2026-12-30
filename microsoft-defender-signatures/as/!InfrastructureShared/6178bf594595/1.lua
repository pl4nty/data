-- Threat: !InfrastructureShared
-- Name: 6178bf594595
-- Type: 21

if peattributes.isexe or peattributes.isdll then
  return mp.INFECTED
end
return mp.CLEAN
