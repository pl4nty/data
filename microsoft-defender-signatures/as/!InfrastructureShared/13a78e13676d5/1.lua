-- Threat: !InfrastructureShared
-- Name: 13a78e13676d5
-- Type: 21

if peattributes.isexe or peattributes.isdll then
  return mp.INFECTED
end
return mp.CLEAN
