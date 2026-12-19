-- Threat: !InfrastructureShared
-- Name: 485b3ad6088c3
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0
if this_sigattrlog[1].matched then
  l_0_0 = this_sigattrlog[1].utf8p2
elseif this_sigattrlog[2].matched then
  l_0_0 = this_sigattrlog[2].utf8p2
elseif this_sigattrlog[3].matched then
  l_0_0 = this_sigattrlog[3].utf8p2
elseif this_sigattrlog[4].matched then
  l_0_0 = this_sigattrlog[4].utf8p2
elseif this_sigattrlog[5].matched then
  l_0_0 = this_sigattrlog[5].utf8p2
elseif this_sigattrlog[6].matched then
  l_0_0 = this_sigattrlog[6].utf8p2
end
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end

local function l_0_1(l_1_0, l_1_1)
  for l_1_2, l_1_3 in ipairs(l_1_1) do
    if string.find(l_1_0, l_1_3, 1, true) then
      return true
    end
  end
  return false
end

local function l_0_2(l_2_0, l_2_1)
  for l_2_2, l_2_3 in ipairs(l_2_1) do
    if string.match(l_2_0, "%f[%w_.%-]" .. l_2_3 .. "%f[^%w_./%-]") then
      return true
    end
  end
  return false
end

local l_0_3 = {
  "/tmp/",
  "/private/tmp/",
  "/var/tmp/",
  "/private/var/tmp/",
  "/dev/tcp/",
  "/dev/udp/",
  "authorized_keys",
  "/Library/LaunchAgents/",
  "/Library/LaunchDaemons/"
}
local l_0_4 = {
  "curl",
  "wget",
  "base64",
  "chmod[ \t]+%+x",
  "python[ \t]+%-c",
  "python3[ \t]+%-c",
  "perl[ \t]+%-e",
  "ruby[ \t]+%-e",
  "php[ \t]+%-r",
  "bash[ \t]+%-i",
  "mkfifo",
  "nc",
  "ncat",
  "netcat",
  "socat",
  "nohup",
  "crontab",
  "osascript",
  "osacompile",
  "launchctl[ \t]+bootstrap",
  "launchctl[ \t]+load",
  "launchctl[ \t]+submit",
  "launchctl[ \t]+kickstart",
  "security[ \t]+find%-generic%-password",
  "security[ \t]+find%-internet%-password",
  "security[ \t]+dump%-keychain",
  "dscl[ \t]+%.[ \t]+%-create",
  "dscl[ \t]+%.[ \t]+%-passwd",
  "dseditgroup[ \t]+%-o[ \t]+edit"
}
local l_0_5 = l_0_1(l_0_0, l_0_3) or l_0_2(l_0_0, l_0_4)
if not l_0_5 then
  local l_0_6 = l_0_2(l_0_0, {"xattr"})
  local l_0_8 = string.match(l_0_0, "%f[%S]%-[A-Za-z]*[dc][A-Za-z]*%f[%s%z]") ~= nil
  local l_0_10 = string.find(l_0_0, "com.apple.quarantine", 1, true) ~= nil
  local l_0_12 = string.match(l_0_0, "%f[%S]%-[A-Za-z]*c[A-Za-z]*%f[%s%z]") ~= nil
  l_0_5 = l_0_6 and l_0_8 and (l_0_10 or l_0_12)
end
if not l_0_5 and l_0_2(l_0_0, {"installer"}) and string.match(l_0_0, "%f[%S]%-pkg%f[%s%z]") then
  l_0_5 = true
end
if not l_0_5 and l_0_2(l_0_0, {
  "system_profiler"
}) and string.find(l_0_0, ">", 1, true) then
  l_0_5 = true
end
if not l_0_5 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1059.004", "Execution_TeamViewerShellAbuse")
return mp.INFECTED
