-- Threat: !InfrastructureShared
-- Name: 183b3532dc262
-- Type: 21

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[8] or false,
  this_sigattrlog[9] or false,
  this_sigattrlog[10] or false,
  this_sigattrlog[11] or false,
  this_sigattrlog[12] or false,
  this_sigattrlog[13] or false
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
  asmx = true,
  asp = true,
  jsp = true,
  php = true
}
if not l_0_4 or not l_0_5[l_0_4] then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_3, "^artx") or string.match(l_0_3, "^artex") or string.match(l_0_3, "^arx%d+%.") or string.match(l_0_3, "^pm_i%d+") or string.match(l_0_3, "^mf_i%d%d%d+[._%a]") or string.match(l_0_3, "^i%d%d%d+[.%a]") or string.match(l_0_3, "^i%d%d%d+_") or string.match(l_0_3, "^cmd%d%d%d+%.") or string.match(l_0_3, "^zzartx%d+%.") or string.match(l_0_3, "^%a+_i%d%d%d+") or string.match(l_0_3, "^%a+_%a+_i%d%d%d+")
if not l_0_6 then
  return mp.CLEAN
end
if l_0_4 == "php" then
  local l_0_7 = l_0_3:match("^frses_([0-9a-v]+)%.php$") or l_0_3:match("^([0-9a-v]+)_cpoecontext%.php$")
  if l_0_7 and #l_0_7 == 26 then
    return mp.CLEAN
  end
  if string.find(l_0_0, "\\cache\\ses\\", 1, true) then
    return mp.CLEAN
  end
  if string.match(l_0_0, "\\logs\\%d%d%d%d\\%d%d\\i%d+%.php$") then
    return mp.CLEAN
  end
  local l_0_8 = string.match(l_0_3, "([0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v][0-9a-v]*)")
  if l_0_8 and #l_0_8 <= 28 and string.find(l_0_8, "[g-v]") then
    return mp.CLEAN
  end
end
if sysio.IsFileExists(l_0_0) then
  bm.add_related_file(l_0_0)
end
return mp.INFECTED
