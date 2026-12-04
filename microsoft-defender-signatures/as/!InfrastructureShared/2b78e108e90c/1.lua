-- Threat: !InfrastructureShared
-- Name: 2b78e108e90c
-- Type: 21

if peattributes.isdll == true and mp.getfilesize() > 450000 and mp.getfilesize() < 460000 then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
