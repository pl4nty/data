-- Threat: !InfrastructureShared
-- Name: 6b789109dc86
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 10000 and mp.getfilesize() < 30000 then
  return mp.INFECTED
end
return mp.CLEAN
