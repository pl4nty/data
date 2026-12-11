-- Threat: !InfrastructureShared
-- Name: ff7825f505b7
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
