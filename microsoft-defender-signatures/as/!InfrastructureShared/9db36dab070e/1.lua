-- Threat: !InfrastructureShared
-- Name: 9db36dab070e
-- Type: 21

local function l_0_0(l_1_0)
  local l_1_1, l_1_2, l_1_3, l_1_4 = l_1_0:match("^(%d+)%.(%d+)%.(%d+)%.(%d+)$")
  
  if l_1_1 == nil then
    return nil
  end
  l_1_1, l_1_2, l_1_3, l_1_4 = tonumber(l_1_1), tonumber(l_1_2), tonumber(l_1_3), tonumber(l_1_4)
  if 255 < l_1_1 or 255 < l_1_2 or 255 < l_1_3 or 255 < l_1_4 then
    return nil
  end
  return l_1_1
end

local l_0_1 = this_sigattrlog[3]
if not (l_0_1 ~= nil and l_0_1.matched) or l_0_1.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_2 = l_0_1.utf8p2:lower() .. " "
if not l_0_2:find("sh -c", 1, true) then
  return mp.CLEAN
end
if not l_0_2:find("|%s?sh[%s\"';)&|]") and not l_0_2:find("|%s?bash[%s\"';)&|]") then
  return mp.CLEAN
end
if l_0_2:find("https", 1, true) then
  return mp.CLEAN
end
local l_0_3 = false
for l_0_4 in l_0_2:gmatch("http://([^/%s:\"'?#|;)]+)") do
  local l_0_5 = l_0_0(l_0_4)
  if l_0_5 ~= nil and l_0_5 ~= 127 and l_0_5 ~= 0 then
    l_0_3 = true
    break
  end
end
if not l_0_3 then
  return mp.CLEAN
end
return mp.INFECTED
