-- Threat: !InfrastructureShared
-- Name: e7b3d8dc6c00
-- Type: 21

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[3] or false,
  this_sigattrlog[4] or false,
  this_sigattrlog[5] or false,
  this_sigattrlog[6] or false,
  this_sigattrlog[7] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 then
    l_0_0 = string.lower(l_0_2.utf8p1)
    break
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_0, "([^\\]+)$")
if l_0_3 == nil then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_3, "%.([a-z]+)$")
local l_0_5 = {
  aspx = true,
  ashx = true,
  asp = true,
  jsp = true,
  php = true
}
if not l_0_4 or not l_0_5[l_0_4] then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_3, "^artx") or string.match(l_0_3, "^artex") or string.match(l_0_3, "^arx%d+%.") or string.match(l_0_3, "^pm_i%d+") or string.match(l_0_3, "^mf_i%d%d%d+[._%a]") or string.match(l_0_3, "^i%d%d%d+[.%a]") or string.match(l_0_3, "^i%d%d%d+_") or string.match(l_0_3, "^cmd%d%d%d+%.") or string.match(l_0_3, "^zzartx%d+%.")
if not l_0_6 then
  return mp.CLEAN
end
if sysio.IsFileExists(l_0_0) then
  bm.add_related_file(l_0_0)
end
return mp.INFECTED
