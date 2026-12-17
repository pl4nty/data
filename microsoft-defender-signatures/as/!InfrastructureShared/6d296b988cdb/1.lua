-- Threat: !InfrastructureShared
-- Name: 6d296b988cdb
-- Type: 21

local l_0_0, l_0_1 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_FNAME), mp.FILEPATH_QUERY_LOWERCASE))
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "%.([^%./\\]+)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = {
  "aspx",
  "ashx",
  "asmx",
  "vb",
  "cs",
  "compiled",
  "cmdline"
}
for l_0_4, l_0_5 in ipairs(l_0_3) do
  if l_0_2 == l_0_5 then
    return mp.INFECTED
  end
end
if l_0_2 == "tmp" and l_0_0 ~= nil and string.find(l_0_0, "\\temporary asp.net files\\", 1, true) ~= nil then
  return mp.INFECTED
end
return mp.CLEAN
