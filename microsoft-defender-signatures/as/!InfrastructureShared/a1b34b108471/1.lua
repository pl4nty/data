-- Threat: !InfrastructureShared
-- Name: a1b34b108471
-- Type: 21

local l_0_0 = this_sigattrlog[5]
if not (type(l_0_0) == "table" and l_0_0.matched) or type(l_0_0.utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
if string.find(l_0_1, "/metadata/identity/oauth2/token", 1, true) or string.find(l_0_1, "/latest/meta-data/iam/security-credentials", 1, true) or string.find(l_0_1, "/computemetadata/v1/instance/service-accounts", 1, true) then
  bm.add_related_string("ImdsTokenRequest", "metadata-token-path", bm.RelatedStringBMReport)
  return mp.INFECTED
end
return mp.CLEAN
