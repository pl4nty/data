-- Threat: !InfrastructureShared
-- Name: 1c17874055cfe
-- Type: 21

if peattributes.ismsil == true and mp.getfilesize() < 10000 and peattributes.isdll == true then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
