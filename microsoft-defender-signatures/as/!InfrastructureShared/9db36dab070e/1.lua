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
  return l_1_1, l_1_2
end

local function l_0_1(l_2_0, l_2_1)
  if l_2_0 == 0 or l_2_0 == 127 or l_2_0 == 10 then
    return true
  end
  if l_2_0 == 192 and l_2_1 == 168 then
    return true
  end
  if l_2_0 == 172 and 16 <= l_2_1 and l_2_1 <= 31 then
    return true
  end
  if l_2_0 == 169 and l_2_1 == 254 then
    return true
  end
  return false
end

local l_0_2 = this_sigattrlog[3]
if not (l_0_2 ~= nil and l_0_2.matched) or l_0_2.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_3 = l_0_2.utf8p2:lower() .. " "
if not l_0_3:find("sh -c", 1, true) then
  return mp.CLEAN
end
if not l_0_3:find("|%s?sh[%s\"';)&|]") and not l_0_3:find("|%s?bash[%s\"';)&|]") then
  return mp.CLEAN
end
if l_0_3:find("https", 1, true) then
  return mp.CLEAN
end
local l_0_4 = false
for l_0_5 in l_0_3:gmatch("http://([^/%s:\"'?#|;)]+)") do
  local l_0_6, l_0_7 = l_0_0(l_0_5)
  if l_0_6 ~= nil and not l_0_1(l_0_6, l_0_7) then
    l_0_4 = true
    break
  end
end
if not l_0_4 then
  return mp.CLEAN
end
return mp.INFECTED
