-- Threat: !InfrastructureShared
-- Name: 39787ad9353c
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
