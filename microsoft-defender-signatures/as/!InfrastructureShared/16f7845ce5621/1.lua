-- Threat: !InfrastructureShared
-- Name: 16f7845ce5621
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true and mp.getfilesize() > 1048576 then
  return mp.INFECTED
end
return mp.CLEAN
