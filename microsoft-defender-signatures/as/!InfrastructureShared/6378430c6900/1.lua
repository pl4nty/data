-- Threat: !InfrastructureShared
-- Name: 6378430c6900
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 10000 and mp.getfilesize() < 32000 then
  return mp.INFECTED
end
return mp.CLEAN
