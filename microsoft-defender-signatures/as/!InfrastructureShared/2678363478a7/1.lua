-- Threat: !InfrastructureShared
-- Name: 2678363478a7
-- Type: 21

if peattributes.isexe == true and mp.getfilesize() < 30000 then
  return mp.INFECTED
end
return mp.CLEAN
