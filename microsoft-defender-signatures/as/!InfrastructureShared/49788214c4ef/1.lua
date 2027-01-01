-- Threat: !InfrastructureShared
-- Name: 49788214c4ef
-- Type: 21

if peattributes.no_security == true and mp.getfilesize() < 10000 then
  return mp.INFECTED
end
return mp.CLEAN
