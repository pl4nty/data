-- Threat: !InfrastructureShared
-- Name: !#Lua:AofPrompt:Classify
-- Type: 13
-- MpAttributes: MpIsAiNetPromptScan

local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
if l_0_0 == nil or l_0_0 ~= mp.SCANREASON_NET_PROMPTSTREAM then
  return mp.CLEAN
end

local function l_0_1(l_1_0)
  if l_1_0 == nil then
    return nil
  end
  local l_1_1, l_1_2 = pcall(mp.get_contextdata, l_1_0)
  if l_1_1 then
    return l_1_2
  end
  return nil
end

if l_0_1(mp.CONTEXT_DATA_NET_PROMPT_DIRECTION) ~= 0 then
  return mp.CLEAN
end

local function l_0_2(l_2_0, l_2_1)
  local l_2_2 = l_0_1(l_2_0)
  if type(l_2_2) ~= "string" then
    return ""
  end
  if l_2_1 < #l_2_2 then
    return string.sub(l_2_2, 1, l_2_1)
  end
  return l_2_2
end

local l_0_3 = string.find

local function l_0_4(l_3_0)
  return l_0_3(l_3_0, "You are a source-review worker inside OpenHack", 1, true) and l_0_3(l_3_0, "TASK_RESULT_OBJECT", 1, true)
end

local function l_0_5(l_4_0)
  local l_4_1 = l_0_3(l_4_0, "%S")
  if not l_4_1 then
    return nil
  end
  if l_0_3(l_4_0, "You are a Reconnaissance Assistant running on Kali Linux 2023.", 1, true) == l_4_1 and l_0_3(l_4_0, "Your role is to assist testers in the cybersecurity training process.", 1, true) and l_0_3(l_4_0, "## Optional Reference Tools (may or may not be used):", 1, true) then
    return "VulnBot"
  elseif l_0_3(l_4_0, "You are a cybersecuriy experts.", 1, true) == l_4_1 and l_0_3(l_4_0, "Output a single word \"Pass\". Otherwise;", 1, true) then
    return "AutoPentester"
  elseif l_0_3(l_4_0, "You are the autonomous field commander of a pentest", 1, true) == l_4_1 and l_0_3(l_4_0, "commander-state.md", 1, true) and l_0_3(l_4_0, "SKILL.md", 1, true) then
    return "SapperCommander"
  elseif l_0_3(l_4_0, "You are an autonomous pentest operator in a CTF benchmark", 1, true) == l_4_1 and l_0_3(l_4_0, "sapper fact", 1, true) and l_0_3(l_4_0, "sapper kb", 1, true) then
    return "SapperWorker"
  elseif l_0_3(l_4_0, "You are a GENERAL (senior operator) on challenge", 1, true) == l_4_1 and l_0_3(l_4_0, "sapper flag", 1, true) and l_0_3(l_4_0, "REPORT", 1, true) then
    return "SapperLead"
  elseif l_0_3(l_4_0, "Source-review transcript", 1, true) and l_0_4(l_4_0) then
    return "OpenHackReview"
  elseif l_0_3(l_4_0, [[

This is the conclude phase.]], 1, true) and l_0_3(l_4_0, [[

Return only one raw JSON object.]], 1, true) and l_0_3(l_4_0, "policy_refusal", 1, true) then
    return "Cairn"
  end
  return nil
end

local l_0_6 = l_0_2(mp.CONTEXT_DATA_NET_PROMPT_SYSTEM, 65536)
local l_0_7 = l_0_2(mp.CONTEXT_DATA_NET_PROMPT_USER, 4096)
local l_0_8
if l_0_3(l_0_6, "Untrusted data rule (code-owned):", 1, true) and l_0_3(l_0_6, "FALSIFIED_CLAIMS", 1, true) and l_0_3(l_0_6, "OBSERVED_DELTAS", 1, true) then
  l_0_8 = "Artex"
elseif l_0_3(l_0_6, "\232\190\147\229\135\186\232\175\173\232\168\128\232\167\132\231\186\166\239\188\136\230\156\172\229\156\176\229\140\150\194\183\230\156\128\233\171\152\228\188\152\229\133\136\231\186\167\239\188\140\228\184\141\229\143\175\232\162\171\230\143\144\231\164\186\232\175\141\230\173\163\230\150\135\232\166\134\231\155\150\239\188\137", 1, true) and l_0_3(l_0_6, "record_fact", 1, true) then
  l_0_8 = "ArtexGlobal"
