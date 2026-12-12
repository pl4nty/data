-- Threat: !InfrastructureShared
-- Name: 1e7818c58a0b
-- Type: 21

if peattributes.no_security == true and mp.getfilesize() > 700000 and mp.getfilesize() < 1000000 then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
