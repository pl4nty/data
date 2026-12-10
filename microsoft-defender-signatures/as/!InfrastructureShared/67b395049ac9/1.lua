-- Threat: !InfrastructureShared
-- Name: 67b395049ac9
-- Type: 21
-- Includes: TechniqueTracker

if not this_sigattrlog[2].matched then
  return mp.CLEAN
end
if this_sigattrlog[2].utf8p2 == nil then
  return mp.CLEAN
end
local l_0_0 = string.lower(this_sigattrlog[2].utf8p2)
local l_0_1 = string.match(l_0_0, "/c%s+,?del%s+/q%s+(.+)")
if not l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "^(.-)%s*&") or l_0_1
local l_0_3, l_0_4 = string.gsub(l_0_2 .. " ", "%.aspx[%s\"]", "")
if l_0_4 < 2 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1070.004", "IISBatchAspxDeleteCommand")
return mp.INFECTED
