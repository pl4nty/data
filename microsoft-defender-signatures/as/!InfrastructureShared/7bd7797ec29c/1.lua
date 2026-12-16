-- Threat: !InfrastructureShared
-- Name: 7bd7797ec29c
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.hstr_full_log()
if type(l_0_0) ~= "table" then
  return mp.CLEAN
end
if not (l_0_0[1].matched or l_0_0[2].matched) or (not l_0_0[3].matched or not l_0_0[4].matched) and not l_0_0[5].matched then
  return mp.CLEAN
end
local l_0_1 = mp.GetScannedPPID()
if type(l_0_1) ~= "string" or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = mp.GetProcessCommandLine(l_0_1)
if type(l_0_2) ~= "string" or l_0_2 == "" or 32768 < #l_0_2 then
  return mp.CLEAN
end
if not IsProcNameInParentProcessTree("cmdhstr", {"\\w3wp.exe"}, 2) then
  return mp.CLEAN
end
if l_0_0[5].matched then
  local l_0_3 = MpCommon.CommandLineToArgv(l_0_2)
  if type(l_0_3) ~= "table" then
    return mp.CLEAN
  end
  local l_0_4 = #l_0_3
  if 32 < l_0_4 then
    l_0_4 = 32
  end
  for l_0_5 = 2, l_0_4 do
    if type(l_0_3[l_0_5]) ~= "string" then
      return mp.CLEAN
    end
    local l_0_6 = string.lower(l_0_3[l_0_5])
    if l_0_6 == "-command" or l_0_6 == "-c" or l_0_6 == "-file" or l_0_6 == "-f" then
      break
    end
    if 4 <= #l_0_6 and string.sub("-encodedcommand", 1, #l_0_6) == l_0_6 then
      local l_0_7 = l_0_3[l_0_5 + 1]
      if type(l_0_7) ~= "string" or #l_0_7 == 0 or #l_0_7 % 4 ~= 0 or not string.match(l_0_7, "^[A-Za-z0-9+/]+=?=?$") then
        return mp.CLEAN
      end
      local l_0_8, l_0_9 = pcall(MpCommon.Base64Decode, l_0_7)
      if not l_0_8 or type(l_0_9) ~= "string" or #l_0_9 == 0 or #l_0_9 % 2 ~= 0 then
        return mp.CLEAN
      end
      local l_0_10, l_0_11 = pcall(mp.utf16to8, l_0_9)
      if not l_0_10 or type(l_0_11) ~= "string" or l_0_11 == "" or 32768 < #l_0_11 or string.find(l_0_11, "\000", 1, true) then
        return mp.CLEAN
      end
      l_0_2 = l_0_11
      break
    end
  end
end
l_0_2 = string.lower(l_0_2)

local function l_0_12(l_1_0)
  l_1_0 = string.match(l_1_0, "^%s*(.-)%s*$")
  if string.match(l_1_0, "^%$[%a_][%w_]*$") then
    return l_1_0
  end
  local l_1_1, l_1_2 = string.match(l_1_0, "^(['\"])([^'\"]+)%1$")
  if not l_1_2 or string.find(l_1_2, "[%$`\r\n]") then
    return nil
  end
  return l_1_2
end

local function l_0_13(l_2_0)
  local l_2_1 = string.match(l_2_0, "^start%-process%s+(.+)$")
  if l_2_1 then
    l_2_1 = string.gsub(l_2_1, "^%-filepath%s+", "", 1)
  else
    l_2_1 = string.match(l_2_0, "^&%s*(.+)$")
  end
  if not l_2_1 then
    return nil
  end
  local l_2_2, l_2_3 = string.match(l_2_1, "^(%$[%a_][%w_]*)(.*)$")
  if not l_2_2 then
    local l_2_4 = string.sub(l_2_1, 1, 1)
    if l_2_4 ~= "'" and l_2_4 ~= "\"" then
      return nil
    end
    local l_2_5 = string.find(l_2_1, l_2_4, 2, true)
    if not l_2_5 then
      return nil
    end
    l_2_2 = string.sub(l_2_1, 1, l_2_5)
    l_2_3 = string.sub(l_2_1, l_2_5 + 1)
  end
  if l_2_3 ~= "" and not string.match(l_2_3, "^[%s;]") then
    return nil
  end
  return l_0_12(l_2_2)
end

local function l_0_14(l_3_0, l_3_1)
  local l_3_2, l_3_3 = string.match(l_3_0, "^if%s*%((.-)%)%s*(%b{})")
  if not l_3_2 then
    return nil
  end
  local l_3_4 = string.match(l_3_2, "^%s*test%-path%s+(.-)%s*$")
  if l_3_4 and l_0_12(l_3_4) == l_3_1 then
    return l_0_13(string.sub(l_3_3, 2, -2))
  end
  local l_3_5, l_3_6 = string.match(l_3_2, "^%s*%(%s*test%-path%s+(.-)%s*%)%s*%-and%s*%(%(%s*get%-item%s+(.-)%s*%)%.length%s+%-gt%s+%d+%)%s*$")
  if l_3_5 and l_0_12(l_3_5) == l_3_1 and l_0_12(l_3_6) == l_3_1 then
    return l_0_13(string.sub(l_3_3, 2, -2))
  end
  return nil
end

local l_0_15 = false
local l_0_16 = 1
for l_0_17 = 1, 8 do
  local l_0_18, l_0_19 = string.find(l_0_2, ".downloadfile", l_0_16, true)
  if not l_0_18 then
    break
  end
  l_0_16 = l_0_19 + 1
  local l_0_20 = string.sub(l_0_2, l_0_16, l_0_16 + 1023)
  local l_0_21, l_0_22, l_0_23, l_0_24 = string.find(l_0_20, "^%s*%(%s*(['\"])https?://[^'\"%s]+%1%s*,%s*(.-)%s*%)%s*")
  if l_0_22 then
    local l_0_25 = l_0_12(l_0_24)
    local l_0_26 = string.sub(l_0_2, l_0_16 + l_0_22)
    local l_0_27 = string.match(l_0_26, "^;%s*(.+)$")
    local l_0_28 = l_0_27 and l_0_13(l_0_27)
    if l_0_25 and l_0_27 and not l_0_28 then
      l_0_28 = l_0_14(l_0_27, l_0_25)
    end
    local l_0_29 = l_0_18 - 1024
    if l_0_29 < 1 then
      l_0_29 = 1
    end
    if l_0_25 and not l_0_28 and string.find(string.sub(l_0_2, l_0_29, l_0_18 - 1), "try%s*{") then
      local l_0_30 = string.match(l_0_26, "^}%s*catch%s*{%s*}%s*;%s*(.+)$")
      if l_0_30 then
        l_0_28 = l_0_14(l_0_30, l_0_25)
      end
    end
    if l_0_25 and l_0_25 == l_0_28 then
      l_0_15 = true
      break
    end
  end
end
if not l_0_15 then
  return mp.CLEAN
end
return mp.INFECTED
