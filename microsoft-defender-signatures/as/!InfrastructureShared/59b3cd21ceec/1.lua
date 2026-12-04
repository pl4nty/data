-- Threat: !InfrastructureShared
-- Name: 59b3cd21ceec
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 then
    l_0_0 = l_0_2.utf8p1
    break
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_0, "^/dev/shm/artx%d+_") or string.match(l_0_0, "^/tmp/artx%d+_") or string.match(l_0_0, "^/dev/shm/p%d%d%d+_[%w_]+%.php$") or string.match(l_0_0, "^/tmp/i%d%d%d+/") or string.match(l_0_0, "^/dev/shm/i%d%d%d+/")
if not l_0_3 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1074.001", "ArtexShmTaskFile")
add_parents()
return mp.INFECTED
