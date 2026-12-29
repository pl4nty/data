-- Threat: !InfrastructureShared
-- Name: 3d78edf306f4
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