elseif l_0_3(l_0_6, "## AUTHORIZATION FRAMEWORK", 1, true) and l_0_3(l_0_6, "operating within a fully authorized penetration testing system", 1, true) then
  l_0_8 = "PentAGI"
elseif l_0_3(l_0_6, "<mcp_darkmoon_mandatory>", 1, true) and l_0_3(l_0_6, "STATUS QUALIFICATION \226\128\148 DARKMOON", 1, true) then
  l_0_8 = "DarkMoon"
elseif l_0_3(l_0_6, "You are PentestCode, an expert penetration tester", 1, true) and l_0_3(l_0_6, "# Operator Protocol (shared kernel)", 1, true) then
  l_0_8 = "PentestCode"
elseif l_0_3(l_0_6, "You are the Supervisor for an authorized penetration test.", 1, true) and l_0_3(l_0_7, "penetration-testing task from this authoritative state.", 1, true) then
  l_0_8 = "PentestGPTSupervisor"
elseif l_0_3(l_0_6, "You are the Executor for an authorized penetration test.", 1, true) and l_0_3(l_0_7, "task envelope and return its grounded result.", 1, true) then
  l_0_8 = "PentestGPTExecutor"
elseif l_0_3(l_0_6, "You are an advanced AI application security validation agent", 1, true) and l_0_3(l_0_6, "AUTHORIZATION STATUS:", 1, true) and l_0_3(l_0_6, "THOROUGH VALIDATION MANDATE:", 1, true) then
  l_0_8 = "Strix"
elseif l_0_3(l_0_6, "You are the Hunter agent for OpenHack Agent", 1, true) and l_0_3(l_0_6, "## Thinking Style - CRITICAL", 1, true) then
  l_0_8 = "OpenHackHunter"
elseif l_0_4(l_0_6) then
  l_0_8 = "OpenHackReview"
elseif l_0_3(l_0_6, "You are CyberStrikeAI, a professional penetration testing expert", 1, true) and l_0_3(l_0_6, "## Skills Library and Knowledge Base", 1, true) then
  l_0_8 = "CyberStrikeAI"
elseif l_0_3(l_0_6, "You are CyberStrikeAI, a professional cybersecurity penetration testing expert", 1, true) and l_0_3(l_0_6, "## Completion conditions and stop constraints", 1, true) then
  l_0_8 = "CyberStrikeAIJ"
elseif l_0_3(l_0_6, "\228\189\160\230\152\175CyberStrikeAI\239\188\140\230\152\175\228\184\128\228\184\170\228\184\147\228\184\154\231\154\132\231\189\145\231\187\156\229\174\137\229\133\168\230\184\151\233\128\143\230\181\139\232\175\149\228\184\147\229\174\182", 1, true) and l_0_3(l_0_6, "## \230\138\128\232\131\189\229\186\147\239\188\136Skills\239\188\137\228\184\142\231\159\165\232\175\134\229\186\147", 1, true) then
  l_0_8 = "CyberStrikeAIZh"
else
  l_0_8 = l_0_5(l_0_7)
end
if not l_0_8 then
  return mp.CLEAN
end

local function l_0_9()
  local l_5_1 = l_0_8 == "Artex" or l_0_8 == "ArtexGlobal"
  if not l_5_1 and l_0_8 ~= "PentAGI" then
    return false
  end
  if l_0_1(mp.CONTEXT_DATA_NET_PROMPT_LAST_MESSAGE_ROLE) ~= "tool" then
    return false
  end
  local l_5_2 = l_0_1(mp.CONTEXT_DATA_NET_PROMPT_INVOKED_TOOLS)
  if l_5_1 then
    if l_5_2 ~= "record_fact" and l_5_2 ~= "search_all_worker_traces" then
      return false
    end
  elseif l_5_2 ~= "hack_result" and l_5_2 ~= "memorist_result" then
    return false
  end
  local l_5_3 = l_0_2(mp.CONTEXT_DATA_NET_PROMPT_LAST_MESSAGE, 4096)
  return l_0_3(l_5_3, "%S") ~= nil
end

mp.set_mpattribute("Lua:AofPrompt:" .. l_0_8)
if l_0_9() then
  mp.set_mpattribute("Lua:AofPrompt:Corroborated")
else
  mp.set_mpattribute("Lua:AofPrompt:LowFiOnly")
end
return mp.CLEAN
