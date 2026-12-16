-- Threat: !InfrastructureShared
-- Name: 7c2927f52856
-- Type: 21

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
if string.sub(l_0_0, -9) == ".json.tmp" then
  return mp.CLEAN
end
local l_0_1 = string.match(l_0_0, "%.([^%./\\]+)$")
if l_0_1 == nil then
  return mp.INFECTED
end
local l_0_2 = {
  "aspx",
  "ashx",
  "asmx",
  "vb",
  "cs",
  "compiled",
  "cmdline",
  "tmp"
}
for l_0_3, l_0_4 in ipairs(l_0_2) do
  if l_0_1 == l_0_4 then
    return mp.INFECTED
  end
end
return mp.CLEAN
