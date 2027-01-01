-- Threat: !InfrastructureShared
-- Name: !#TEL:MacOS/SuspFakeAppleBin.A
-- Type: 13
-- Includes: TechniqueTracker
-- MpAttributes: ((RPF:TopLevelFile & BM_MACOS_CORE_FILE_TYPE) & !MACHO_MH_DYLIB)

local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
if l_0_0 ~= mp.SCANREASON_ONMODIFIEDHANDLECLOSE and l_0_0 ~= mp.SCANREASON_ONOPEN then
  return mp.CLEAN
end
local l_0_1, l_0_2 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_PATH), mp.FILEPATH_QUERY_LOWERCASE))
if l_0_2 == nil or l_0_2 == "" or l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
l_0_1 = l_0_1 .. "/"
if string.find(l_0_1, "/system/", 1, true) == 1 or string.find(l_0_1, "/bin/", 1, true) == 1 or string.find(l_0_1, "/sbin/", 1, true) == 1 or string.find(l_0_1, "/library/apple/", 1, true) == 1 or string.find(l_0_1, "/usr/", 1, true) == 1 and string.find(l_0_1, "/usr/local/", 1, true) ~= 1 or string.find(l_0_1, "/private/var/db/com.apple.xpc.roleaccountd.staging", 1, true) == 1 or string.find(l_0_1, "/applications/xcode", 1, true) == 1 or string.find(l_0_1, "/library/developer/commandlinetools/", 1, true) == 1 then
  return mp.CLEAN
end
if string.find(l_0_2, ".dmg", -4, true) or string.find(l_0_2, ".pkg", -4, true) or string.find(l_0_2, ".zip", -4, true) then
  return mp.CLEAN
end
if string.find(l_0_2, "com.apple.webkit.", 1, true) == 1 and string.find(l_0_1, "/webkit%-%d+/", 1, false) and string.find(l_0_1, ".xpc/contents/macos/", 1, true) then
  return mp.CLEAN
end
local l_0_3 = {
  launchd = true,
  windowserver = true,
  loginwindow = true,
  systemuiserver = true,
  mds_stores = true,
  mdworker = true,
  mdworker_shared = true,
  mdwrite = true,
  softwareupdated = true,
  softwareupdate = true,
  trustd = true,
  securityd = true,
  syspolicyd = true,
  xprotect = true,
  xprotectservice = true,
  mrt = true,
  cfprefsd = true,
  distnoted = true,
  coreaudiod = true,
  coreservicesd = true,
  airportd = true,
  bluetoothd = true,
  cloudd = true,
  nsurlsessiond = true,
  accountsd = true,
  storeaccountd = true,
  storedownloadd = true,
  spotlightd = true,
  quicklookd = true,
  sharingd = true,
  usernoted = true,
  notifyd = true,
  kextd = true,
  opendirectoryd = true,
  diskarbitrationd = true,
  powerd = true,
  configd = true,
  locationd = true,
  tccd = true,
  amfid = true,
  sandboxd = true,
  backupd = true,
  mobileassetd = true,
  remoted = true,
  sysmond = true,
  systemupdated = true,
  systemupdate = true,
  appleupdated = true,
  applehelper = true,
  keychaind = true,
  icloudd = true,
  macosupdated = true
}
local l_0_4 = string.gsub(l_0_2, "^%.", "")
local l_0_6 = string.find(l_0_2, "com.apple.", 1, true) == 1 or string.find(l_0_2, ".com.apple.", 1, true) == 1 or l_0_3[l_0_4] == true or string.find(l_0_1, "/.apple/", 1, true) ~= nil or string.find(l_0_1, "/.com.apple.", 1, true) ~= nil
if not l_0_6 then
  return mp.CLEAN
end
local l_0_7 = mp.GetCertificateInfo()
if l_0_7 == nil or #l_0_7 < 1 then
  local l_0_8 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
  if l_0_8 then
    TrackPidAndTechnique(l_0_8, "T1036.005", "DefenseEvasion_FakeAppleBinary")
  end
  return mp.INFECTED
end
return mp.CLEAN
