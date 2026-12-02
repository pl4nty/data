-- Threat: !InfrastructureShared
-- Name: 3d78bc60c338
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
