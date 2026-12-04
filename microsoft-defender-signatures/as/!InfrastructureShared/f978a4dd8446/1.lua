-- Threat: !InfrastructureShared
-- Name: f978a4dd8446
-- Type: 21

if peattributes.isdll == true and peattributes.hasexports == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
