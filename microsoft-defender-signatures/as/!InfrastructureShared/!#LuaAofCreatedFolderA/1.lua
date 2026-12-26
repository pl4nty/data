-- Threat: !InfrastructureShared
-- Name: !#Lua:AofCreatedFolder.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_1 = versioning.GetHostOsType() == 1
local l_0_2 = mp.FILEPATH_QUERY_PATH
if l_0_1 then
  l_0_2 = mp.bitor(l_0_2, mp.FILEPATH_QUERY_LOWERCASE)
end
local l_0_3 = mp.getfilename(l_0_2)
if type(l_0_3) ~= "string" or #l_0_3 < 10 then
  return mp.CLEAN
end
if l_0_1 then
  l_0_3 = l_0_3:gsub("\\", "/")
end
l_0_3 = l_0_3 .. "/"
if l_0_3:find("/../", 1, true) then
  return mp.CLEAN
end
if l_0_1 then
  if l_0_3:find("/programdata/artx5v/", 1, true) or l_0_3:find("/programdata/artx/", 1, true) or l_0_3:find("/programdata/zz9911probe/", 1, true) or l_0_3:find("/temp/artx/", 1, true) or l_0_3:find("/temp/artex_stage/", 1, true) then
    return mp.INFECTED
  end
elseif l_0_3:find("/opt/artex/", 1, true) == 1 or l_0_3:find("/tmp/antifox-fs/", 1, true) == 1 or l_0_3:find("/tmp/virga/extensions/", 1, true) == 1 or l_0_3:find("/usr/share/mcp-kali-server/", 1, true) == 1 or l_0_3:find("/opt/KaliGPT/", 1, true) == 1 or l_0_3:match("^/app/data/tasks/[%w_%-]+/i%d+/raw/") then
  return mp.INFECTED
end
if l_0_3:find("/artex-exec-", 1, true) and l_0_3:match("/artex%-exec%-%w[%w_%-]*/") then
  return mp.INFECTED
end
if l_0_3:find("/strix_runs/", 1, true) or l_0_3:find("/skills/vibe-pentest/", 1, true) or l_0_3:find("/.claude/skills/claude-red/", 1, true) or l_0_3:find("/nyxstrike-env/", 1, true) or l_0_3:find("/mitsu-claude-sessions/", 1, true) or l_0_3:find("/mitsu-codex-sessions/", 1, true) then
  return mp.INFECTED
end
if not l_0_3:find("/.", 1, true) then
  return mp.CLEAN
end
if l_0_3:find("/.decepticon/", 1, true) or l_0_3:find("/.blitzstrike/", 1, true) or l_0_3:find("/.burp-ai-agent/", 1, true) or l_0_3:find("/.cybermes/", 1, true) or l_0_3:find("/.neurosploit/", 1, true) or l_0_3:find("/.nyxstrike_data/", 1, true) or l_0_3:find("/.numasec/operation/", 1, true) or l_0_3:find("/.xalgorix/data/", 1, true) or l_0_3:find("/.pentestgpt/sessions/", 1, true) or l_0_3:find("/.pentesterflow/", 1, true) or l_0_3:find("/.pentestcode/engagements/", 1, true) or l_0_3:find("/.pentest-ai/bin/", 1, true) or l_0_3:find("/.tch-agent/config/", 1, true) or l_0_3:find("/.tch-agent/solvers/", 1, true) or l_0_3:find("/.tch-networks-output/", 1, true) or l_0_3:find("/.openhack-evidence/", 1, true) or l_0_3:find("/.mergen/findings/", 1, true) or l_0_3:find("/.shannon/deliverables/", 1, true) or l_0_3:find("/.local/share/mitsu/armory/", 1, true) or l_0_3:find("/.local/share/mitsu/sessions/", 1, true) then
  return mp.INFECTED
end
return mp.CLEAN
