-- Threat: !InfrastructureShared
-- Name: !#ALF:Trojan:JS/PolinRider.SD
-- Type: 13
-- MpAttributes: BRUTE:PolinRiderImplant.A

local l_0_0 = mp.getfilesize()
if l_0_0 == nil or l_0_0 <= 0 or 16777216 < l_0_0 then
  return mp.CLEAN
end

local function l_0_1(l_1_0)
  if not string.find(l_1_0, ".inz.cjs", 1, true) then
    return false
  end
  for l_1_1, l_1_2, l_1_3 in string.gmatch(l_1_0, "%f[%w_$](__inz%a+)%s*=%s*require%s*%(%s*(['\"])" .. "([^'\"\r\n]-%.inz%.cjs)%2%s*%)") do
    if (l_1_1 == "__inzRQ" or l_1_1 == "__inzCR" or l_1_1 == "__inzV") and #l_1_3 <= 300 then
      return true
    end
  end
  local l_1_4 = string.find(l_1_0, "%f[%w_$]__inzRQ%s*=%s*require%s*;")
  local l_1_5 = string.find(l_1_0, "%f[%w_$]createRequire%s+as%s+__inzCR%f[^%w_$]") and string.find(l_1_0, "%f[%w_$]__inzRQ%s*=%s*__inzCR%s*%(%s*import%s*%.%s*meta%s*%.%s*url%s*%)")
  if not l_1_4 and not l_1_5 then
    return false
  end
  for l_1_6, l_1_7 in string.gmatch(l_1_0, "%f[%w_$]__inzRQ%s*%(%s*(['\"])([^'\"\r\n]-%.inz%.cjs)%1%s*%)") do
    if #l_1_7 <= 300 then
      return true
    end
  end
  return false
end

local function l_0_2(l_2_0)
  if not string.find(l_2_0, ".npm-ws-runner.js", 1, true) then
    return false
  end
  local l_2_1 = string.find(l_2_0, "/*NPM_WS_SHIM*/", 1, true) or string.find(l_2_0, "/%*[CM]2%d%d%d%d%dA%*/") or string.find(l_2_0, "/%*RS2%d%d%d%d%d%*/")
  if not l_2_1 then
    return false
  end
  return string.find(l_2_0, "%f[%w_$]require%s*%(%s*(['\"])[^'\"\r\n]+%1%s*%)") ~= nil or string.find(l_2_0, "%f[%w_$]spawn%s*%(%s*process%s*%.%s*execPath%s*,") ~= nil
end

local function l_0_3(l_3_0)
  local l_3_1 = 0
  if string.find(l_3_0, "%f[%w_$]global%s*%[%s*(['\"])!%1%s*%]%s*=%s*[^=%s]") then
    l_3_1 = l_3_1 + 1
  end
  if string.find(l_3_0, "%f[%w_$]global%s*%[%s*(['\"])_V%1%s*%]%s*=%s*[^=%s]") then
    l_3_1 = l_3_1 + 1
  end
  if string.find(l_3_0, "%f[%w_$]global%s*%.%s*i%s*=%s*(['\"`])[^'\"`\r\n]+%1") then
    l_3_1 = l_3_1 + 1
  end
  if l_3_1 == 0 then
    return false
  end
  local l_3_2 = string.find(l_3_0, "_$_1e42", 1, true) or string.find(l_3_0, "rmcej%otb%", 1, true)
  if l_3_1 < 2 and not l_3_2 then
    return false
  end
  local l_3_3 = string.find(l_3_0, "%.%s*charAt%s*%(") and string.find(l_3_0, "%.%s*join%s*%(")
  if l_3_3 then
    return true
  end
  local l_3_4 = string.find(l_3_0, "%f[%w_$]_0x%x%x%x%x%x?%x?%f[^%w_$]")
  if not l_3_2 and not l_3_4 then
    return false
  end
  return string.find(l_3_0, "%f[%w_$]eval%s*%(") ~= nil or string.find(l_3_0, "%f[%w_$]Function%s*%(") ~= nil
end

local function l_0_4(l_4_0)
  if string.find(l_4_0, "\000", 1, true) then
    return false
  end
  return l_0_1(l_4_0) or l_0_2(l_4_0) or l_0_3(l_4_0)
end

local l_0_5 = l_0_0
if 65536 < l_0_5 then
  l_0_5 = 65536
end
local l_0_6 = {0}
if l_0_0 > l_0_5 then
  l_0_6[2] = l_0_0 - l_0_5
end
local l_0_7 = false
for l_0_8, l_0_9 in ipairs(l_0_6) do
  mp.readprotection(false)
  local l_0_10, l_0_11 = pcall(mp.readfile, l_0_9, l_0_5)
  mp.readprotection(true)
  if not l_0_10 or l_0_11 == nil then
    mp.set_mpattribute("Lua:PolinRiderImplantReadFailed")
    return mp.CLEAN
  end
  local l_0_12 = tostring(l_0_11)
  if #l_0_12 ~= l_0_5 then
    mp.set_mpattribute("Lua:PolinRiderImplantReadFailed")
    return mp.CLEAN
  end
  if l_0_4(l_0_12) then
    l_0_7 = true
    break
  end
end
if not l_0_7 then
  return mp.CLEAN
end
return mp.INFECTED
