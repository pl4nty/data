-- Threat: !InfrastructureShared
-- Name: 69b3d8e956f3
-- Type: 21

if this_sigattrlog[3].matched and this_sigattrlog[3].utf8p2 ~= nil then
  return mp.INFECTED
end
return mp.CLEAN
