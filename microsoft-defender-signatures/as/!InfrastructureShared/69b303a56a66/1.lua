-- Threat: !InfrastructureShared
-- Name: 69b303a56a66
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = "remote_file_created_taint"
local l_0_1
local l_0_2 = versioning.GetOrgID()
if l_0_2 == nil or l_0_2 == "" or l_0_2:lower() == "e19b7e59-ec56-4f6f-abe9-4b33f7ee7c69" then
  return mp.CLEAN
end
local l_0_3 = bm.get_current_process_startup_info()

local function l_0_4(l_1_0, l_1_1)
  l_1_0 = l_1_0 or ""
  l_1_1 = l_1_1 or ""
  if string.find(l_1_0, "/opt/chef/embedded/bin/ruby", 1, true) ~= nil and string.find(l_1_1, "chef-client", 1, true) ~= nil then
    return true
  end
  if string.find(l_1_0, "/opt/chef/", 1, true) ~= nil and (string.find(l_1_1, "/opt/chef/bin/chef-client", 1, true) ~= nil or string.find(l_1_1, "/usr/bin/chef-client", 1, true) ~= nil) then
    return true
  end
  return false
end

local function l_0_5(l_2_0)
  if l_2_0 == nil then
    return false
  end
  local l_2_1, l_2_2 = bm.get_process_relationships(l_2_0)
  for l_2_3, l_2_4 in ipairs(l_2_1) do
    if l_0_4(l_2_4.image_path, l_2_4.cmd_line) then
      return true
    end
  end
  return false
end

if this_sigattrlog[3].matched then
  l_0_1 = this_sigattrlog[3].utf8p1
end
if l_0_3 ~= nil and l_0_3.ppid ~= nil and l_0_1 ~= nil then
  if l_0_5(l_0_3.ppid) then
    return mp.CLEAN
  end
  if not isParentPackageManager(l_0_3.ppid, true) then
    TrackPidAndTechniqueBM(l_0_3.ppid, "T1562.001", "DefenseEvasion")
    if isTainted(l_0_1, l_0_0) then
      addRelatedProcess()
      reportRelatedBmHits()
      return mp.INFECTED
    end
  end
end
return mp.CLEAN
