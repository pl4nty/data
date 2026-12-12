-- Threat: !InfrastructureShared
-- Name: 2f78e94fd13f
-- Type: 21

local l_0_0 = mp.GetCertificateInfo()
if type(l_0_0) == "table" then
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if type(l_0_2) == "table" and l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
end
if peattributes and (peattributes.isexe == true or peattributes.isdll == true) then
  return mp.INFECTED
end
return mp.CLEAN
