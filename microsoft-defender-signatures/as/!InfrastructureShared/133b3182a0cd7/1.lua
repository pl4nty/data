-- Threat: !InfrastructureShared
-- Name: 133b3182a0cd7
-- Type: 21

local l_0_0 = this_sigattrlog[3]
if l_0_0 ~= nil and l_0_0.matched and type(l_0_0.utf8p1) == "string" then
  local l_0_1 = string.lower(l_0_0.utf8p1)
  local l_0_2 = string.match(l_0_1, "\\windows\\systemtemp\\nemesis_url\\main_(%d+)%.txt$")
  if l_0_2 ~= nil and #l_0_2 <= 10 then
    return mp.INFECTED
  end
end
local l_0_3 = this_sigattrlog[4]
if not (l_0_3 ~= nil and l_0_3.matched) or type(l_0_3.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_3.utf8p1)
local l_0_5 = string.match(l_0_4, "\\programdata\\devicehealth_(%x+)\\project%.xml$")
if l_0_5 == nil or #l_0_5 ~= 10 then
  return mp.CLEAN
end
return mp.INFECTED
