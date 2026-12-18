-- Threat: !InfrastructureShared
-- Name: e5402e470c84
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
