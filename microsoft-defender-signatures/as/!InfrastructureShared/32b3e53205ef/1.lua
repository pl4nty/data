-- Threat: !InfrastructureShared
-- Name: 32b3e53205ef
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
if not string.find(l_0_1, " stop ", 1, true) and not string.find(l_0_1, " disable ", 1, true) and not string.find(l_0_1, " mask ", 1, true) and not string.find(l_0_1, " kill ", 1, true) then
  return mp.CLEAN
end
local l_0_2 = {
  "mdatp",
  "wdavdaemon",
  "datadog-agent",
  "filebeat",
  "auditd",
  "falcon-sensor",
  "sentinelone",
  "osqueryd",
  "wazuh-agent",
  "elastic-agent",
  "splunkd",
  "ossec"
}
local l_0_3
for l_0_4, l_0_5 in ipairs(l_0_2) do
  if string.find(l_0_1, l_0_5, 1, true) then
    l_0_3 = l_0_5
    break
  end
end
if l_0_3 == nil then
  return mp.CLEAN
end
local l_0_6 = bm.get_current_process_startup_info()
if l_0_6 == nil or l_0_6.ppid == nil then
  return mp.CLEAN
end
local l_0_7 = mp.GetParentProcInfo(l_0_6.ppid)
local l_0_8 = l_0_7 and l_0_7.image_path and string.lower(l_0_7.image_path) or ""
local l_0_9 = string.find(l_0_8, "/java", 1, true) or string.find(l_0_8, "php-fpm", 1, true) or string.find(l_0_8, "/postgres", 1, true) or string.find(l_0_8, "/httpd", 1, true) or string.find(l_0_8, "/nginx", 1, true) or string.find(l_0_8, "/node", 1, true)
if not l_0_9 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1562.001", "ServiceStopsMonitoring")
add_parents()
return mp.INFECTED
