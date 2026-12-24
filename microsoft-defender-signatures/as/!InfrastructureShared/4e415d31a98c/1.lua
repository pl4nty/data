-- Threat: !InfrastructureShared
-- Name: 4e415d31a98c
-- Type: 21

local l_0_0 = nri.GetRawRequestBlob()
if l_0_0 == nil or #l_0_0 == 0 then
  return mp.CLEAN
end
if 65536 < #l_0_0 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
if not l_0_1:find("ldap://", 1, true) then
  return mp.CLEAN
end
local l_0_2 = l_0_1:find("mskds-rootkeydata", 1, true) or l_0_1:find("mskds-provrootkey", 1, true)
if not l_0_2 then
  return mp.CLEAN
end
return mp.INFECTED
