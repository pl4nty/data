-- Threat: !InfrastructureShared
-- Name: 447812f1e5a8
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 5400000 and mp.getfilesize() < 5800000 then
  return mp.INFECTED
end
return mp.CLEAN
