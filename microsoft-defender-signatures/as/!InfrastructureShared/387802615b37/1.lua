-- Threat: !InfrastructureShared
-- Name: 387802615b37
-- Type: 21

if peattributes.no_security == true and peattributes.ismsil == true and mp.getfilesize() == 4096 then
  return mp.INFECTED
end
return mp.CLEAN
