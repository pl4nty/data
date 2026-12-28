-- Threat: !InfrastructureShared
-- Name: 11fd7293fc736
-- Type: 21
-- Includes: ResearchData, LuaFuncHelper, BMLuaLib, TechniqueTracker

local l_0_0 = mp.GetScannedPPID()
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if not l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.find(l_0_1, "echo", 1, true)
local l_0_3 = string.find(l_0_1, "|%s*base64%s+%-d")
l_0_3 = l_0_3 or string.find(l_0_1, "|%s*base64%s+%-%-decode")
local l_0_4 = string.find(l_0_1, "|%s*[bkdz]?a?sh")
local l_0_5 = string.find(l_0_1, ">+%s*/tmp/")
if not (l_0_2 and l_0_3) or not l_0_4 and not l_0_5 then
  return mp.CLEAN
end
if l_0_2 >= l_0_3 or l_0_4 and l_0_3 >= l_0_4 or l_0_5 and l_0_3 >= l_0_5 then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_1, "echo%s+(.-)%s*|%s*base64")
if not l_0_6 then
  return mp.CLEAN
end
l_0_6 = string.gsub(l_0_6, "^['\"]", "")
l_0_6 = string.gsub(l_0_6, "['\"]$", "")
local l_0_7 = string.gsub(l_0_6, "[^A-Za-z0-9+/=]", "")
local l_0_8 = #l_0_7
if l_0_8 < 10 or 131072 < l_0_8 then
  return mp.CLEAN
end
local l_0_9 = l_0_8 % 4
if l_0_9 == 1 then
  return mp.CLEAN
end
local l_0_10 = MpCommon.Base64Decode(l_0_7)
if l_0_10 and 0 < #l_0_10 then
  if string.match(l_0_10, "^sudo%s+lsof%s+%-a%s+%-p%s+%d+%s+%-d%s+cwd%s+%-Fn%s+2>/dev/null%s*|%s*sed%s+%-n%s+'s/%^n//p'%s*|%s*head%s+%-1%s*$") then
    return mp.CLEAN
  end
  if string.match(l_0_10, "echo [\"']?[%-%=][%-%=][%-%=]?%s?[%a_ ]+%s?[%-%=][%-%=][%-%=]?[\"']?;") or string.match(l_0_10, "echo [\"']?[%-%=][%-%=][%-%=]?%s?[%a_ ]+[\"']?;") then
    local l_0_11 = mp.GetParentProcInfo()
    if not isnull(l_0_11) and not isnull(l_0_11.image_path) and not isnull(l_0_11.ppid) then
      local l_0_12 = false
      local l_0_13
      local l_0_14 = {
        ["/java"] = true,
        ["/postgres"] = true,
        ["/httpd"] = true,
        ["/apache2"] = true,
        ["/nginx"] = true,
        ["/node"] = true,
        ["/tomcat"] = true,
        ["/redis-server"] = true,
        ["/freeswitch"] = true,
        ["/jspawnhelper"] = true,
        ["/sshd"] = true,
        ["/disp+work"] = true,
        ["/forkhelper"] = true,
        ["/frankenphp"] = true,
        ["/php-cgi"] = true,
        ["/runc"] = true
      }
      local l_0_15 = string.match(string.lower(l_0_11.image_path), "(/[^/]+)$")
      if l_0_15 ~= nil and (l_0_14[l_0_15] or string.find(l_0_15, "/php-fpm", 1, true)) then
        l_0_12 = true
        l_0_13 = l_0_11.ppid
      else
        local l_0_16 = mp.GetParentProcInfo(l_0_11.ppid)
        if not isnull(l_0_16) and not isnull(l_0_16.image_path) and not isnull(l_0_16.ppid) then
          local l_0_17 = string.match(string.lower(l_0_16.image_path), "(/[^/]+)$")
          if l_0_17 ~= nil and (l_0_14[l_0_17] or string.find(l_0_17, "/php-fpm", 1, true)) then
            l_0_12 = true
            l_0_13 = l_0_16.ppid
          end
        end
      end
      if l_0_12 and l_0_13 and not IsTacticObservedForPid(l_0_13, "AIAttackToolkit") then
        local l_0_18 = 3600
        TrackPidAndTechnique(l_0_13, "AIAttackToolkit", "echomark", l_0_18)
      end
    end
  end
  local l_0_19 = math_min(#l_0_10, 1024)
  local l_0_20 = string.sub(l_0_10, 1, l_0_19)
  set_research_data("DecodedPayload", l_0_20, false)
  set_research_data("PayloadSize", tostring(#l_0_10), false)
end
return mp.INFECTED
