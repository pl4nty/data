-- Threat: !InfrastructureShared
-- Name: 4d781ef96a08
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 20000 and mp.getfilesize() < 30000 then
  return mp.INFECTED
end
return mp.CLEAN
