-- Threat: !InfrastructureShared
-- Name: e47860d73d84
-- Type: 21

if peattributes.no_security == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
