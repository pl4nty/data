-- Threat: !InfrastructureShared
-- Name: 56292782533d
-- Type: 21

local l_0_0 = {
  "compiled",
  "vb",
  "cmdline"
}
local l_0_1 = mp.getfilename()
local l_0_2 = l_0_1:match("%.([^%./\\]+)$")
for l_0_3, l_0_4 in ipairs(l_0_0) do
  if l_0_2:sub(1, #l_0_4) == l_0_4 then
    return mp.INFECTED
  end
end
return mp.CLEAN
