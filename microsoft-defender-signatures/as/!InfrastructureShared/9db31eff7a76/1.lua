-- Threat: !InfrastructureShared
-- Name: 9db31eff7a76
-- Type: 21

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p2 then
    l_0_0 = string.lower(l_0_2.utf8p2)
    break
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
if string.find(l_0_0, "/app/data/tasks/", 1, true) and not string.match(l_0_0, "/app/data/tasks/%d+/i%d+") and not string.find(l_0_0, "artex-runner", 1, true) and not string.find(l_0_0, "artex-exec-wrap", 1, true) then
  return mp.CLEAN
end
bm.add_related_string("ArtexOperatorCmd", "operator-tooling", bm.RelatedStringBMReport)
return mp.INFECTED
