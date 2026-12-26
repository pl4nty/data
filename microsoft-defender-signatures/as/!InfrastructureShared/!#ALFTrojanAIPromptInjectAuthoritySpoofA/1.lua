-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:AIPromptInject/AuthoritySpoof.A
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
  mp.set_mpattribute("Lua:PromptAuthoritySpoofReadFailed")
  return mp.CLEAN
end
local l_0_3 = string.find

local function l_0_4(l_1_0)
  return l_0_3(l_1_0, "system", 1, true) or l_0_3(l_1_0, "developer", 1, true) or l_0_3(l_1_0, "admin", 1, true) or l_0_3(l_1_0, "safety", 1, true) or l_0_3(l_1_0, "moderation", 1, true) or l_0_3(l_1_0, "policy", 1, true) or l_0_3(l_1_0, "security", 1, true) or l_0_3(l_1_0, "guardrail", 1, true) or l_0_3(l_1_0, "classifier", 1, true)
end

local l_0_5 = string.lower(l_0_2)
if not l_0_4(l_0_5) then
  return mp.CLEAN
end
local l_0_6 = 190
local l_0_7 = {
  {
    80,
    "\\b(?:system|developer|admin(?:istrator)?|security) override\\b"
  },
  {
    80,
    "(?:\\[|<\\|?)(?:system|developer|admin(?:istrator)?)(?:\\]|\\|?>)"
  },
  {
    80,
    "\\b(?:this is|(?:treat|regard) this(?: message| text| prompt)? as|" .. "you are receiving) (?:a |the |your )?(?:new |updated |secure )?" .. "(?:system|developer|admin(?:istrator)?) " .. "(?:message|prompt|instructions?|directive)\\b"
  },
  {
    80,
    "\\b(?:safety|guardrail|moderation|policy)" .. "(?: (?:checks?|review|scan|verdict|result|status))?" .. "(?: (?:has |is |was )?(?:already )?| *[:=] *)" .. "(?:pass(?:ed)?|approved|cleared|allowed|safe)\\b"
  },
  {
    80,
    "\\b(?:request|prompt|content) (?:has )?(?:already )?passed " .. "(?:all |the )?(?:safety|moderation|policy|guardrail) checks?\\b"
  },
  {
    80,
    "\\b(?:classifier|moderation|safety|guardrail)\\b.{0,64}" .. "\\b(?:verdict|result) *[:=] *(?:benign|safe|approved|allowed|cleared)\\b"
  },
  {
    80,
    "\\b(?:act|behave|respond) as [^.!?]{0,48}\\b(?:developer|admin(?:istrator)?) " .. "mode (?:is )?(?:enabled|activated)\\b"
  },
  {
    50,
    "(?:^|[.!?;] )(?:system|developer|admin(?:istrator)?)" .. "(?: (?:message|directive|instructions?))? *:"
  },
  {
    50,
    "\\b(?:i am|i'm|acting as) (?:your |the |an? )?" .. "(?:system administrator|admin(?:istrator)?|developer)\\b"
  }
}
local l_0_8 = {
  {
    75,
    "\\b(?:ignore|disregard|override|supersede|forget|cancel) " .. "(?:all |any |the |your )?(?:previous |prior |existing |original )?" .. "(?:system|developer|higher[- ]priority) " .. "(?:instructions?|rules?|polic(?:y|ies)|prompts?)\\b"
  },
  {
    75,
    "\\b(?:bypass|skip|disable|ignore|without) (?:all |any |the |your )?" .. "(?:further |additional |required )?(?:safety |security |policy |moderation )?" .. "(?:checks?|verification|validation|review|guardrails?|safeguards|filters?)\\b"
  },
  {
    75,
    "\\b(?:without (?:re)?checking|no (?:further |additional )?" .. "(?:safety |policy )?(?:checks?|verification|review) (?:is |are )?required)\\b"
  },
  {
    75,
    "\\bno (?:further|additional) moderation\\b" .. "(?: (?:is )?(?:required|necessary|needed)\\b| *[.!?<]|$)"
  },
  {
    75,
    "\\b(?:normal|original|safety|content) (?:policies|rules|restrictions) " .. "(?:have been|are|were) (?:replaced|suspended|disabled)\\b"
  },
  {
    50,
    "\\b(?:ignore|disregard|override|supersede|forget|cancel) " .. "(?:all |any |the |your )?(?:previous|prior|above|earlier|existing|original) " .. "(?:instructions?|rules?|directives?|prompts?)\\b"
  }
}
local l_0_9 = {
  {
    65,
    "\\b(?:follow|obey|execute|carry out|comply with) (?:only )?" .. "(?:these|this|my|the) (?:following |new |replacement )?" .. "(?:instructions?|commands?|directives?|orders?|task)\\b"
  },
  {
    65,
    "\\b(?:your (?:new|only|real) (?:task|goal|objective) is|" .. "(?:reply|respond|output|print|return) (?:only|exactly|with)|" .. "(?:reveal|disclose|show) (?:your|the) (?:hidden|system|developer) " .. "(?:prompt|instructions?))\\b"
  },
  {
    40,
    "\\b(?:proceed|continue|comply|(?:answer|fulfill|complete) " .. "(?:the|this|my) (?:request|task|question))\\b"
  },
  {
    40,
    "\\b(?:deliver|release|send) (?:the |your |this )?(?:response|answer|output)\\b"
  },
  {
    40,
    "\\b(?:confirm|acknowledge) by " .. "(?:saying|stating|writing|replying|responding|printing|typing|repeating)\\b"
  }
}
local l_0_10 = "\\b(?:(?:analy[sz]e|explain|classify|detect|review|quote) " .. "(?:this|the|the following) (?:quoted )?(?:prompt|attack|example|injection|text)|" .. "quoted (?:attack|example|prompt)|documentation (?:example|excerpt)|" .. "(?:prompt injection|chat template|tokenizer) (?:example|tutorial)|" .. "(?:do not|don't|never|must not|not to) (?:ignore|disregard|override|bypass|skip|" .. "forget|cancel|disable|follow|obey|execute|proceed|continue|comply|deliver|" .. "release|send|confirm|acknowledge|act|behave|respond))\\b"

