-- Threat: !InfrastructureShared
-- Name: 6dd7360e68e4
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = mp.GetParentProcInfo()
if isnull(l_0_0) or isnull(l_0_0.image_path) or isnull(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1 = false
local l_0_2
local l_0_3 = {
  ["/java"] = true,
  ["/postgres"] = true,
  ["/httpd"] = true,
  ["/apache2"] = true,
  ["/nginx"] = true,
  ["/node"] = true,
  ["/tomcat"] = true,
  ["/redis-server"] = true
}
local l_0_4 = string.match(string.lower(l_0_0.image_path), "(/[^/]+)$")
if l_0_4 ~= nil and (l_0_3[l_0_4] or string.find(l_0_4, "/php-fpm", 1, true)) then
  l_0_1 = true
  l_0_2 = l_0_0.ppid
else
  local l_0_5 = mp.GetParentProcInfo(l_0_0.ppid)
  if not isnull(l_0_5) and not isnull(l_0_5.image_path) and not isnull(l_0_5.ppid) then
    local l_0_6 = string.match(string.lower(l_0_5.image_path), "(/[^/]+)$")
    if l_0_6 ~= nil and (l_0_3[l_0_6] or string.find(l_0_6, "/php-fpm", 1, true)) then
      l_0_1 = true
      l_0_2 = l_0_5.ppid
    end
  end
end
if l_0_1 and l_0_2 then
  if IsTacticObservedForPid(l_0_2, "AIAttackToolkit") then
    return mp.CLEAN
  end
  local l_0_7 = 3600
  local l_0_8 = mp.GetScannedPPID()
  local l_0_9 = mp.GetProcessCommandLine(l_0_8)
  if not l_0_9 then
    return mp.CLEAN
  end
  l_0_9 = string.lower(l_0_9)
  if hstrlog[2].matched or hstrlog[3].matched then
    local l_0_10 = {
      "echo [\"']?%-%-%s?[%a ]+[\"']?;",
      "echo [\"']?%-%-%s?[%a ]+%s?%-%-[\"']?;",
      "echo [\"']?%-%-%-%s?[%a ]+[\"']?;",
      "echo [\"']?%-%-%-%s?[%a ]+%s?%-%-%-[\"']?;",
      "echo [\"']?==%s?[%a ]+[\"']?;",
      "echo [\"']?==%s?[%a ]+%s?==[\"']?;",
      "echo [\"']?===%s?[%a ]+[\"']?;",
      "echo [\"']?===%s?[%a ]+%s?===[\"']?;"
    }
    local l_0_11 = 0
    for l_0_12, l_0_13 in ipairs(l_0_10) do
      for l_0_14 in l_0_9:gmatch(l_0_13) do
        l_0_11 = l_0_11 + 1
      end
    end
    if 3 <= l_0_11 then
      TrackPidAndTechnique(l_0_8, "AIAttackToolkit", "echomark", l_0_7)
      return mp.INFECTED
    elseif l_0_11 == 2 then
      local l_0_15 = l_0_9:match("grep%s+%-%a*e%a*%s+['\"]([^'\"]+)['\"]")
      if l_0_15 then
        local l_0_16, l_0_17 = l_0_15:gsub("|", "")
        if 2 <= l_0_17 then
          TrackPidAndTechnique(l_0_8, "AIAttackToolkit", "echomark_grep", l_0_7)
          return mp.INFECTED
        end
      end
    elseif l_0_11 == 1 and string.find(l_0_9, "/etc/passwd", 1, true) then
      TrackPidAndTechnique(l_0_8, "AIAttackToolkit", "echomark_passwd", l_0_7)
      return mp.INFECTED
    end
  elseif hstrlog[4].matched and string.match(l_0_9, "%Wid%W") and string.find(l_0_9, "uname -a", 1, true) and string.find(l_0_9, "hostname", 1, true) then
    TrackPidAndTechnique(l_0_8, "AIAttackToolkit", "reconseq", l_0_7)
    return mp.INFECTED
  end
end
return mp.CLEAN
