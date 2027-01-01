-- Threat: !InfrastructureShared
-- Name: 5a78714d68e1
-- Type: 21

if peattributes.isexe == true and mp.getfilesize() > 1000000 and mp.getfilesize() < 1600000 then
  return mp.INFECTED
end
return mp.CLEAN
