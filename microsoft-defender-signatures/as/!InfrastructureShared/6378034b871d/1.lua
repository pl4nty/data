-- Threat: !InfrastructureShared
-- Name: 6378034b871d
-- Type: 21

local l_0_0 = mp.getfilesize()
if peattributes.isdll == false and peattributes.amd64_image and mp.get_mpattribute("pea_no_security") and l_0_0 < 1048576 then
  return mp.INFECTED
end
return mp.CLEAN
