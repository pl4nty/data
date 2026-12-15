-- Threat: !InfrastructureShared
-- Name: dfd75bd327c0
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: local variables were not recovered, registers are shown instead

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = mp
L0_1 = L0_1.hstr_full_log
L0_1 = L0_1()
L1_1 = type
L2_1 = L0_1
L1_1 = L1_1(L2_1)
if L1_1 ~= "table" then
  L1_1 = mp
  L1_1 = L1_1.CLEAN
  return L1_1
end
L1_1 = L0_1[1]
L1_1 = L1_1.matched
if L1_1 then
  L1_1 = L0_1[2]
  L1_1 = L1_1.matched
end
L2_1 = L0_1[3]
L2_1 = L2_1.matched
if not L2_1 then
  L2_1 = L0_1[4]
  L2_1 = L2_1.matched
  if not L2_1 then
    L2_1 = L0_1[5]
    L2_1 = L2_1.matched
    if not L2_1 then
      L2_1 = L0_1[6]
      L2_1 = L2_1.matched
      if not L2_1 then
        L2_1 = L0_1[7]
        L2_1 = L2_1.matched
        if not L2_1 then
          L2_1 = L0_1[8]
          L2_1 = L2_1.matched
        end
      end
    end
  end
end
if not L1_1 or not L2_1 then
  L3_1 = mp
  L3_1 = L3_1.CLEAN
  return L3_1
end
L3_1 = mp
L3_1 = L3_1.GetScannedPPID
L3_1 = L3_1()
L4_1 = type
L5_1 = L3_1
L4_1 = L4_1(L5_1)
if L4_1 ~= "string" or L3_1 == "" then
  L4_1 = mp
  L4_1 = L4_1.CLEAN
  return L4_1
end
L4_1 = mp
L4_1 = L4_1.GetProcessCommandLine
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L5_1 = type
L6_1 = L4_1
L5_1 = L5_1(L6_1)
if L5_1 == "string" and L4_1 ~= "" then
  L5_1 = #L4_1
  if not (32768 < L5_1) then
    goto lbl_77
  end
end
L5_1 = mp
L5_1 = L5_1.CLEAN
do return L5_1 end
::lbl_77::
L5_1 = string
L5_1 = L5_1.lower
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L4_1 = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = MpCommon
  L1_2 = L1_2.StringRegExpSearch
  L2_2 = "^\\s*([\\s\\S]*?)\\s*$"
  L3_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  return L2_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = string
  L1_2 = L1_2.sub
  L2_2 = A0_2
  L3_2 = 1
  L4_2 = 1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 == "\"" then
    L1_2 = string
    L1_2 = L1_2.sub
    L2_2 = A0_2
    L3_2 = 2
    L4_2 = -2
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    A0_2 = L1_2
  end
  L1_2 = #A0_2
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = string
    L5_2 = L5_2.sub
    L6_2 = A0_2
    L7_2 = L4_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 == "\\" then
      L5_2 = string
      L5_2 = L5_2.sub
      L6_2 = A0_2
      L7_2 = L4_2 + 1
      return L5_2(L6_2, L7_2)
    end
  end
  return A0_2
end

