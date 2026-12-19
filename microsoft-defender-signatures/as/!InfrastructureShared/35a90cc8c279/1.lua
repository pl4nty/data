-- Threat: !InfrastructureShared
-- Name: 35a90cc8c279
-- Type: 21

if not nri.IsResponse() then
  return mp.CLEAN
end
if nri.GetHttpStatusCode() ~= 206 then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpResponseHeader("Content-Type")
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.match(l_0_0, "[Bb][Oo][Uu][Nn][Dd][Aa][Rr][Yy]%s*=%s*\"([^\"]+)\"")
if l_0_1 == nil then
  l_0_1 = string.match(l_0_0, "[Bb][Oo][Uu][Nn][Dd][Aa][Rr][Yy]%s*=%s*([^;%s]+)")
end
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = nri.GetRawResponseBlob()
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = "--" .. l_0_1
local l_0_4 = false
local l_0_5 = false
local l_0_6 = 9007199254740991
l_0_2 = string.gsub(l_0_2, "\r\n", "\n")
for l_0_7 in l_0_2:gmatch([[
([^
]*)
]]) do
  if l_0_7 == l_0_3 then
    l_0_4 = true
  elseif l_0_4 and (l_0_7 == l_0_3 .. "--" or l_0_7 == "") then
    l_0_4 = false
  elseif l_0_4 then
    local l_0_8, l_0_9, l_0_10 = string.match(l_0_7, "^[Cc][Oo][Nn][Tt][Ee][Nn][Tt]%-[Rr][Aa][Nn][Gg][Ee]:[ \t]*[Bb][Yy][Tt][Ee][Ss][ \t]+(%d+)%-(%d+)/(%d+)[ \t]*$")
    local l_0_11 = tonumber(l_0_8)
    local l_0_12 = tonumber(l_0_9)
    local l_0_13 = tonumber(l_0_10)
    if l_0_11 and l_0_12 and l_0_13 and l_0_6 >= l_0_11 and l_0_6 >= l_0_12 and l_0_6 >= l_0_13 and 2 <= l_0_11 and l_0_11 < l_0_13 and l_0_12 == l_0_11 - 2 then
      l_0_5 = true
    end
  end
end
if not l_0_5 then
  return mp.CLEAN
end
return mp.INFECTED
