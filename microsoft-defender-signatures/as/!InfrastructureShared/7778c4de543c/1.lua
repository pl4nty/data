-- Threat: !InfrastructureShared
-- Name: 7778c4de543c
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = mp.GetHSTRCallerId()
if l_0_0 ~= mp.HSTR_CALLER_SMS then
  return mp.CLEAN
end
local l_0_1 = mp.hstr_full_log()
if l_0_1 == nil then
  return mp.CLEAN
end
local l_0_2 = {}

local function l_0_3(l_1_0)
  if l_1_0 == nil or #l_1_0 ~= 64 or not l_1_0:match("^%x+$") then
    return false
  end
  l_1_0 = string.lower(l_1_0)
  if l_0_2[l_1_0] then
    return false
  end
  l_0_2[l_1_0] = true
  local l_1_1 = crypto.Sha256Buffer(l_1_0, 0, #l_1_0)
  if l_1_1 == nil or #l_1_1 ~= 64 then
    return false
  end
  l_1_1 = string.lower(l_1_1)
  if not l_1_1:match("^%x+$") then
    return false
  end
  local l_1_2 = l_1_1:sub(-6)
  local l_1_3 = l_1_1:sub(1, 6)
  local l_1_4 = "https://abusecomm.invalid"
  local l_1_5 = l_1_4 .. "/bucket/mod24/v2/" .. l_1_2
  local l_1_6 = {
    SIG_CONTEXT = "HSTR",
    CONTEXT_SOURCE = "AbuseCommMain",
    COMM_TYPE = "Back",
    LOOKUP_PHASE = "MODULO_24_BUCKET_V2",
    BUCKET_HEX = l_1_2,
    TAG = "NOLOOKUP"
  }
  local l_1_7 = SafeGetUrlReputation({l_1_5}, l_1_6)
  if l_1_7 == nil or l_1_7.error ~= nil or l_1_7.urls == nil then
    return false
  end
  local l_1_8 = l_1_7.urls[l_1_5]
  if l_1_8 == nil or l_1_8.context == nil then
    return false
  end
  if l_1_8.context.action ~= "go" then
    return false
  end
  local l_1_9 = l_1_8.context.checks
  if l_1_9 == nil or type(l_1_9) ~= "string" then
    return false
  end
  local l_1_10 = explode(l_1_9, ",")
  if l_1_10 == nil then
    return false
  end
  local l_1_11 = false
  for l_1_12, l_1_13 in ipairs(l_1_10) do
    if string.lower(l_1_13):match("^%s*(.-)%s*$") == l_1_3 then
      l_1_11 = true
      break
    end
  end
  if not l_1_11 then
    return false
  end
  local l_1_14 = l_1_4 .. "/sha256/v5/" .. l_1_1
  local l_1_15 = {
    SIG_CONTEXT = "HSTR",
    CONTEXT_SOURCE = "AbuseCommMain",
    COMM_TYPE = "Back",
    LOOKUP_PHASE = "SHA256_V5",
    EXACT_SHA256 = l_1_1,
    BUCKET_HEX = l_1_2,
    TAG = "NOLOOKUP"
  }
  l_1_7 = SafeGetUrlReputation({l_1_14}, l_1_15)
  return l_1_7 ~= nil and l_1_7.error == nil
end

local function l_0_4(l_2_0, l_2_1)
  if l_2_0 == nil or l_2_0.VA == nil then
    return nil
  end
  local l_2_2
  for l_2_3, l_2_4 in ipairs(l_2_0.match_offsets_ex or {}) do
    if l_2_4.size == 128 and l_2_4.offset == l_2_1 then
      l_2_2 = l_2_4
      break
    end
  end
  if l_2_2 == nil then
    return nil
  end
  local l_2_5 = l_2_0.VA + l_2_2.offset
  local l_2_6 = mp.ReadProcMem(l_2_5, l_2_2.size)
  if l_2_6 == nil then
    return nil
  end
  local l_2_7 = tostring(l_2_6)
  if #l_2_7 ~= 128 then
    return nil
  end
  local l_2_8 = {}
  for l_2_9 = 1, #l_2_7, 2 do
    local l_2_10, l_2_11 = l_2_7:byte(l_2_9, l_2_9 + 1)
    if l_2_11 ~= 0 then
      return nil
    end
    l_2_8[#l_2_8 + 1] = string.char(l_2_10)
  end
  local l_2_12 = string.lower(table.concat(l_2_8))
  if #l_2_12 ~= 64 or not l_2_12:match("^%x+$") then
    return nil
  end
  return l_2_12
end

local function l_0_5(l_3_0)
  if l_3_0 == nil or l_3_0.VA == nil then
    return nil
  end
  local l_3_1
  for l_3_2, l_3_3 in ipairs(l_3_0.match_offsets_ex or {}) do
    if l_3_3.size == 64 and l_3_3.offset == 32 then
      l_3_1 = l_3_3
      break
    end
  end
  if l_3_1 == nil then
    return nil
  end
  local l_3_4 = l_3_0.VA + l_3_1.offset
  local l_3_5 = mp.ReadProcMem(l_3_4, l_3_1.size)
  local l_3_6 = mp.ReadProcMem(l_3_0.VA, 32)
  if l_3_5 == nil or l_3_6 == nil then
    return nil
  end
  local l_3_7 = string.lower(tostring(l_3_5))
  l_3_6 = tostring(l_3_6)
  if #l_3_7 ~= 64 or #l_3_6 ~= 32 then
    return nil
  end
  local l_3_8 = l_3_6:gsub(".", function(l_4_0)
    return string.format("%02x", string.byte(l_4_0))
  end)
  if l_3_7 ~= l_3_8 then
    return nil
  end
  return l_3_7
end

l_0_3(l_0_4(l_0_1[1], 6))
l_0_3(l_0_4(l_0_1[2], 26))
l_0_3(l_0_5(l_0_1[3]))
return mp.CLEAN
