-- Threat: !InfrastructureShared
-- Name: 19b370771965
-- Type: 21
-- Includes: SmbDllSideLoadInfra

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

if Infrastructure_IsSmbDllCohortEnabled() then
  if versioning.IsSampled(1000, false, false, false) == true then
    local r0_0 = string.lower(bm.get_imagepath() or "")
    local r0_1 = string.match(r0_0, "([^\\]+)$") or r0_0
    local r0_2 = {
      ["svchost.exe"] = true, ["conhost.exe"] = true, ["wmiprvse.exe"] = true,
      ["taskhostw.exe"] = true, ["runtimebroker.exe"] = true, ["backgroundtaskhost.exe"] = true,
      ["explorer.exe"] = true, ["dllhost.exe"] = true, ["mousocoreworker.exe"] = true,
      ["searchprotocolhost.exe"] = true, ["searchfilterhost.exe"] = true, ["ctfmon.exe"] = true,
      ["sc.exe"] = true, ["sihost.exe"] = true, ["msedge.exe"] = true, ["chrome.exe"] = true,
      ["microsoftedgeupdate.exe"] = true, ["googleupdate.exe"] = true, ["updater.exe"] = true,
      ["msiexec.exe"] = true
    }
    if not r0_2[r0_1]
      and not string.find(r0_0, "\\windows\\system32\\", 1, true)
      and not string.find(r0_0, "\\windows\\syswow64\\", 1, true) then
      local r0_3 = Infrastructure_ReportSmbDllLoad
      local r0_4 = this_sigattrlog[1]
      if r0_3(r0_4, false) == mp.INFECTED then
        return mp.INFECTED
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
