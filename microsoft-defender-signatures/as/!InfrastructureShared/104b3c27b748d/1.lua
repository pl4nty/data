-- Threat: !InfrastructureShared
-- Name: 104b3c27b748d
-- Type: 21
-- Includes: TechniqueTracker

if not this_sigattrlog[1].matched then
  return mp.CLEAN
end
if not this_sigattrlog[2].matched then
  return mp.CLEAN
end
if not this_sigattrlog[3].matched then
  return mp.CLEAN
end
if not this_sigattrlog[4].matched then
  return mp.CLEAN
end
if not this_sigattrlog[5].matched then
  return mp.CLEAN
end
if this_sigattrlog[1].utf8p2 == nil then
  return mp.CLEAN
end
local l_0_0 = string.lower(this_sigattrlog[1].utf8p2)
local l_0_1 = string.match(l_0_0, "^\"([^\"]+)\"$") or l_0_0
local l_0_2 = string.match(l_0_1, "^(.*\\)[^\\]+$")
local l_0_3 = string.match(l_0_1, "([^\\]+)$")
if l_0_2 == nil or l_0_3 ~= "nlasvces.exe" then
  return mp.CLEAN
end
if not string.match(l_0_2, "\\system32\\com\\$") and not string.match(l_0_2, "\\system32\\com1\\$") then
  return mp.CLEAN
end
local l_0_4 = {
  this_sigattrlog[1],
  this_sigattrlog[2],
  this_sigattrlog[3],
  this_sigattrlog[4],
  this_sigattrlog[5]
}
local l_0_5, l_0_6
for l_0_7, l_0_8 in ipairs(l_0_4) do
  if type(l_0_8.timestamp) ~= "number" then
    return mp.CLEAN
  end
  if l_0_5 == nil or l_0_5 > l_0_8.timestamp then
    l_0_5 = l_0_8.timestamp
  end
  if l_0_6 == nil or l_0_6 < l_0_8.timestamp then
    l_0_6 = l_0_8.timestamp
  end
end
if l_0_5 == nil or l_0_6 == nil then
  return mp.CLEAN
end
if 1200000000 < l_0_6 - l_0_5 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1543.003", "NlaServiceMasquerade")
return mp.INFECTED
