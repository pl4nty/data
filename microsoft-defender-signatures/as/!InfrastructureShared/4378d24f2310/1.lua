-- Threat: !InfrastructureShared
-- Name: 4378d24f2310
-- Type: 21

if peattributes.x86_image == true and (peattributes.isdll == true or peattributes.isexe == true) then
  return mp.INFECTED
end
return mp.CLEAN
