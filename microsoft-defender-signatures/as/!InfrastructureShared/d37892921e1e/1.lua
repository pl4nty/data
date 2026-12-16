-- Threat: !InfrastructureShared
-- Name: d37892921e1e
-- Type: 21

if peattributes.isexe == true and peattributes.amd64_image and mp.getfilesize() > 716800 and mp.getfilesize() < 819200 then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
end
return mp.INFECTED
