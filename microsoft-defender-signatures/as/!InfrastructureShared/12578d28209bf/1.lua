-- Threat: !InfrastructureShared
-- Name: 12578d28209bf
-- Type: 21

if peattributes.x86_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
