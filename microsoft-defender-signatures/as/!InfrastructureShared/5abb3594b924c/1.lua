-- Threat: !InfrastructureShared
-- Name: 5abb3594b924c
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
  if type(l_1_0) ~= "string" then
    return false
  end
  for l_1_2, l_1_3 in ipairs(l_1_1) do
    if string.find(l_1_0, l_1_3, 1, true) then
      return true
    end
  end
  return false
end

local l_0_2 = {
  "/tmp/",
  "/var/tmp/",
  "/dev/shm/",
  "/dev/tcp",
  "authorized_keys"
}
local l_0_3 = l_0_1(l_0_0, l_0_2)
if not l_0_3 then
  local l_0_4 = {
    "curl",
    "wget",
    "chmod[ \t]+%+x",
    "base64",
    "openssl",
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
    "crontab",
    "nohup",
    "at",
    "useradd",
    "passwd"
  }
  for l_0_5, l_0_6 in ipairs(l_0_4) do
    if string.match(l_0_0, "%f[%w_.%-]" .. l_0_6 .. "%f[^%w_./%-]") then
      l_0_3 = true
      break
    end
  end
end
if not l_0_3 then
  return mp.CLEAN
end
local l_0_7 = {
  "/opt/teamviewer/tv_bin/teamviewerd -d",
  "/opt/teamviewer/tv_bin/teamviewerd -n -f",
  "/usr/bin/ldd /opt/teamviewer/",
  "/bin/ldd /opt/teamviewer/",
  "getconf LONG_BIT",
  "dpkg 2>/dev/null -S /opt/teamviewer/",
  "dpkg -S /opt/teamviewer/",
  "dirname /opt/teamviewer/",
  "basename /opt/teamviewer/",
  "readlink -f -- /opt/teamviewer/",
  "grep -qE \"(libstdc++|libgcc_s).*not found\"",
  "/opt/teamviewer/tv_bin/TeamViewer_Desktop",
  "/opt/teamviewer/tv_bin/TeamViewer --minimize",
  "teamviewer --url %u",
  "teamviewer-monitoring",
  "/var/lib/dpkg/info/teamviewer.prerm",
  "/var/lib/dpkg/info/teamviewer.postinst"
}
if l_0_1(l_0_0, l_0_7) or string.find(l_0_0, "su %- .- %-c 'env'") or string.find(l_0_0, "su %- .- %-c env") then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1059.004", "Execution_TeamViewerShellAbuse")
return mp.INFECTED
