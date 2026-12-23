-- Threat: !InfrastructureShared
-- Name: 6e78e4248b5e
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 10000 and mp.getfilesize() < 35000 then
  return mp.INFECTED
end
return mp.CLEAN
