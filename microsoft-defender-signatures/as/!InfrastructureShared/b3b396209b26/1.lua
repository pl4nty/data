-- Threat: !InfrastructureShared
-- Name: b3b396209b26
-- Type: 21

local l_0_0 = this_sigattrlog[5]
if not (type(l_0_0) == "table" and l_0_0.matched) or type(l_0_0.utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
if not l_0_1:find("http://metadata%.google%.internal/computemetadata/v1/instance/service%-accounts%f[%z%s/?\"'&|<>()%;]") and not l_0_1:find("http://metadata%.google%.internal:80/computemetadata/v1/instance/service%-accounts%f[%z%s/?\"'&|<>()%;]") then
  return mp.CLEAN
end
bm.add_related_string("ImdsTokenRequest", "google-host-service-account-path", bm.RelatedStringBMReport)
return mp.INFECTED
