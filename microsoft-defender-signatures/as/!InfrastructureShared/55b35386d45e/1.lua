-- Threat: !InfrastructureShared
-- Name: 55b35386d45e
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p1 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p1)
local l_0_2 = string.match(l_0_1, "\\([^\\]+)$")
if l_0_2 == nil or string.sub(l_0_2, 1, 8) ~= "app_web_" then
  return mp.CLEAN
end
if string.sub(l_0_2, -4) ~= ".dll" then
  return mp.CLEAN
end
local l_0_3, l_0_4 = string.match(l_0_2, "^app_web_(.-)%.(as[phm]?x?)%.%x+%.[%w_]+%.dll$")
if l_0_3 == nil then
  l_0_3, l_0_4 = string.match(l_0_2, "^app_web_(.-)%.(asp)%.%x+%.[%w_]+%.dll$")
end
if l_0_3 == nil or #l_0_3 < 4 or 64 < #l_0_3 then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_3, "^i%d%d%d+") or string.match(l_0_3, "^%a+_i%d%d%d+") or string.match(l_0_3, "^%a+_%a+_i%d%d%d+") or string.match(l_0_3, "^artx") or string.match(l_0_3, "^artex[%x_%-]") or string.match(l_0_3, "^arx%d") or string.match(l_0_3, "^cmd%d%d%d%d+$")
if not l_0_5 then
  return mp.CLEAN
end
if string.match(l_0_3, "^i%d%d%d$") then
  return mp.CLEAN
end
if string.match(l_0_3, "^i%d+%a%a%a%a%a%a") then
  return mp.CLEAN
end
if string.find(l_0_3, "_popup", 1, true) or string.find(l_0_3, "_edit_", 1, true) then
  return mp.CLEAN
end
if string.match(l_0_3, "^artex%-%w*%-%a%a%a%a") then
  return mp.CLEAN
end
if string.match(l_0_3, "^i%d+%-%d") or string.find(l_0_3, "~", 1, true) then
  return mp.CLEAN
end
bm.add_related_string("ArtexForkCompiledPage", l_0_3 .. "." .. l_0_4, bm.RelatedStringBMReport)
bm.add_related_file(l_0_0.utf8p1)
TrackPidAndTechniqueBM("BM", "T1505.003", "ArtexForkAspNetCompile")
return mp.INFECTED
