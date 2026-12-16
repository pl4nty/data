-- Threat: !InfrastructureShared
-- Name: b07863327a45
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

local function l_0_2(l_1_0)
  if l_1_0 == nil or l_1_0.VA == nil then
    return nil
  end
  local l_1_1 = l_1_0.match_offsets_ex and l_1_0.match_offsets_ex[1] or nil
  if l_1_1 == nil or l_1_1.offset == nil or l_1_1.size ~= 152 then
    return nil
  end
  local l_1_2 = mp.ReadProcMem(l_1_0.VA + l_1_1.offset, l_1_1.size)
  if l_1_2 == nil or #l_1_2 ~= 152 then
    return nil
  end
  local l_1_3 = {}
  for l_1_4 = 1, #l_1_2, 2 do
    local l_1_5, l_1_6 = l_1_2:byte(l_1_4, l_1_4 + 1)
    if l_1_5 == nil or l_1_6 ~= 0 then
      return nil
    end
    l_1_3[#l_1_3 + 1] = string.char(l_1_5)
  end
  local l_1_7 = table.concat(l_1_3)
  if #l_1_7 ~= 76 or not l_1_7:match("^%x+$") then
    return nil
  end
  return string.lower(l_1_7:sub(1, 64))
end

local function l_0_3(l_2_0)
  if l_2_0 == nil or l_2_0.VA == nil then
    return nil
  end
  local l_2_1
  for l_2_2, l_2_3 in ipairs(l_2_0.match_offsets_ex or {}) do
    if l_2_3.size == 76 and l_2_3.offset == -80 then
      l_2_1 = l_2_3
      break
    end
  end
  if l_2_1 == nil then
    return nil
  end
  local l_2_4 = l_2_0.VA + l_2_1.offset
  local l_2_5 = mp.ReadProcMem(l_2_4, l_2_1.size)
  if l_2_5 == nil then
    return nil
  end
  local l_2_6 = string.lower(tostring(l_2_5))
  if #l_2_6 ~= 76 or not l_2_6:match("^[a-f0-9]+$") then
    return nil
  end
  local l_2_7 = mp.ReadProcMem(l_2_4 + 116, 38)
  if l_2_7 == nil then
    return nil
  end
  l_2_7 = tostring(l_2_7)
  local l_2_8 = l_2_6:gsub("%x%x", function(l_3_0)
    return string.char(tonumber(l_3_0, 16))
  end)
  if #l_2_7 ~= 38 or l_2_7 ~= l_2_8 then
    return nil
  end
  
  local function l_2_9(l_4_0, l_4_1)
    local l_4_2 = 0
    local l_4_3 = 1
    for l_4_4 = 1, 8 do
      local l_4_5 = l_4_0 % 2
      local l_4_6 = l_4_1 % 2
      if l_4_5 ~= l_4_6 then
        l_4_2 = l_4_2 + l_4_3
      end
      l_4_0 = (l_4_0 - l_4_5) / 2
      l_4_1 = (l_4_1 - l_4_6) / 2
      l_4_3 = l_4_3 * 2
    end
    return l_4_2
  end
  
  local l_2_10 = 0
  local l_2_11 = 0
  for l_2_12 = 1, 36, 2 do
    l_2_10 = l_2_9(l_2_10, l_2_7:byte(l_2_12))
    l_2_11 = l_2_9(l_2_11, l_2_7:byte(l_2_12 + 1))
  end
  if l_2_10 ~= l_2_7:byte(37) or l_2_11 ~= l_2_7:byte(38) then
    return nil
  end
  return (l_2_6:sub(1, 64))
end

local l_0_4 = {}

local function l_0_5(l_5_0)
  if l_5_0 == nil or l_0_4[l_5_0] then
    return
  end
  l_0_4[l_5_0] = true
  local l_5_1 = crypto.Sha256Buffer(l_5_0, 0, #l_5_0)
  if l_5_1 == nil or #l_5_1 ~= 64 then
    return
  end
  l_5_1 = string.lower(l_5_1)
  if not l_5_1:match("^%x+$") then
    return
  end
  local l_5_2 = l_5_1:sub(-6)
  local l_5_3 = l_5_1:sub(1, 6)
  local l_5_4 = "https://abusecomm.invalid"
  local l_5_5 = l_5_4 .. "/bucket/mod24/v2/" .. l_5_2
  local l_5_6 = {
    SIG_CONTEXT = "HSTR",
    CONTEXT_SOURCE = "AbuseCommMain",
    COMM_TYPE = "Main",
    LOOKUP_PHASE = "MODULO_24_BUCKET_V2",
    BUCKET_HEX = l_5_2,
    TAG = "NOLOOKUP"
  }
  local l_5_7 = SafeGetUrlReputation({l_5_5}, l_5_6)
  if l_5_7 == nil or l_5_7.error ~= nil or l_5_7.urls == nil then
    return
  end
  local l_5_8 = l_5_7.urls[l_5_5]
  if l_5_8 == nil or l_5_8.context == nil then
    return
  end
  if l_5_8.context.action ~= "go" then
    return
  end
  local l_5_9 = l_5_8.context.checks
  if l_5_9 == nil or type(l_5_9) ~= "string" then
    return
  end
  local l_5_10 = explode(l_5_9, ",")
  if l_5_10 == nil then
    return
  end
  local l_5_11 = false
  for l_5_12, l_5_13 in ipairs(l_5_10) do
    if string.lower(l_5_13):match("^%s*(.-)%s*$") == l_5_3 then
      l_5_11 = true
      break
    end
  end
  if not l_5_11 then
    return
  end
  local l_5_14 = l_5_4 .. "/sha256/v5/" .. l_5_1
  local l_5_15 = {
    SIG_CONTEXT = "HSTR",
    CONTEXT_SOURCE = "AbuseCommMain",
    COMM_TYPE = "Main",
    LOOKUP_PHASE = "SHA256_V5",
    EXACT_SHA256 = l_5_1,
    BUCKET_HEX = l_5_2,
    TAG = "NOLOOKUP"
  }
  SafeGetUrlReputation({l_5_14}, l_5_15)
end

l_0_5(l_0_2(l_0_1[1]))
l_0_5(l_0_3(l_0_1[2]))
return mp.CLEAN
