-- Threat: !InfrastructureShared
-- Name: 6c78da3a3e95
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
