-- Threat: !InfrastructureShared
-- Name: 9db31eff7a76
-- Type: 21

local function l_0_0(l_1_0)
  if type(l_1_0) ~= "string" or l_1_0 == "" then
    return nil
  end
  l_1_0 = string.lower(l_1_0)
  local l_1_1 = string.match(l_1_0, "([^\\/]+)$") or l_1_0
  if string.match(l_1_1, "^artex.*%.exe$") or string.match(l_1_1, "^artx.*%.exe$") then
    return "operator"
  end
  local l_1_2 = {
    ["docker.exe"] = true,
    ["com.docker.backend.exe"] = true,
    ["docker-compose.exe"] = true,
    ["bash.exe"] = true,
    ["sh.exe"] = true,
    ["env.exe"] = true,
    ["xargs.exe"] = true,
    ["git.exe"] = true,
    ["wsl.exe"] = true,
    ["wslhost.exe"] = true,
    ["go.exe"] = true,
    ["gopls.exe"] = true,
    ["node.exe"] = true,
    ["claude.exe"] = true,
    ["codex.exe"] = true,
    ["cursor.exe"] = true,
    ["code.exe"] = true,
    ["zcode.exe"] = true,
    ["opencode.exe"] = true,
    ["opencode-pty.exe"] = true,
    ["opencode-cli.exe"] = true,
    ["windowsterminal.exe"] = true,
    ["apixo-code.exe"] = true,
    ["explodeservicehost.exe"] = true,
    ["copilot-runtime.exe"] = true,
    ["copilot.exe"] = true,
    ["rg.exe"] = true
  }
  if l_1_2[l_1_1] then
    return "dev"
  end
  for l_1_3, l_1_4 in ipairs({
    "\\program files\\git\\",
    "\\git\\usr\\bin\\",
    "\\docker\\",
    "\\dockerdesktop\\",
    "\\openai.codex",
    "\\openai\\codex\\",
    "\\.cache\\opencode\\",
    "\\claude",
    "\\zcode\\",
    "\\hermes\\",
    "\\minimax code\\",
    "\\deepseek harness",
    "codebuff",
    "\\copilot-sdk-",
    "\\go-build"
  }) do
    if string.find(l_1_0, l_1_4, 1, true) then
      return "dev"
    end
  end
  if l_1_1 == "cmd.exe" or l_1_1 == "powershell.exe" or l_1_1 == "pwsh.exe" then
    return "shell"
  end
  return nil
end

local function l_0_1(l_2_0)
  local l_2_1 = {
    ["php-cgi.exe"] = true,
    ["httpd.exe"] = true,
    ["nginx.exe"] = true,
    ["sqlservr.exe"] = true,
    ["tomcat.exe"] = true,
    ["tomcat7.exe"] = true,
    ["tomcat8.exe"] = true,
    ["tomcat9.exe"] = true,
    ["tomcat10.exe"] = true
  }
  local l_2_2 = {}
  local l_2_3
  for l_2_4 = 1, 4 do
    if type(l_2_0) ~= "string" or l_2_0 == "" or l_0_0(l_2_0) == "dev" then
      return false
    end
    l_2_0 = string.lower(l_2_0)
    local l_2_5 = string.match(l_2_0, "[\\/]([^\\/]+)$")
    if l_2_1[l_2_5] or string.match(l_2_0, "[\\/]inetsrv[\\/]w3wp%.exe$") then
      return true
    end
    if l_2_4 == 4 then
      break
    end
    local l_2_6, l_2_7
    if l_2_3 then
      l_2_6, l_2_7 = pcall(bm.get_process_relationships, l_2_3)
    else
      l_2_6, l_2_7 = pcall(bm.get_process_relationships)
    end
    if not l_2_6 or type(l_2_7) ~= "table" or 32 < #l_2_7 then
      return false
    end
    local l_2_8
    for l_2_9, l_2_10 in ipairs(l_2_7) do
      if type(l_2_10) == "table" and type(l_2_10.reason_ex) == "number" and mp.bitand(l_2_10.reason_ex, 1) == 1 then
        if l_2_8 then
          return false
        end
        l_2_8 = l_2_10
      end
    end
    if not (l_2_8 and type(l_2_8.ppid) == "string" and string.match(l_2_8.ppid, "^pid:%d+,ProcessStart:%x+$")) or l_2_2[l_2_8.ppid] then
      return false
    end
    l_2_3, l_2_0 = l_2_8.ppid, l_2_8.image_path
    l_2_2[l_2_3] = true
  end
  return false
end

local l_0_2, l_0_3
for l_0_4, l_0_5 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false
}) do
  if l_0_5 and l_0_5.matched and l_0_5.utf8p2 then
    l_0_2 = string.lower(l_0_5.utf8p2)
    l_0_3 = l_0_5.utf8p1
    break
  end
end
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_6 = bm.get_imagepath()
local l_0_7 = l_0_0(l_0_3)
local l_0_8 = l_0_0(l_0_6)
if l_0_7 ~= "operator" and l_0_8 ~= "operator" then
  if l_0_7 == "dev" or l_0_8 == "dev" then
    return mp.CLEAN
  end
  if l_0_7 == "shell" or l_0_8 == "shell" then
    if type(l_0_3) ~= "string" or l_0_3 == "" then
      return mp.CLEAN
    end
    local l_0_9 = " " .. l_0_2 .. " "
    local l_0_10 = string.find(l_0_9, "[%s\"'`=;,&|(){}<>]/app/data/tasks/%d+/i%d+[%s\"'`;,&|(){}<>/\\]") or string.find(l_0_9, "[%s\"'`=;,&|(){}<>]/app/data/tasks/%d+/i%d+%.%a") or string.find(l_0_9, "[%s\"'`=;,&|(){}<>]/app/data/tasks/%d+/i%d+_a%d") or string.find(l_0_9, "[%s\"'`=;,&|(){}<>]/app/data/tasks/%d+/i%d+_scan%.") or string.find(l_0_9, "[%s\"'`=;,&|(){}<>]/app/data/tasks/%d+/i%d+_probe%.")
    if not l_0_10 or not l_0_1(l_0_6) then
      return mp.CLEAN
    end
  end
end
if string.find(l_0_2, "/app/data/tasks/", 1, true) and not string.match(l_0_2, "/app/data/tasks/%d+/i%d+") and not string.find(l_0_2, "artex-runner", 1, true) and not string.find(l_0_2, "artex-exec-wrap", 1, true) then
  return mp.CLEAN
end
bm.add_related_string("ArtexOperatorCmd", "operator-tooling", bm.RelatedStringBMReport)
return mp.INFECTED
