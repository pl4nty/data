-- Threat: !InfrastructureShared
-- Name: 151b3575a13d2
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 and l_0_0.matched) or type(l_0_0.utf8p1) ~= "string" or l_0_0.utf8p1 == "" then
  return mp.CLEAN
end

local function l_0_1(l_1_0)
  return l_1_0 or {}
end

local function l_0_2(l_2_0)
  if type(l_2_0) ~= "string" then
    return false
  end
  local l_2_1 = l_2_0:match("([^\\\\]+)$")
  if not l_2_1 or not l_2_0:find("\\", 1, true) then
    return false
  end
  local l_2_2, l_2_3 = l_2_1:lower():match("^([^.]+)%.([a-z]+)$")
  if not l_2_2 or l_2_3 ~= "asp" and l_2_3 ~= "aspx" and l_2_3 ~= "ashx" and l_2_3 ~= "asmx" then
    return false
  end
  return l_2_2:match("^artx%d+[a-z0-9_-]*$") ~= nil or l_2_2:match("^artex%d+[a-z0-9_-]*$") ~= nil or l_2_2:match("^artexi%d+[a-z0-9_-]*$") ~= nil or l_2_2:match("^artex[-_]%d+[a-z0-9_-]*$") ~= nil or l_2_2:match("^artex[-_]i%d+[a-z0-9_-]*$") ~= nil or l_2_2:match("^i%d%d%d+[a-z0-9_-]*$") ~= nil
end

local function l_0_3(l_3_0, l_3_1)
  if not l_3_0.matched or not l_3_1.matched then
    return false
  end
  if not l_0_2(l_3_0.utf8p1) or type(l_3_1.utf8p1) ~= "string" then
    return false
  end
  if type(l_3_1.utf8p2) ~= "string" or l_3_1.utf8p2 == "" then
    return false
  end
  if type(l_3_0.timestamp) ~= "number" or type(l_3_1.timestamp) ~= "number" then
    return false
  end
  if l_3_0.timestamp <= 0 or l_3_1.timestamp <= 0 then
    return false
  end
  local l_3_2 = l_3_1.utf8p1:match("([^\\\\]+)$")
  if not l_3_2 then
    return false
  end
  l_3_2 = l_3_2:lower()
  if l_3_2 ~= "cmd.exe" and l_3_2 ~= "powershell.exe" and l_3_2 ~= "pwsh.exe" then
    return false
  end
  local l_3_3 = l_3_1.timestamp - l_3_0.timestamp
  return 0 <= l_3_3 and l_3_3 <= 18000000000
end

local l_0_4 = {
  l_0_1(this_sigattrlog[2]),
  l_0_1(this_sigattrlog[3]),
  l_0_1(this_sigattrlog[4]),
  l_0_1(this_sigattrlog[5])
}
local l_0_5 = {
  l_0_1(this_sigattrlog[6]),
  l_0_1(this_sigattrlog[7]),
  l_0_1(this_sigattrlog[8])
}
local l_0_6
for l_0_7, l_0_8 in ipairs(l_0_4) do
  for l_0_9, l_0_10 in ipairs(l_0_5) do
    if l_0_3(l_0_8, l_0_10) then
      l_0_6 = l_0_9 == 1 and "T1059.003" or "T1059.001"
      break
    end
  end
  if l_0_6 then
    break
  end
end
if not l_0_6 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", l_0_6, "WebSvcPageShell")
add_parents()
return mp.INFECTED
