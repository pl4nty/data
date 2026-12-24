-- Threat: !InfrastructureShared
-- Name: 3db375052528
-- Type: 21

if not this_sigattrlog[1].matched then
  return mp.CLEAN
end
local l_0_0 = this_sigattrlog[1].utf8p1
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
if not l_0_1:find("(objectclass=mskds-provrootkey)", 1, true) then
  return mp.CLEAN
end
if not l_0_1:find("%(cn=[%x%-]+%*%)") then
  return mp.CLEAN
end
return mp.INFECTED
