-- Threat: !InfrastructureShared
-- Name: 4861289ef005
-- Type: 21

if peattributes.isexe == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