L7_1 = "powershell"
L8_1 = 1
L9_1 = 4
L10_1 = 1
for L11_1 = L8_1, L9_1, L10_1 do
  L12_1 = MpCommon
  L12_1 = L12_1.StringRegExpSearch
  L13_1 = "^\\s*(\"[^\"\\r\\n]+\"|[^\\s\"']+)\\s+([\\s\\S]*)$"
  L14_1 = L4_1
  L12_1, L13_1, L14_1 = L12_1(L13_1, L14_1)
  if not L12_1 then
    break
  end
  L15_1 = L6_1
  L16_1 = L13_1
  L15_1 = L15_1(L16_1)
  L13_1 = L15_1
  L15_1 = nil
  L16_1 = nil
  if L13_1 == "cmd" or L13_1 == "cmd.exe" then
    L7_1 = "cmd"
    L17_1 = MpCommon
    L17_1 = L17_1.StringRegExpSearch
    L18_1 = "^(?:(?:/[adqsu]|/[efv]:(?:on|off))\\s+)*[/][ck]\\s*([\\s\\S]+)$"
    L19_1 = L14_1
    L17_1, L18_1 = L17_1(L18_1, L19_1)
    L16_1 = L18_1
    L15_1 = L17_1
  elseif L13_1 == "powershell" or L13_1 == "powershell.exe" or L13_1 == "pwsh" or L13_1 == "pwsh.exe" then
    L7_1 = "powershell"
    L17_1 = MpCommon
    L17_1 = L17_1.StringRegExpSearch
    L18_1 = "^(?:-(?:nop(?:rofile)?|noni(?:nteractive)?|nol(?:ogo)?|noe(?:xit)?|sta|mta)\\s+|-(?:executionpolicy|ep|windowstyle|w)\\s+[a-z]+\\s+)*-(?:command|c)\\s+([\\s\\S]+)$"
    L19_1 = L14_1
    L17_1, L18_1 = L17_1(L18_1, L19_1)
    L16_1 = L18_1
    L15_1 = L17_1
  else
    break
  end
  if not L15_1 then
    L17_1 = mp
    L17_1 = L17_1.CLEAN
    return L17_1
  end
  L17_1 = L5_1
  L18_1 = L16_1
  L17_1 = L17_1(L18_1)
  L4_1 = L17_1
  L17_1 = string
  L17_1 = L17_1.sub
  L18_1 = L4_1
  L19_1 = 1
  L20_1 = 1
  L17_1 = L17_1(L18_1, L19_1, L20_1)
  if L17_1 == "\"" then
    L17_1 = string
    L17_1 = L17_1.sub
    L18_1 = L4_1
    L19_1 = -1
    L17_1 = L17_1(L18_1, L19_1)
    if L17_1 == "\"" then
      L17_1 = string
      L17_1 = L17_1.sub
      L18_1 = L4_1
      L19_1 = 2
      L20_1 = -2
      L17_1 = L17_1(L18_1, L19_1, L20_1)
      L4_1 = L17_1
    end
  end
end
L8_1 = {}
L9_1 = 1
L10_1 = 1
L11_1 = 0
L12_1 = nil
while true do
  L13_1 = #L4_1
  if not (L10_1 <= L13_1) then
    break
  end
  L13_1 = string
  L13_1 = L13_1.sub
  L14_1 = L4_1
  L15_1 = L10_1
  L16_1 = L10_1
  L13_1 = L13_1(L14_1, L15_1, L16_1)
  L14_1 = string
  L14_1 = L14_1.sub
  L15_1 = L4_1
  L16_1 = L10_1
  L17_1 = L10_1 + 1
  L14_1 = L14_1(L15_1, L16_1, L17_1)
  if L7_1 == "powershell" and L13_1 == "`" and L12_1 ~= "'" or L7_1 == "cmd" and L13_1 == "^" and L12_1 == nil then
    L10_1 = L10_1 + 1
  elseif L12_1 then
    if L13_1 == L12_1 then
      L12_1 = nil
    end
  elseif L7_1 == "powershell" and (L14_1 == "<#" or L14_1 == "@'" or L14_1 == "@\"") then
    L15_1 = mp
    L15_1 = L15_1.CLEAN
    return L15_1
  elseif L13_1 == "\"" or L7_1 == "powershell" and L13_1 == "'" then
    L12_1 = L13_1
  elseif L13_1 == "(" or L13_1 == "{" then
    L11_1 = L11_1 + 1
  elseif L13_1 == ")" or L13_1 == "}" then
    if L11_1 == 0 then
      L15_1 = mp
      L15_1 = L15_1.CLEAN
      return L15_1
    end
    L11_1 = L11_1 - 1
  elseif L7_1 == "powershell" and L13_1 == "#" then
    if L10_1 ~= 1 then
      L15_1 = MpCommon
      L15_1 = L15_1.StringRegExpSearch
      L16_1 = "\\s"
      L17_1 = string
      L17_1 = L17_1.sub
      L18_1 = L4_1
      L19_1 = L10_1 - 1
      L20_1 = L10_1 - 1
      L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1 = L17_1(L18_1, L19_1, L20_1)
      L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1)
      if not L15_1 then
        goto lbl_286
      end
    end
    if L11_1 ~= 0 then
      L15_1 = mp
      L15_1 = L15_1.CLEAN
      return L15_1
    end
    L15_1 = #L8_1
    L15_1 = L15_1 + 1
    L16_1 = string
    L16_1 = L16_1.sub
    L17_1 = L4_1
    L18_1 = L9_1
    L19_1 = L10_1 - 1
    L16_1 = L16_1(L17_1, L18_1, L19_1)
    L8_1[L15_1] = L16_1
    L15_1 = string
    L15_1 = L15_1.find
    L16_1 = L4_1
    L17_1 = "\n"
    L18_1 = L10_1
    L19_1 = true
    L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1)
    L10_1 = L15_1 or L10_1
    if not L15_1 then
      L10_1 = #L4_1
    end
    L9_1 = L10_1 + 1
  else
    ::lbl_286::
    if L11_1 == 0 and (L13_1 == "&" or L13_1 == "|" or L13_1 == "\r" or L13_1 == "\n" or L7_1 == "powershell" and L13_1 == ";") then
      L15_1 = #L8_1
      L15_1 = L15_1 + 1
      L16_1 = string
      L16_1 = L16_1.sub
      L17_1 = L4_1
      L18_1 = L9_1
      L19_1 = L10_1 - 1
      L16_1 = L16_1(L17_1, L18_1, L19_1)
      L8_1[L15_1] = L16_1
      L9_1 = L10_1 + 1
    end
  end
  L15_1 = #L8_1
  if 64 <= L15_1 then
    L15_1 = mp
    L15_1 = L15_1.CLEAN
    return L15_1
  end
  L10_1 = L10_1 + 1
