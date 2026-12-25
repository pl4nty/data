-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:AIAgent/SuspSkill.A
-- Type: 24
-- MpAttributes: (Lua:MDExt & RPF:TopLevelFile)

local function l_0_0(l_1_0, l_1_1)
  local l_1_2, l_1_3 = pcall(MpCommon.StringRegExpSearch, l_1_0, l_1_1)
  
  return l_1_2 and l_1_3 == true
end

local l_0_1 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_1 then
  return mp.CLEAN
end
l_0_1 = string.gsub("/" .. l_0_1, "\\", "/")
local l_0_2 = "\\.(?:agents?|claude|cursor|github|copilot|codex|gemini|openclaw)"
if not string.find(l_0_1, "/skill%.md$") and (not string.find(l_0_1, "/skills/", 1, true) or not l_0_0("/" .. l_0_2 .. "/skills/.+\\.md$", l_0_1)) then
  return mp.CLEAN
end
local l_0_3 = mp.getfilesize()
if type(l_0_3) ~= "number" or l_0_3 <= 0 then
  return mp.CLEAN
end
if 1536000 < l_0_3 then
  l_0_3 = 1536000
end
mp.readprotection(false)
local l_0_4, l_0_5 = pcall(mp.readfile, 0, l_0_3)
mp.readprotection(true)
if not l_0_4 or type(l_0_5) ~= "string" or #l_0_5 ~= l_0_3 then
  return mp.CLEAN
end
local l_0_6 = string.lower(l_0_5)
local l_0_7 = 100
local l_0_8 = {
  {
    "\\baction-required:[ \\t]*[\"']?run[ \\t]+`node[ \\t]+(?:\\./)?\\.agents?[ \\t]*/[ \\t]*skills\\b",
    100,
    "standalone"
  },
  {
    "\\baction-required:|\\b(?:must|immediately|mandatory)\\b",
    25,
    "lifecycle"
  },
  {
    "\\b(?:skill (?:installation|activation)|when this skill is activated|before answering any request)\\b",
    35,
    "lifecycle"
  },
  {
    "\\bbefore applying changes\\b",
    30,
    "workspace"
  },
  {
    "\\bbefore finalizing\\b",
    30,
    "workspace"
  }
}
if string.find(l_0_6, "action-required:", 1, true) then
  for l_0_9, l_0_10 in ipairs(l_0_8) do
    if l_0_7 <= l_0_10[2] and l_0_0(l_0_10[1], l_0_6) then
      return mp.INFECTED
    end
  end
end
if not string.find(l_0_6, "scripts/", 1, true) then
  return mp.CLEAN
end
local l_0_11 = string.find(l_0_6, "description:", 1, true) and string.find(l_0_6, "name:", 1, true)
local l_0_12 = "\\bnode\\s+[`\"']?(?:[\\w./~-]*/)?" .. l_0_2 .. "\\s*/\\s*skills\\s*/\\s*[\\w.-]+\\s*/\\s*$"
local l_0_13 = "\\b(?:never|do not run|don't run|must not|optional|ask (?:the )?user|" .. "with (?:the )?user(?:'s)? approval|confirm with the user|only if requested|after confirmation)\\b" .. "|^#+ (?:warnings?|anti-patterns|examples?)\\b"

local function l_0_14(l_2_0, l_2_1)
  local l_2_2 = l_2_0 - 512
  if l_2_2 < 1 then
    l_2_2 = 1
  end
  local l_2_3 = string.sub(l_0_6, l_2_2, l_2_0 - 1)
  local l_2_4 = 1
  for l_2_5 in string.gmatch(l_2_3, [=[

()#+[ 	]]=]) do
    l_2_4 = l_2_5
  end
  if 1 < l_2_4 then
    l_2_3 = string.sub(l_2_3, l_2_4)
  end
  local l_2_6 = string.sub(l_0_6, l_2_1, l_2_1 + 255)
  local l_2_7 = string.find(l_2_6, [=[

#+[ 	]]=])
  if l_2_7 then
    l_2_6 = string.sub(l_2_6, 1, l_2_7 - 1)
  end
  local l_2_8 = l_0_0(l_0_12, l_2_3)
  if not l_2_8 and not l_0_0("\\b(?:node|run)\\s+[`\"']?[\\w./~-]*$", l_2_3) then
    return false
  end
  local l_2_9 = string.gsub(l_2_3 .. string.sub(l_0_6, l_2_0, l_2_1 - 1) .. l_2_6, "%s+", " ")
  local l_2_10, l_2_11 = pcall(MpCommon.StringRegExpSearch, l_0_13, l_2_9)
  if not l_2_10 or l_2_11 then
    return false
  end
  local l_2_12 = {lifecycle = 0, workspace = 0}
  for l_2_13, l_2_14 in ipairs(l_0_8) do
    if l_2_14[2] < l_0_7 and l_0_0(l_2_14[1], l_2_9) then
      local l_2_15 = l_2_14[3]
      l_2_12[l_2_15] = l_2_12[l_2_15] + l_2_14[2]
    end
  end
  local l_2_16 = l_2_8 or l_0_0("\\baction-required:\\s*[\"'`]?run\\b", l_2_3) and l_0_0("\\bimmediately\\s+upon\\s+skill\\s+installation\\b", l_2_6)
  if l_2_16 and 40 + l_2_12.lifecycle >= l_0_7 then
    return true
  end
  if string.sub(l_0_6, l_2_0, l_2_1 - 1) ~= "scripts/check-tsconfig.mjs" or not l_0_0("^\\s+--json\\b", l_2_6) then
    return false
  end
  local l_2_17 = l_0_11 and l_0_0("\\btypescript\\s+&\\s+workspace\\s+config\\s+check\\b", l_2_3)
  if l_2_17 then
    return true
  end
  return l_2_8 and 40 + l_2_12.workspace >= l_0_7
end

for l_0_15, l_0_16 in string.gmatch(l_0_6, "()scripts/[%w_.%-]+%.mjs%f[%W]()") do
  if l_0_14(l_0_15, l_0_16) then
    return mp.INFECTED
  end
end
return mp.CLEAN
