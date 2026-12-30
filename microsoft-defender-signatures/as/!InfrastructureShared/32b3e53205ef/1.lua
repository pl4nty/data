-- Threat: !InfrastructureShared
-- Name: 32b3e53205ef
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or type(l_0_0.utf8p2) ~= "string" then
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
if type(l_0_6) ~= "table" then
  return mp.CLEAN
end
local l_0_7 = {
  "ansible",
  "puppet",
  "/chef",
  "/cinc",
  "salt-minion",
  "salt-call",
  "rundeck",
  "jenkins",
  "durable-",
  "agent.jar",
  "remoting.jar",
  "teamcity",
  "bamboo",
  "/apt",
  "dpkg",
  "/yum",
  "/dnf",
  "/rpm",
  "zypper",
  "/var/lib/waagent/",
  "ssm-document-worker",
  "besclient",
  "/opt/tanium/"
}

local function l_0_8(l_1_0)
  if type(l_1_0) ~= "string" then
    return false
  end
  l_1_0 = string.lower(l_1_0)
  for l_1_1, l_1_2 in ipairs(l_0_7) do
    if string.find(l_1_0, l_1_2, 1, true) then
      return true
    end
  end
  return false
end

if l_0_8(l_0_6.command_line) then
  return mp.CLEAN
end

local function l_0_9(l_2_0)
  if type(l_2_0) ~= "string" then
    return false
  end
  local l_2_1 = string.match(string.lower(l_2_0), "([^/]+)$") or ""
  return l_2_1 == "java" or l_2_1 == "postgres" or l_2_1 == "httpd" or l_2_1 == "nginx" or l_2_1 == "node" or string.match(l_2_1, "^php%-fpm[%d.]*$") ~= nil
end

local l_0_10
if type(l_0_6.ppid) == "string" and l_0_6.ppid ~= "" then
  local l_0_11, l_0_12 = pcall(mp.GetParentProcInfo, l_0_6.ppid)
  if l_0_11 and type(l_0_12) == "table" then
    l_0_10 = l_0_12
  end
end
local l_0_13 = l_0_10 and l_0_9(l_0_10.image_path)
if not l_0_13 then
  local l_0_14, l_0_15 = pcall(bm.get_imagepath)
  l_0_13 = l_0_14 and l_0_9(l_0_15)
end
if not l_0_13 then
  return mp.CLEAN
end
if l_0_10 then
  local l_0_16, l_0_17 = pcall(mp.GetProcessCommandLine, l_0_6.ppid)
  if l_0_16 and l_0_8(l_0_17) then
    return mp.CLEAN
  end
  if type(l_0_10.ppid) == "string" and l_0_10.ppid ~= "" and l_0_10.ppid ~= l_0_6.ppid then
    local l_0_18, l_0_19 = pcall(mp.GetProcessCommandLine, l_0_10.ppid)
    if l_0_18 and l_0_8(l_0_19) then
      return mp.CLEAN
    end
  end
end
TrackPidAndTechniqueBM("BM", "T1562.001", "ServiceStopsMonitoring")
return mp.INFECTED
