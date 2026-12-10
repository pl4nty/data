-- Threat: !InfrastructureShared
-- Name: 65b3b76feced
-- Type: 21
-- Includes: TechniqueTracker

if not this_sigattrlog[2].matched then
  return mp.CLEAN
end
if this_sigattrlog[2].utf8p2 == nil then
  return mp.CLEAN
end
local l_0_0 = string.lower(this_sigattrlog[2].utf8p2)
local l_0_1 = string.match(l_0_0, "/c%s+\"?copy%s+(.+)")
if not l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "^/y%s+/b%s+(.+)") or string.match(l_0_1, "^/b%s+/y%s+(.+)") or string.match(l_0_1, "^/b%s+(.+)")
if not l_0_2 then
  return mp.CLEAN
end
local l_0_3, l_0_4 = string.match(l_0_2, "%.([%w]+)\"?%s+\"([^\"]+%.exe)\"")
if not l_0_4 then
  l_0_3, l_0_4 = string.match(l_0_2 .. " ", "%.([%w]+)\"?%s+([^%s\"]+%.exe)%s")
end
if not l_0_4 then
  return mp.CLEAN
end
if l_0_3 ~= "b64" and l_0_3 ~= "bin" and l_0_3 ~= "dat" then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_1, "&%s*start%s+\"\"%s+(.+)")
if not l_0_5 then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_5, "^\"([^\"]+%.exe)\"") or string.match(l_0_5 .. " ", "^([^%s\"]+%.exe)%s")
if l_0_6 ~= l_0_4 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1059.003", "IISBinaryCopyStart")
return mp.INFECTED
