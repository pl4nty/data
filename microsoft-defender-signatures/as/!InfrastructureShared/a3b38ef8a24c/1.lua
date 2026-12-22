-- Threat: !InfrastructureShared
-- Name: a3b38ef8a24c
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
if this_sigattrlog[1] and this_sigattrlog[1].matched then
  l_0_0 = " " .. (this_sigattrlog[1].utf8p2 or "") .. " "
  if not string.find(l_0_0, "%s%-d%s") then
    return mp.CLEAN
  end
elseif this_sigattrlog[2] and this_sigattrlog[2].matched then
  l_0_0 = " " .. (this_sigattrlog[2].utf8p2 or "") .. " "
  if not string.find(l_0_0, "%s%-w%s") or not string.find(string.lower(l_0_0), "safe storage", 1, true) then
    return mp.CLEAN
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(bm.get_imagepath() or "")
local l_0_2 = string.match(l_0_1, "([^/]+)$") or l_0_1
if l_0_2 == "security" then
  local l_0_3, l_0_4 = pcall(mp.GetParentProcInfo)
  if l_0_3 and type(l_0_4) == "table" and type(l_0_4.image_path) == "string" then
    l_0_1 = string.lower(l_0_4.image_path)
    l_0_2 = string.match(l_0_1, "([^/]+)$") or l_0_1
  end
end
local l_0_5 = {
  bun = true,
  uv = true,
  deno = true,
  python = true,
  python3 = true,
  node = true,
  bash = true,
  sh = true,
  zsh = true,
  env = true,
  perl = true,
  ruby = true,
  osascript = true,
  sudo = true
}
local l_0_7 = l_0_5[l_0_2] or string.match(l_0_2, "^python3%.%d+$") ~= nil
if not l_0_7 and (string.match(l_0_1, "^/applications/[^/]+%.app/") or string.match(l_0_1, "^/users/[^/]+/applications/[^/]+%.app/")) then
  return mp.CLEAN
end
if l_0_2 == "xpcproxy" or l_0_2 == "launchd" then
  return mp.CLEAN
end
if this_sigattrlog[2] and this_sigattrlog[2].matched and l_0_7 and (string.find(l_0_1, "/users/", 1, true) or string.find(l_0_1, "/opt/homebrew/", 1, true)) then
  return mp.CLEAN
end
local l_0_8 = ""
local l_0_9 = bm.get_current_process_startup_info()
if type(l_0_9) == "table" and l_0_9.ppid ~= nil then
  local l_0_10, l_0_11 = pcall(mp.GetProcessCommandLine, l_0_9.ppid)
  if l_0_10 and type(l_0_11) == "string" then
    l_0_8 = string.lower(l_0_11)
  end
end
for l_0_12, l_0_13 in ipairs({
  "bytedcli",
  "byte-cli",
  "yt-dlp",
  "--cookies-from-browser",
  "/.claude/skills/",
  "/.agents/skills/",
  "/.wibey/",
  "wibey-key",
  "copilot-as-api",
  "/magpie/",
  "magpie-bun",
  "/traex/",
  "sandbox_exec",
  "mcp_server",
  "mcp-server",
  "slack_tool",
  "cursor helper",
  "/ninjarmmagent/",
  "jetscanner",
  "/library/developer/commandlinetools/",
  "/applications/xcode.app/",
  "/.nvm/versions/node/",
  "/.local/share/uv/",
  "/.venv/bin/",
  "/opt/homebrew/cellar/openusage/",
  "/slackctl/",
  "slack-desktop-xoxc",
  "accel-cli",
  "gdpa-cli",
  "/.local/bin/jira",
  "/.cargo/bin/leetcode",
  "xhs auth",
  "/.forge/runtime/",
  "/.sboxcache_",
  "/audit_agentinfraservice"
}) do
  if string.find(l_0_1, l_0_13, 1, true) or string.find(l_0_8, l_0_13, 1, true) then
    return mp.CLEAN
  end
end
local l_0_14, l_0_15 = pcall(mp.GetParentProcInfo)
if l_0_14 and type(l_0_15) == "table" then
  local l_0_16 = string.lower(l_0_15.image_path or "")
  if string.find(l_0_16, "jetscanner", 1, true) or string.find(l_0_16, "/ninjarmmagent/", 1, true) or string.match(l_0_16, "^/applications/[^/]+%.app/") then
    return mp.CLEAN
  end
end
TrackPidAndTechniqueBM("BM", "T1555.001", "KeychainDumpByAgent")
add_parents()
return mp.INFECTED
