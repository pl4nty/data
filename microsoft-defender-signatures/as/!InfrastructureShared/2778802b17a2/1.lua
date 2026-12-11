-- Threat: !InfrastructureShared
-- Name: 2778802b17a2
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true and mp.getfilesize() > 400000 and mp.getfilesize() < 419000 then
  local l_0_0 = mp.GetCertificateInfo()
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
