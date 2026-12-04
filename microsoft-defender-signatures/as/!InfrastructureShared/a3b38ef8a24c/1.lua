-- Threat: !InfrastructureShared
-- Name: a3b38ef8a24c
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
if this_sigattrlog[1] and this_sigattrlog[1].matched then
  l_0_0 = " " .. (this_sigattrlog[1].utf8p2 or "") .. " "
  if not string.find(l_0_0, "%s%-d%s") then
    return mp.CLEAN
  end
elseif this_sigattrlog[2] and this_sigattrlog[2].matched then
  l_0_0 = " " .. (this_sigattrlog[2].utf8p2 or "") .. " "
  if not string.find(l_0_0, "%s%-w%s") or not string.find(string.lower(l_0_0), "safe storage", 1, true) then
    return mp.CLEAN
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1555.001", "KeychainDumpByAgent")
add_parents()
return mp.INFECTED
