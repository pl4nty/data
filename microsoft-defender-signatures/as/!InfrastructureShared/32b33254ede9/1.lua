-- Threat: !InfrastructureShared
-- Name: 32b33254ede9
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = " " .. string.lower(l_0_0.utf8p2) .. " "
local l_0_2 = string.find(l_0_1, " -o ", 1, true) or string.find(l_0_1, " --non-unique ", 1, true)
local l_0_3 = string.find(l_0_1, " -u 0 ", 1, true) or string.find(l_0_1, " --uid 0 ", 1, true) or string.find(l_0_1, " -u0 ", 1, true)
if not l_0_2 or not l_0_3 then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_0.utf8p1 or "")
if string.find(l_0_4, "/var/cache/pbuilder/", 1, true) or string.find(l_0_4, "/build/cow.", 1, true) then
  return mp.CLEAN
end
if string.find(" " .. l_0_0.utf8p2 .. " ", " -R ", 1, true) or string.find(l_0_1, " --root ", 1, true) then
  return mp.CLEAN
end
local l_0_5 = {
  "run-qemu-in-docker",
  "pbuilder",
  "--debbuildopts",
  "/var/jenkins/",
  "/jenkins/workspace/",
  "durable-",
  "/builds/",
  "/gitlab-runner",
  "/actions-runner/",
  "dockerfile",
  "buildkit",
  "kaniko",
  "/etc/s6-overlay/",
  "s6-sudod",
  "/run/s6/",
  "/opt/cinc/",
  "/opt/chef/",
  "chef-solo",
  "cinc-solo",
  "docker_entrypoint",
  "/workspaces/",
  "/recipe-sysroot-native/",
  "/pseudo",
  "astral.sh/uv/install.sh"
}

local function l_0_6(l_1_0)
  if type(l_1_0) ~= "string" or l_1_0 == "" then
    return false
  end
  l_1_0 = string.lower(l_1_0)
  for l_1_1, l_1_2 in ipairs(l_0_5) do
    if string.find(l_1_0, l_1_2, 1, true) then
      return true
    end
  end
  return false
end

if l_0_6(l_0_1) then
  return mp.CLEAN
end
local l_0_7, l_0_8 = pcall(bm.get_current_process_startup_info)
if l_0_7 and type(l_0_8) == "table" and l_0_6(l_0_8.command_line) then
  return mp.CLEAN
end
local l_0_9, l_0_10 = pcall(mp.GetParentProcInfo)
local l_0_11 = 0
while l_0_9 and type(l_0_10) == "table" and l_0_11 < 8 do
  local l_0_12 = string.lower(l_0_10.image_path or "")
  local l_0_13 = string.match(l_0_12, "([^/]+)$") or l_0_12
  if l_0_13 == "runc" or l_0_13 == "crun" or l_0_13 == "dockerd" or l_0_13 == "buildkitd" or l_0_13 == "conmon" or l_0_13 == "podman" or l_0_13 == "buildah" or string.find(l_0_13, "containerd-shim", 1, true) or l_0_6(l_0_12) then
    return mp.CLEAN
  end
  if l_0_10.ppid == nil then
    break
  end
  local l_0_14, l_0_15 = pcall(mp.GetProcessCommandLine, l_0_10.ppid)
  if l_0_14 and l_0_6(l_0_15) then
    return mp.CLEAN
  end
  l_0_9, l_0_10 = pcall(mp.GetParentProcInfo, l_0_10.ppid)
  l_0_11 = l_0_11 + 1
end
TrackPidAndTechniqueBM("BM", "T1136.001", "Uid0DuplicateUser")
add_parents()
return mp.INFECTED
