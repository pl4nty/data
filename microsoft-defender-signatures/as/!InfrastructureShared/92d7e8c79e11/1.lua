-- Threat: !InfrastructureShared
-- Name: 92d7e8c79e11
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = getOrgIdScrubbed()
if l_0_0 ~= nil and (l_0_0 == "PII_1e9d606afae5d23f70d8c850ce95c82c8bd37f11" or l_0_0 == "PII_ca15415174f0f3610aed292de961fb40e795fa87") then
  return mp.CLEAN
end
local l_0_1 = {
  "splunkd.exe"
}
if IsProcNameInParentProcessTree("cmdhstr", l_0_1) then
  return mp.CLEAN
end
local l_0_2 = {
  ["qualysagent.exe"] = true,
  ["pulsesecureservice.exe"] = true,
  ["911 location manager.exe"] = true,
  ["logmein.exe"] = true,
  ["fasm.exe"] = true,
  ["explodeservicehost.exe"] = true
}
local l_0_3 = mp.GetParentProcInfo()
if l_0_3 ~= nil then
  local l_0_4 = string.lower(l_0_3.image_path)
  if l_0_4 ~= nil then
    local l_0_5 = l_0_4:match("([^\\]+)$")
    if l_0_2[l_0_5] or string.find(l_0_4, ":\\windows\\assembly\\nativeimages_", 1, true) or string.find(l_0_4, ":\\programdata\\ctes\\components\\", 1, true) then
      return mp.CLEAN
    end
    if l_0_4:find("\\relauncher\\.+\\studio%.exe$") or l_0_4:find("\\relauncher\\.+\\launcher%.exe$") then
      return mp.CLEAN
    end
  end
  local l_0_6 = string.lower(mp.GetProcessCommandLine(l_0_3.ppid))
  if l_0_6:find("splunkuniversalforwarder", 1, true) then
    return mp.CLEAN
  end
  if l_0_6:find("\\wdsroot\\exapp\\", 1, true) then
    return mp.CLEAN
  end
  if l_0_6:find("\\programdata\\servicenow\\", 1, true) then
    return mp.CLEAN
  end
  if l_0_6:find("\\programfiles\\servicenow\\", 1, true) then
    return mp.CLEAN
  end
end
local l_0_7 = mp.GetParentProcInfo(l_0_3.ppid)
if l_0_7 ~= nil then
  local l_0_8 = string.lower(l_0_7.image_path)
  if l_0_8 ~= nil then
    local l_0_9 = l_0_8:match("([^\\]+)$")
    if l_0_2[l_0_9] or string.find(l_0_8, ":\\windows\\assembly\\nativeimages_", 1, true) or string.find(l_0_8, ":\\programdata\\ctes\\components\\", 1, true) or string.find(l_0_8, ":\\programfiles\\servicenow\\", 1, true) or string.find(l_0_8, ":\\programdata\\servicenow\\", 1, true) then
      return mp.CLEAN
    end
  end
end
TrackPidAndTechnique("CMDHSTR", "T1016", "network_discovery")
if IsDetectionThresholdMet("CMDHSTR") then
  return mp.INFECTED
end
return mp.CLEAN
