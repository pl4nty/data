-- Threat: !InfrastructureShared
-- Name: SystemHijack
-- Type: 15

if string.match(Remediation.Threat.Name, "SystemHijack") then
  local l_0_0 = sysio.RegExpandUserKey("HKCU\\Software\\Microsoft\\Internet Explorer\\Main")
  if l_0_0 then
    for l_0_1, l_0_2 in pairs(l_0_0) do
      local l_0_3 = sysio.RegOpenKey(l_0_2)
      if l_0_3 then
        local l_0_4 = sysio.GetRegValueAsString(l_0_3, "Start Page")
        if type(l_0_4) == "string" and string.lower(l_0_4) == "http://www.2345.com/?18181" then
          sysio.SetRegValueAsString(l_0_3, "Start Page", "http://www.msn.com/?pc=MSERT1")
        end
      end
    end
  end
end
