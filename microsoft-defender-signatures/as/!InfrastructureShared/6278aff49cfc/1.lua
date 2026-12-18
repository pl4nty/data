-- Threat: !InfrastructureShared
-- Name: 6278aff49cfc
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 30000 and mp.getfilesize() < 61000 then
  return mp.INFECTED
end
return mp.CLEAN
