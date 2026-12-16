-- Threat: !InfrastructureShared
-- Name: af78687dfd70
-- Type: 21

if peattributes.isexe == true and peattributes.amd64_image and mp.getfilesize() > 1363149 and mp.getfilesize() < 1468006 then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
end
return mp.INFECTED