end
if L12_1 or L11_1 ~= 0 then
  L13_1 = mp
  L13_1 = L13_1.CLEAN
  return L13_1
end
L13_1 = #L8_1
L13_1 = L13_1 + 1
L14_1 = string
L14_1 = L14_1.sub
L15_1 = L4_1
L16_1 = L9_1
L14_1 = L14_1(L15_1, L16_1)
L8_1[L13_1] = L14_1
L13_1 = {}

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2 = L1_2
  L1_2 = MpCommon
  L1_2 = L1_2.StringRegExpSearch
  L2_2 = "^\\$([a-z_][a-z0-9_]*)$"
  L3_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L13_1
    L3_2 = L3_2[L2_2]
    L3_2 = L3_2 == true
    return L3_2
  end
  L3_2 = string
  L3_2 = L3_2.sub
  L4_2 = A0_2
  L5_2 = 1
  L6_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 == "(" then
    L3_2 = string
    L3_2 = L3_2.sub
    L4_2 = A0_2
    L5_2 = -1
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 == ")" then
      L3_2 = L5_1
      L4_2 = string
      L4_2 = L4_2.sub
      L5_2 = A0_2
      L6_2 = 2
      L7_2 = -2
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2, L6_2, L7_2)
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      A0_2 = L3_2
    end
  end
  L3_2 = "\"[^\"`\\r\\n]*\"|'[^'\\r\\n]*'|\\$[a-z_][a-z0-9_]*|(?:hklm:?|hkey_local_machine)\\\\[^\\s\"'()+;&|]*"
  L4_2 = MpCommon
  L4_2 = L4_2.StringRegExpSearch
  L5_2 = "^(?:"
  L6_2 = L3_2
  L7_2 = ")(?:\\s*\\+\\s*(?:"
  L8_2 = L3_2
  L9_2 = "))*$"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = {}
  L5_2 = nil
  L6_2 = 1
  L7_2 = #A0_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = string
    L10_2 = L10_2.sub
    L11_2 = A0_2
    L12_2 = L9_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L5_2 then
      if L10_2 == L5_2 then
        L5_2 = nil
      else
        L11_2 = #L4_2
        L11_2 = L11_2 + 1
        L4_2[L11_2] = L10_2
      end
    elseif L10_2 == "'" or L10_2 == "\"" then
      L5_2 = L10_2
    elseif L10_2 ~= "+" and L10_2 ~= " " and L10_2 ~= "\t" then
      L11_2 = #L4_2
      L11_2 = L11_2 + 1
      L4_2[L11_2] = L10_2
    end
  end
  L6_2 = MpCommon
  L6_2 = L6_2.StringRegExpSearch
  L7_2 = "^(?:hklm:?|hkey_local_machine)\\\\software\\\\(?:wow6432node\\\\)?microsoft\\\\asp\\.net\\\\[^;|&\\r\\n]*\\\\autogenkeys(?:\\\\[^;|&\\r\\n]*)?$"
  L8_2 = table
  L8_2 = L8_2.concat
  L9_2 = L4_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L15_1 = "\"[^\"\\r\\n]*\"|'[^'\\r\\n]*'|[^\\s\"'();|&-][^\\s\"'();|&]*"
