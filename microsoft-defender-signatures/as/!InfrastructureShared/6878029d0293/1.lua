-- Threat: !InfrastructureShared
-- Name: 6878029d0293
-- Type: 21

if peattributes.no_security and mp.getfilesize() > 2000000 and mp.getfilesize() < 2500000 then
  return mp.INFECTED
end
return mp.CLEAN
