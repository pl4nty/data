-- Threat: !InfrastructureShared
-- Name: 7f7883fc1eb4
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() < 204800 then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
end
return mp.INFECTED
