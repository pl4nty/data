-- Threat: !InfrastructureShared
-- Name: 28789a3dd2fa
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
