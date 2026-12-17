-- Threat: !InfrastructureShared
-- Name: cc6120a5b95f
-- Type: 21

if peattributes.isexe == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
