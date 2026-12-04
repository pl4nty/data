-- Threat: !InfrastructureShared
-- Name: 1c5b33d218bde
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local function l_0_0(l_1_0)
  return l_1_0 or {}
end

local l_0_1 = {
  l_0_0(this_sigattrlog[1]),
  l_0_0(this_sigattrlog[2]),
  l_0_0(this_sigattrlog[3])
}
local l_0_2
for l_0_3, l_0_4 in ipairs(l_0_1) do
  if l_0_4.matched and type(l_0_4.utf8p1) == "string" then
    l_0_2 = l_0_4
    break
  end
end
if not l_0_2 then
  return mp.CLEAN
end

local function l_0_5(l_2_0)
  local l_2_1 = l_2_0:match("/([^/]+)$")
  if l_2_1 == "apache2" or l_2_1 == "httpd" then
    return true
  end
  if not l_2_1 then
    return false
  end
  local l_2_2, l_2_3 = l_2_1:match("^([a-z%-]+)([0-9.]*)$")
  if l_2_2 ~= "php" and l_2_2 ~= "php-cgi" and l_2_2 ~= "php-fpm" then
    return false
  end
  return l_2_3 == "" or l_2_3:match("^%d+$") ~= nil or l_2_3:match("^%d+%.%d+$") ~= nil
end

if not l_0_5(l_0_2.utf8p1) then
  return mp.CLEAN
end

local function l_0_6(l_3_0)
  if type(l_3_0) ~= "string" or l_3_0:sub(1, 1) ~= "/" then
    return false
  end
  local l_3_1 = l_3_0:match("/([^/]+)$")
  if not l_3_1 then
    return false
  end
  local l_3_2, l_3_3 = l_3_1:lower():match("^([^.]+)%.([a-z]+)$")
  if not l_3_2 or l_3_3 ~= "php" and l_3_3 ~= "jsp" then
    return false
  end
  return l_3_2:match("^artx%d+[a-z0-9_-]*$") ~= nil or l_3_2:match("^artex%d+[a-z0-9_-]*$") ~= nil or l_3_2:match("^artexi%d+[a-z0-9_-]*$") ~= nil or l_3_2:match("^artex[-_]%d+[a-z0-9_-]*$") ~= nil or l_3_2:match("^artex[-_]i%d+[a-z0-9_-]*$") ~= nil or l_3_2:match("^i%d%d%d+[a-z0-9_-]*$") ~= nil
end

local function l_0_7(l_4_0, l_4_1)
  if not l_4_0.matched or not l_4_1.matched then
    return false
  end
  if not l_0_6(l_4_0.utf8p1) or type(l_4_1.utf8p1) ~= "string" then
    return false
  end
  if type(l_4_1.utf8p2) ~= "string" or l_4_1.utf8p2 == "" then
    return false
  end
  if type(l_4_0.timestamp) ~= "number" or type(l_4_1.timestamp) ~= "number" then
    return false
  end
  if l_4_0.timestamp <= 0 or l_4_1.timestamp <= 0 then
    return false
  end
  local l_4_2 = l_4_1.utf8p1:match("/([^/]+)$")
  if l_4_2 ~= "sh" and l_4_2 ~= "dash" and l_4_2 ~= "bash" and l_4_2 ~= "zsh" and l_4_2 ~= "ksh" and l_4_2 ~= "ash" then
    return false
  end
  local l_4_3 = l_4_1.timestamp - l_4_0.timestamp
  return 0 <= l_4_3 and l_4_3 <= 18000000000
end

local l_0_8 = {
  l_0_0(this_sigattrlog[4]),
  l_0_0(this_sigattrlog[5])
}
local l_0_9 = {
  l_0_0(this_sigattrlog[6]),
  l_0_0(this_sigattrlog[7]),
  l_0_0(this_sigattrlog[8]),
  l_0_0(this_sigattrlog[9]),
  l_0_0(this_sigattrlog[10]),
  l_0_0(this_sigattrlog[11])
}
local l_0_10 = false
for l_0_11, l_0_12 in ipairs(l_0_8) do
  for l_0_13, l_0_14 in ipairs(l_0_9) do
    if l_0_7(l_0_12, l_0_14) then
      l_0_10 = true
      break
    end
  end
  if l_0_10 then
    break
  end
end
if not l_0_10 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1059.004", "WebSvcPageShell")
add_parents()
return mp.INFECTED
