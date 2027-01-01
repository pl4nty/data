-- Threat: !InfrastructureShared
-- Name: 1a6780e17b18b
-- Type: 21

if peattributes.ismsil == true and mp.get_mpattribute("BM_UnsignedDll") then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
