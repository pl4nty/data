-- Threat: !InfrastructureShared
-- Name: 8141a795c4b8
-- Type: 21

local l_0_0 = nri.GetURI()
if l_0_0 == nil or 2048 < #l_0_0 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
local l_0_2 = string.gsub(l_0_1, "^%a[%w+%.%-]*://[^/?#]*", "")
local l_0_3 = string.match(l_0_2, "^[^?#]+") or ""
local l_0_4 = string.match(l_0_3, "^/zz%d%d%d%d+%a?/[%w_]+%.php$") or string.match(l_0_3, "^/zz%d%d%d%d+%a?%.php$") or string.match(l_0_2 .. "&", "[?&]h=[%w%-%.]+_[%w%-]+_p%d+&t=v%d+&")
if not l_0_4 then
  return mp.CLEAN
end
return mp.INFECTED
