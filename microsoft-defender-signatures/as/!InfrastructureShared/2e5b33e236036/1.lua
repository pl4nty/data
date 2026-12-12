-- Threat: !InfrastructureShared
-- Name: 2e5b33e236036
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = "remote_file_created_taint"
local l_0_1
local l_0_2 = bm.get_current_process_startup_info()

local function l_0_3(l_1_0, l_1_1)
  return l_1_0 ~= nil and string.find(l_1_0, l_1_1, 1, true) ~= nil
end

local function l_0_4(l_2_0, l_2_1)
  l_2_0 = l_2_0 or ""
  l_2_1 = l_2_1 or ""
  if l_0_3(l_2_1, "/opt/chef/bin/chef-client") or l_0_3(l_2_1, "/usr/bin/chef-client") or l_0_3(l_2_1, "/bin/chef-client") or l_0_3(l_2_1, "/opt/cinc/bin/cinc-client") or l_0_3(l_2_1, "/usr/bin/cinc-client") or l_0_3(l_2_1, "/bin/cinc-client") or l_0_3(l_2_1, "/etc/chef/client.rb") or l_0_3(l_2_1, "/etc/cinc/client.rb") then
    return true
  end
  if l_0_3(l_2_0, "/opt/cinc/embedded/bin/ruby") and (l_0_3(l_2_1, "cinc-client") or l_0_3(l_2_1, "/etc/cinc/client.rb")) then
    return true
  end
  if (l_0_3(l_2_0, "/opt/cinc/bin/cinc-client") or l_0_3(l_2_0, "/usr/bin/cinc-client")) and (l_0_3(l_2_1, "cinc-client") or l_0_3(l_2_1, "/etc/cinc/client.rb")) then
    return true
  end
  if (l_0_3(l_2_0, "/opt/chef/bin/chef-client") or l_0_3(l_2_0, "/usr/bin/chef-client")) and (l_0_3(l_2_1, "chef-client") or l_0_3(l_2_1, "/etc/chef/client.rb")) then
    return true
  end
  if string.find(l_2_0, "/opt/chef/embedded/bin/ruby", 1, true) ~= nil and string.find(l_2_1, "chef-client", 1, true) ~= nil then
    return true
  end
  if l_0_3(l_2_0, "/hab/pkgs/core/ruby") and (l_0_3(l_2_1, "/bin/chef-client") or l_0_3(l_2_1, "/usr/bin/chef-client") or l_0_3(l_2_1, "/bin/cinc-client") or l_0_3(l_2_1, "/usr/bin/cinc-client") or l_0_3(l_2_1, "/etc/chef/client.rb") or l_0_3(l_2_1, "/etc/cinc/client.rb")) then
    return true
  end
  if string.find(l_2_0, "/opt/chef/", 1, true) ~= nil and (string.find(l_2_1, "/opt/chef/bin/chef-client", 1, true) ~= nil or string.find(l_2_1, "/usr/bin/chef-client", 1, true) ~= nil) then
    return true
  end
  return false
end

local function l_0_5(l_3_0)
  if l_3_0 == nil then
    return false
  end
  local l_3_1, l_3_2 = bm.get_process_relationships(l_3_0)
  for l_3_3, l_3_4 in ipairs(l_3_1) do
    if l_0_4(l_3_4.image_path, l_3_4.cmd_line) then
      return true
    end
  end
  return false
end

if this_sigattrlog[16].matched then
  l_0_1 = this_sigattrlog[16].utf8p1
elseif this_sigattrlog[17].matched then
  l_0_1 = this_sigattrlog[17].utf8p1
elseif this_sigattrlog[18].matched then
  l_0_1 = this_sigattrlog[18].utf8p1
end
local l_0_6
if l_0_2 ~= nil then
  l_0_6 = l_0_2.command_line or l_0_2.cmd_line
end
if l_0_2 ~= nil and l_0_4(bm.get_imagepath(), l_0_6) then
  return mp.CLEAN
end
if l_0_2 ~= nil and l_0_2.ppid ~= nil and l_0_1 ~= nil then
  if l_0_5(l_0_2.ppid) then
    return mp.CLEAN
  end
  if not isParentPackageManager(l_0_2.ppid, true) then
    TrackPidAndTechniqueBM(l_0_2.ppid, "T1562.001", "DefenseEvasion")
    if isTainted(l_0_1, l_0_0) then
      addRelatedProcess()
      reportRelatedBmHits()
      return mp.INFECTED
    end
  end
end
return mp.CLEAN
