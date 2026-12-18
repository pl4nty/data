-- Threat: !InfrastructureShared
-- Name: 69b32876ca77
-- Type: 21

local l_0_0
if this_sigattrlog[2].matched then
  l_0_0 = this_sigattrlog[2].utf8p1
elseif this_sigattrlog[3].matched then
  l_0_0 = this_sigattrlog[3].utf8p1
elseif this_sigattrlog[4].matched then
  l_0_0 = this_sigattrlog[4].utf8p1
end
if l_0_0 ~= nil then
  bm.trigger_sig("ImplantWebAppPath", l_0_0)
end
return mp.INFECTED
