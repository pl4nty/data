-- Threat: !InfrastructureShared
-- Name: 128b31c50cbed
-- Type: 21
-- Includes: LuaFuncHelper, ResearchData

local l_0_0 = this_sigattrlog[5]
if l_0_0 == nil or not l_0_0.matched then
  l_0_0 = this_sigattrlog[6]
end
if l_0_0 == nil or not l_0_0.matched then
  l_0_0 = this_sigattrlog[7]
end
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p1 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p1)
local l_0_2 = string.match(l_0_1, "([^\\]+)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3, l_0_4 = string.match(l_0_2, "^(.*)%.([a-z]+)$")
if l_0_3 == nil or l_0_4 ~= "php" and l_0_4 ~= "aspx" and l_0_4 ~= "ashx" then
  return mp.CLEAN
end
if not string.find(l_0_3, "^i%d%d%d+") and not string.find(l_0_3, "[_-]i%d%d%d+") then
  return mp.CLEAN
end
if string.find(l_0_3, "artx", 1, true) or string.find(l_0_3, "artex", 1, true) then
  set_research_data("IisWorkerNumberedWebPageReason", "ArtexFilename", true)
  return mp.INFECTED
end
local l_0_5 = l_0_0.ppid
if l_0_5 == nil then
  return mp.CLEAN
end
local l_0_6 = "IisWorkerNumberedWebPage"
local l_0_7 = GetRollingQueueKeyValues(l_0_6, l_0_5)
if l_0_7 ~= nil then
  for l_0_8, l_0_9 in ipairs(l_0_7) do
    if l_0_9 ~= nil and l_0_9.value == l_0_1 then
      return mp.CLEAN
    end
  end
end
if not AppendToRollingQueue(l_0_6, l_0_5, l_0_1, 60, 128, 0) then
  return mp.CLEAN
end
l_0_7 = GetRollingQueueKeyValues(l_0_6, l_0_5)
if l_0_7 == nil or #l_0_7 < 3 then
  return mp.CLEAN
end
set_research_data("IisWorkerNumberedWebPageReason", "ThreeDistinctPaths", true)
return mp.INFECTED
