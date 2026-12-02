-- Threat: !InfrastructureShared
-- Name: 8f7868b96614
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
