-- Threat: !InfrastructureShared
-- Name: 224618f37851c
-- Type: 21

if peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
