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
local l_0_3 = {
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
local l_0_5 = l_0_3[l_0_2] or string.match(l_0_2, "^python3%.%d+$") ~= nil
if not l_0_5 and (string.match(l_0_1, "^/applications/[^/]+%.app/") or string.match(l_0_1, "^/users/[^/]+/applications/[^/]+%.app/")) then
  return mp.CLEAN
end
if l_0_2 == "xpcproxy" or l_0_2 == "launchd" then
  return mp.CLEAN
end
local l_0_6 = ""
local l_0_7 = bm.get_current_process_startup_info()
if type(l_0_7) == "table" and l_0_7.ppid ~= nil then
  local l_0_8, l_0_9 = pcall(mp.GetProcessCommandLine, l_0_7.ppid)
  if l_0_8 and type(l_0_9) == "string" then
    l_0_6 = string.lower(l_0_9)
  end
end
for l_0_10, l_0_11 in ipairs({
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
  "jetscanner"
}) do
  if string.find(l_0_1, l_0_11, 1, true) or string.find(l_0_6, l_0_11, 1, true) then
    return mp.CLEAN
  end
end
local l_0_12, l_0_13 = pcall(mp.GetParentProcInfo)
if l_0_12 and type(l_0_13) == "table" then
  local l_0_14 = string.lower(l_0_13.image_path or "")
  if string.find(l_0_14, "jetscanner", 1, true) or string.find(l_0_14, "/ninjarmmagent/", 1, true) or string.match(l_0_14, "^/applications/[^/]+%.app/") then
    return mp.CLEAN
  end
end
TrackPidAndTechniqueBM("BM", "T1555.001", "KeychainDumpByAgent")
add_parents()
return mp.INFECTED
