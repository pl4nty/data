-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:JS/PolinRider.SC
-- Type: 13
-- MpAttributes: BRUTE:PaddedGlobalScript.A

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local function r0_0(p1_0)
  local r1_0, r1_1 = string.match(p1_0, "return%s+([%a_$][%w_$]*)%s*%.%s*join%s*%(([^()]*)%)")
  if r1_0 ~= nil and string.match(r1_1, "^%s*(['\"])%1%s*$") then
    local r1_2 = string.lower(string.gsub(p1_0, "%s+", ""))
    local r1_3 = string.find(r1_2, ".charat(", 1, true)
    if r1_3 == nil then
      return false
    end
    r1_2 = string.sub(r1_2, r1_3)
    if string.find(r1_2,
      "^%.charat%([%a_$][%w_$]*%);?};for%(var([%a_$][%w_$]*)=0;%1<[%a_$][%w_$]*;%1%+%+%){var") then
      local r1_4, r1_5, r1_6, r1_7 = string.find(r1_2,
        "var([%a_$][%w_$]*)=([%a_$][%w_$]*)%[([%a_$][%w_$]*)%];%2%[%3%]=%2%[([%a_$][%w_$]*)%];%2%[%4%]=%1;")
      if r1_4 ~= nil and string.lower(r1_0) == r1_7 then
        local r1_8, r1_9 = string.find(r1_2, "};return" .. r1_7 .. ".join(", r1_5 + 1, true)
        if r1_8 ~= nil and not (r1_8 - r1_5 > 128) then
          local r1_10 = string.sub(r1_2, r1_5 + 1, r1_8 - 1)
          if string.find(r1_10, "^[%a_$][%w_$]*=%([%a_$][%w_$]*%+[%a_$][%w_$]*%)%%%d+;$") then
            local r1_11 = string.sub(r1_2, r1_9 + 1, r1_9 + 3)
            return r1_11 == "'')" or r1_11 == '"")'
          end
          return false
        end
        return false
      end
      return false
    end
    return false
  end
  return false
end

local function r0_1(p2_0)
  local r2_0 = string.lower(p2_0)
  local r2_1 = string.find(r2_0, "%.%s*charat%s*%(")
  while r2_1 ~= nil do
    local r2_2 = string.find(r2_0, "%.%s*charat%s*%(", r2_1 + 1)
    local r2_3 = r2_2 and r2_2 - 1 or #p2_0
    if r0_0(string.sub(p2_0, r2_1, r2_3)) then
      return true
    end
    r2_1 = r2_2
  end
  return false
end

local r0_2 = mp.getfilesize()
local r0_3 = 512
if r0_2 ~= nil and not (r0_2 <= r0_3) and not (r0_2 > 8388608) then
  local r0_4 = r0_3
  for r0_5 = 1, 64 do
    if r0_2 - 6 < r0_4 then
      return mp.CLEAN
    end
    local r0_6 = r0_2 - r0_4
    mp.readprotection(false)
    local r0_7, r0_8 = pcall(mp.BMSearchFile, r0_4, r0_6, "global\144\000")
    mp.readprotection(true)
    if not r0_7 then
      mp.set_mpattribute("Lua:PaddedGlobalScriptSearchFailed")
      return mp.CLEAN
    end
    if r0_8 == nil or r0_8 < 0 or r0_6 - 6 < r0_8 then
      return mp.CLEAN
    end
    local r0_9 = r0_4 + r0_8
    local r0_10 = r0_9 - r0_3
    local r0_11 = r0_2 - r0_10
    if r0_3 + 2048 < r0_11 then
      r0_11 = r0_3 + 2048
    end
    mp.readprotection(false)
    local r0_12 = mp.readfile(r0_10, r0_11)
    mp.readprotection(true)
    if r0_12 == nil then
      mp.set_mpattribute("Lua:PaddedGlobalScriptReadFailed")
      return mp.CLEAN
    end
    local r0_13 = tostring(r0_12)
    if #r0_13 ~= r0_11 then
      mp.set_mpattribute("Lua:PaddedGlobalScriptReadFailed")
      return mp.CLEAN
    end
    local r0_14 = string.sub(r0_13, 1, r0_3)
    if not string.find(r0_14, "[^ \t\r\n]") then
      local r0_15 = string.sub(r0_13, r0_3 + 1)
      local r0_16 = string.find(r0_15, "^global%s*[%[%.]")
      local r0_17 = string.find(r0_15, "%f[%w_$]global%s*%.%s*[%a_$][%w_$]*%s*=%s*require%s*;")
        or string.find(r0_15, "%f[%w_$]global%s*%[%s*(['\"])[%w_$]+%1%s*%]%s*=%s*require%s*;")
        or string.find(r0_15,
          "%f[%w_$]global%s*%[%s*[%a_$][%w_$]*%s*%[%s*%d+%s*%]%s*%]%s*=%s*require%s*;")
      if r0_16 and r0_17 and r0_1(r0_15) then
        return mp.INFECTED
      end
    end
    r0_4 = r0_9 + 6
  end
  return mp.CLEAN
end
return mp.CLEAN
