-- Threat: !InfrastructureShared
-- Name: 71780e98e9aa
-- Type: 21

if peattributes.isdll == true and pesecs[7].Name == ".reloc" and pesecs[7].Characteristics == 1107296320 and peattributes.hasexports == false then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
