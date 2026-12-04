-- Threat: !InfrastructureShared
-- Name: 2a789e6378b0
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