L16_1 = "(?:\\s+-(?:recurse|r|force|name)|\\s+-(?:erroraction|ea|depth|name|filter|include|exclude)\\s+(?:"
L17_1 = L15_1
L18_1 = "))*\\s*$"
L16_1 = L16_1 .. L17_1 .. L18_1
L17_1 = false
L18_1 = ipairs
L19_1 = L8_1
L18_1, L19_1, L20_1 = L18_1(L19_1)
for L21_1, L22_1 in L18_1, L19_1, L20_1 do
  L23_1 = MpCommon
  L23_1 = L23_1.StringRegExpSearch
  L24_1 = "^\\s*\\$([a-z_][a-z0-9_]*)\\s*=\\s*([\\s\\S]+)$"
  L25_1 = L22_1
  L23_1, L24_1, L25_1 = L23_1(L24_1, L25_1)
  if L7_1 == "powershell" and L23_1 then
    L26_1 = L14_1
    L27_1 = L25_1
    L26_1 = L26_1(L27_1)
    L13_1[L24_1] = L26_1
  else
    L26_1 = MpCommon
    L26_1 = L26_1.StringRegExpSearch
    L27_1 = "^\\s*(?:\"(?:[^\"\\r\\n]*\\\\)?reg(?:\\.exe)?\"|(?:[^\\s\"';&|]*\\\\)?reg(?:\\.exe)?)\\s+query\\s+(\"[^\"\\r\\n]*\"|[^\\s\"']+)(?:\\s+[\\s\\S]*)?$"
    L28_1 = L22_1
    L26_1, L27_1 = L26_1(L27_1, L28_1)
    if L26_1 then
      L28_1 = L14_1
      L29_1 = L27_1
      L28_1 = L28_1(L29_1)
      if L28_1 then
        L17_1 = true
        break
      end
    end
    L28_1 = MpCommon
    L28_1 = L28_1.StringRegExpSearch
    L29_1 = "^\\s*(?:get-childitem|get-itemproperty(?:value)?|gci|gp)\\s+(?:-(?:literalpath|path)\\s+)?(\\([^()\\r\\n]*\\)|\"[^\"\\r\\n]*\"|'[^'\\r\\n]*'|[^\\s\"'();|&]+)"
    L30_1 = L16_1
    L29_1 = L29_1 .. L30_1
    L30_1 = L22_1
    L28_1, L29_1 = L28_1(L29_1, L30_1)
    if L7_1 == "powershell" and L28_1 then
      L30_1 = L14_1
      L31_1 = L29_1
      L30_1 = L30_1(L31_1)
      if L30_1 then
        L17_1 = true
        break
      end
    end
    L30_1 = MpCommon
    L30_1 = L30_1.StringRegExpSearch
    L31_1 = "^\\s*$"
    L32_1 = L22_1
    L30_1 = L30_1(L31_1, L32_1)
    if not L30_1 then
      L30_1 = {}
      L13_1 = L30_1
    end
  end
end
if not L17_1 then
  L18_1 = mp
  L18_1 = L18_1.CLEAN
  return L18_1
end
L18_1 = IsProcNameInParentProcessTree
L19_1 = "cmdhstr"
L20_1 = "\\w3wp.exe"
L18_1 = L18_1(L19_1, L20_1)
if not L18_1 then
  L18_1 = mp
  L18_1 = L18_1.CLEAN
  return L18_1
end
L18_1 = mp
L18_1 = L18_1.INFECTED
return L18_1
