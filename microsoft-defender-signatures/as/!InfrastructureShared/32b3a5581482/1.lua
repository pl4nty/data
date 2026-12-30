-- Threat: !InfrastructureShared
-- Name: 32b3a5581482
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
if string.find(l_0_0, "\\workbuddy\\", 1, true) or string.match(l_0_0, "\\sandbox%-cli%.exe$") or string.match(l_0_0, "\\rave%.exe$") or string.find(l_0_0, "\\rave-desktop\\", 1, true) then
  return mp.CLEAN
end
if string.match(l_0_0, "[\\/]net_updater32%.exe$") or string.match(l_0_0, "[\\/]net_updater64%.exe$") or string.match(l_0_0, "[\\/]crowdcrawlerworker%.exe$") then
  return mp.CLEAN
end
return mp.INFECTED
