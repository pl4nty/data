-- Threat: !InfrastructureShared
-- Name: c5d76e42375f
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 32 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if 96 <= #l_0_1 and string.find(l_0_2, "curl", 1, true) and not string.find(l_0_2, "\"messages\"", 1, true) and not string.find(l_0_2, "/v1/chat/completions", 1, true) and not string.find(l_0_2, "/v1/responses", 1, true) and MpCommon.StringRegExpSearch("(?i)^[\"']?(?:[a-z]:[\\\\/][^\"'\\r\\n\\s]+[\\\\/])?curl(?:\\.exe)?[\"']?[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(?i)\\bhttps?://", l_0_1) and MpCommon.StringRegExpSearch("(?i)\\b(?:powershell|pwsh)(?:\\.exe)?\\b[^\\r\\n]{0,120}[ \\t]-(?:encodedcommand|enc|ec|e)[ \\t]+[\"']?[A-Za-z0-9+/_-]{64,}", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "tar", 1, true) and not string.find(l_0_2, "\\temp\\claude\\", 1, true) and not string.find(l_0_2, "/temp/claude/", 1, true) and not string.find(l_0_2, "scratchpad", 1, true) and MpCommon.StringRegExpSearch("(?i)^[\"']?(?:[a-z]:[\\\\/][^\"'\\r\\n\\s]+[\\\\/])?tar(?:\\.exe)?[\"']?[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(^-|[ \\t]-)[a-zA-Z]*x[a-zA-Z]*([ \\t]|$)", l_0_1) and MpCommon.StringRegExpSearch("(^-|[ \\t]-)[a-zA-Z]*f[a-zA-Z]*[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|[ \\t])-[a-z]*f[a-z]*[ \\t]+[\"']?[a-z]:[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,80}[\\\\/]){0,8}(?:inetpub|wwwroot|htdocs|webapps)[\\\\/][^\\r\\n\"'&|;]{1,220}\\.(?:zip|tar|tgz|gz)[\"']?(?:[ \\t]|$)", l_0_1) and MpCommon.StringRegExpSearch("(^-|[ \\t])-C[ \\t]+", l_0_1) then
  if MpCommon.StringRegExpSearch("(?i)(?:^|[ \\t])-C[ \\t]+[\"']?[a-z]:[\\\\/](?:windows[\\\\/]temp|temp|tmp|users[\\\\/]public|programdata[\\\\/][^\\\\/\\r\\n\\s\"']+[\\\\/]temp)(?:[\\\\/]|[\"']|$|[ \\t])", l_0_1) then
    return mp.INFECTED
  end
  if MpCommon.StringRegExpSearch("(?i)(?:^|[ \\t])-C[ \\t]+[\"']?(?:[a-z]:[\\\\/]users[\\\\/][^\\\\/\\r\\n\\s\"']+[\\\\/]appdata[\\\\/]local[\\\\/]temp|%temp%|%tmp%)(?:[\\\\/]|[\"']|$|[ \\t])", l_0_1) then
    do
      local function l_0_3(l_1_0)
        if type(l_1_0) ~= "string" then
          return false
        end
        local l_1_1 = string.match(string.lower(l_1_0), "([^\\/]+)$")
        if not l_1_1 then
          return false
        end
        return l_1_1 == "w3wp.exe" or l_1_1 == "php-cgi.exe" or l_1_1 == "php.exe" or l_1_1 == "iisexpress.exe" or l_1_1 == "httpd.exe" or l_1_1 == "nginx.exe" or l_1_1 == "sqlservr.exe" or l_1_1 == "sqlagent.exe" or l_1_1 == "java.exe" or l_1_1 == "javaw.exe" or string.match(l_1_1, "^tomcat%d*%.exe$") ~= nil
      end
      
      local function l_0_4(l_2_0, l_2_1)
        return type(l_2_0) == "table" and type(l_2_0.image_path) == "string" and l_2_0.image_path ~= "" and (not l_2_1 or type(l_2_0.ppid) == "string" and l_2_0.ppid ~= "")
      end
      
      local function l_0_5(l_3_0)
        local l_3_1, l_3_2 = pcall(mp.GetParentProcInfo)
        if l_3_1 and l_0_4(l_3_2, l_3_0) then
          return l_3_2
        end
        local l_3_3, l_3_4 = pcall(mp.GetParentProcInfo, l_0_0)
        if l_3_3 and l_0_4(l_3_4, l_3_0) then
          return l_3_4
        end
        return nil
      end
      
      local l_0_6 = l_0_5(false)
      if l_0_6 then
        if l_0_3(l_0_6.image_path) then
          return mp.INFECTED
        end
        local l_0_7 = string.match(string.lower(l_0_6.image_path), "([^\\/]+)$")
        if l_0_7 == "cmd.exe" or l_0_7 == "powershell.exe" or l_0_7 == "pwsh.exe" then
          if type(l_0_6.ppid) ~= "string" or l_0_6.ppid == "" then
            l_0_6 = l_0_5(true)
          end
          if l_0_6 and type(l_0_6.ppid) == "string" and l_0_6.ppid ~= "" and l_0_6.ppid ~= l_0_0 then
            local l_0_8, l_0_9 = pcall(mp.GetParentProcInfo, l_0_6.ppid)
            if l_0_8 and type(l_0_9) == "table" and type(l_0_9.image_path) == "string" and l_0_3(l_0_9.image_path) then
              return mp.INFECTED
            end
          end
        end
      end
    end
  end
end
return mp.CLEAN