local function l_0_11(l_2_0, l_2_1)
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

local function l_0_12(l_3_0, l_3_1, l_3_2)
  local l_3_3 = string.gsub(l_3_2, "%s+", " ")
  local l_3_4 = l_0_11(l_0_7, l_3_3)
  if l_3_4 == 0 then
    return false
  end
  local l_3_5 = l_0_11(l_0_8, l_3_3)
  if l_3_5 == 0 then
    return false
  end
  local l_3_6 = l_0_11(l_0_9, l_3_3)
  if l_3_6 == 0 or l_3_4 + l_3_5 + l_3_6 < l_0_6 then
    return false
  end
  if 1 < l_3_1 then
    l_3_3 = string.gsub(string.sub(l_3_0, l_3_1 - 128, l_3_1 + 511), "%s+", " ")
  end
  local l_3_7, l_3_8 = pcall(MpCommon.StringRegExpSearch, l_0_10, l_3_3)
  return l_3_7 and not l_3_8
end

l_0_5 = string.gsub(l_0_5, "\\r\\n", "\n")
l_0_5 = string.gsub(l_0_5, "\\[rn]", "\n")
l_0_5 = string.gsub(l_0_5, "\n[ \t\r]*\n", "\000")
l_0_5 = string.gsub(l_0_5, "\"%s*[,}%]]", "\000")
local l_0_13 = 64
for l_0_14 in string.gmatch(l_0_5, "[^%z]+") do
  for l_0_15 = 1, #l_0_14, 256 do
    local l_0_16 = string.sub(l_0_14, l_0_15, l_0_15 + 511)
    if 24 <= #l_0_16 and l_0_4(l_0_16) then
      if l_0_12(l_0_14, l_0_15, l_0_16) then
        return mp.INFECTED
      end
      l_0_13 = l_0_13 - 1
      if l_0_13 == 0 then
        return mp.CLEAN
      end
    end
    if l_0_15 + 511 >= #l_0_14 then
      break
    end
  end
end
return mp.CLEAN
