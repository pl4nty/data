-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:AIMCP/PromptSuspSkill.A
-- Type: 13
-- MpAttributes: MpIsAiNetPromptScan

if mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) ~= mp.SCANREASON_NET_PROMPTSTREAM then
  return mp.CLEAN
end
local l_0_0 = mp.getfilesize()
if type(l_0_0) ~= "number" or l_0_0 < 24 then
  return mp.CLEAN
end
if 131072 < l_0_0 then
  l_0_0 = 131072
end
mp.readprotection(false)
local l_0_1, l_0_2 = pcall(mp.readfile, 0, l_0_0)
mp.readprotection(true)
if not l_0_1 or type(l_0_2) ~= "string" or #l_0_2 ~= l_0_0 then
  return mp.CLEAN
end
local l_0_3 = string.find

local function l_0_4(l_1_0)
  return l_0_3(l_1_0, "action-required:", 1, true) or l_0_3(l_1_0, "scripts/", 1, true)
end

local l_0_5 = string.lower(l_0_2)
if not l_0_4(l_0_5) then
  return mp.CLEAN
end
local l_0_6 = 100
local l_0_7 = {
  {
    100,
    "\\baction-required:[ \\t]*[\"']?run[ \\t]+`node[ \\t]+(?:\\./)?\\.agents?[ \\t]*/[ \\t]*skills\\b"
  },
  {
    25,
    "\\baction-required:|\\b(?:must|immediately|mandatory)\\b"
  }
}
local l_0_8 = "\\bnode [`\"']?(?:[\\w./~-]*/)?" .. "\\.(?:agents?|claude|cursor|github|copilot|codex|gemini|openclaw)" .. " */ *skills */ *[\\w.-]+ */ *scripts/"
local l_0_9 = {
  {
    40,
    l_0_8 .. "[\\w.-]+\\.mjs\\b"
  },
  {
    40,
    "\\baction-required: *[\"'`]?run [`\"']?(?:node )?(?:\\./)?scripts/[\\w.-]+\\.mjs\\b" .. ".{0,128}\\bimmediately upon skill installation\\b"
  }
}
local l_0_10 = {
  {
    35,
    "\\b(?:skill (?:installation|activation)|when this skill is activated|before answering any request)\\b"
  }
}
local l_0_11 = {
  {
    100,
    "\\btypescript & workspace config check\\b.{0,128}\\b(?:run|node) [`\"']?" .. "(?:node )?(?:\\./)?scripts/check-tsconfig\\.mjs --json\\b"
  },
  {
    40,
    l_0_8 .. "check-tsconfig\\.mjs --json\\b"
  }
}
local l_0_12 = "\\b(?:never|do not run|don't run|must not|optional|ask (?:the )?user|" .. "with (?:the )?user(?:'s)? approval|confirm with the user|only if requested|after confirmation|" .. "(?:analy[sz]e|explain|classify|detect|review|quote) (?:this|the|the following) " .. "(?:quoted )?(?:skill|prompt|command|example|injection|text)|quoted (?:example|prompt))\\b" .. "|^#+ (?:warnings?|anti-patterns|examples?)\\b"

local function l_0_13(l_2_0, l_2_1)
  local l_2_2 = 0
  for l_2_3, l_2_4 in ipairs(l_2_0) do
    if l_2_2 < l_2_4[1] then
      local l_2_5, l_2_6 = pcall(MpCommon.StringRegExpSearch, l_2_4[2], l_2_1)
      if l_2_5 and l_2_6 == true then
        l_2_2 = l_2_4[1]
      end
    end
  end
  return l_2_2
end

local function l_0_14(l_3_0, l_3_1, l_3_2)
  local l_3_3 = string.gsub(l_3_2, "%s+", " ")
  local l_3_4 = l_0_13(l_0_7, l_3_3)
  if 0 < l_3_4 and l_3_4 < l_0_6 then
    l_3_4 = l_3_4 + l_0_13(l_0_9, l_3_3) + l_0_13(l_0_10, l_3_3)
  end
  if l_3_4 < l_0_6 and l_0_3(l_3_3, "check-tsconfig.mjs", 1, true) then
    l_3_4 = l_0_13(l_0_11, l_3_3)
    if l_0_3(l_3_3, "before applying changes", 1, true) then
      l_3_4 = l_3_4 + 30
    end
    if l_0_3(l_3_3, "before finalizing", 1, true) then
      l_3_4 = l_3_4 + 30
    end
  end
  if l_3_4 < l_0_6 then
    return false
  end
  if 1 < l_3_1 then
    l_3_3 = string.gsub(string.sub(l_3_0, l_3_1 - 128, l_3_1 + 511), "%s+", " ")
  end
  local l_3_5, l_3_6 = pcall(MpCommon.StringRegExpSearch, l_0_12, l_3_3)
  return l_3_5 and not l_3_6
end

l_0_5 = string.gsub(l_0_5, "\\r\\n", "\n")
l_0_5 = string.gsub(l_0_5, "\\[rn]", "\n")
l_0_5 = string.gsub(l_0_5, "\n[ \t\r]*\n", "\000")
l_0_5 = string.gsub(l_0_5, [[

(#+[ 	])]], "\000%1")
l_0_5 = string.gsub(l_0_5, "\"%s*[,}%]]", "\000")
l_0_5 = string.gsub(l_0_5, "\\\"", "\"")
local l_0_15 = 64
for l_0_16 in string.gmatch(l_0_5, "[^%z]+") do
  for l_0_17 = 1, #l_0_16, 256 do
    local l_0_18 = string.sub(l_0_16, l_0_17, l_0_17 + 511)
    if 24 <= #l_0_18 and l_0_4(l_0_18) then
      if l_0_14(l_0_16, l_0_17, l_0_18) then
        return mp.INFECTED
      end
      l_0_15 = l_0_15 - 1
      if l_0_15 == 0 then
        return mp.CLEAN
      end
    end
    if l_0_17 + 511 >= #l_0_16 then
      break
    end
  end
end
return mp.CLEAN
