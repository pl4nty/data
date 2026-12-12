-- Threat: !InfrastructureShared
-- Name: 112983da2e01
-- Type: 21

if mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) ~= mp.SCANREASON_AMSI then
  return mp.CLEAN
end
local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_AMSI_APPNAME)
if type(l_0_0) ~= "string" or string.sub(l_0_0, 1, 15) ~= "Exchange Server" and string.sub(l_0_0, 1, 17) ~= "SharePoint Server" then
  return mp.CLEAN
end
local l_0_1 = mp.getfilesize()
if type(l_0_1) ~= "number" or l_0_1 <= 0 then
  return mp.CLEAN
end
if 262144 < l_0_1 then
  l_0_1 = 262144
end
mp.readprotection(false)
local l_0_2, l_0_3 = pcall(mp.readfile, 0, l_0_1)
mp.readprotection(true)
if not l_0_2 or l_0_3 == nil then
  return mp.CLEAN
end
l_0_3 = tostring(l_0_3)
if string.sub(l_0_3, 1, 2) == "\255\254" or string.byte(l_0_3, 2) == 0 and string.byte(l_0_3, 4) == 0 then
  if string.sub(l_0_3, 1, 2) == "\255\254" then
    l_0_3 = string.sub(l_0_3, 3)
  end
  if #l_0_3 % 2 ~= 0 then
    return mp.CLEAN
  end
  if string.sub(l_0_3, -2) ~= "\000\000" then
    l_0_3 = l_0_3 .. "\000\000"
  end
  local l_0_4, l_0_5 = pcall(mp.utf16to8, l_0_3)
  if not l_0_4 or type(l_0_5) ~= "string" then
    return mp.CLEAN
  end
  l_0_3 = l_0_5
end
local l_0_6 = string.byte
local l_0_7 = string.sub
local l_0_8 = string.find

local function l_0_9(l_1_0)
  local l_1_1 = l_1_0 + 2
  local l_1_2 = 0
  local l_1_3 = l_0_6(l_0_3, l_1_1)
  while l_1_3 and 65 <= l_1_3 and l_1_3 <= 90 and l_0_6(l_0_3, l_1_1 + 1) == 40 do
    local l_1_4 = l_0_8(l_0_3, "[/)]", l_1_1 + 2)
    if l_1_4 == nil or l_0_6(l_0_3, l_1_4) ~= 41 then
      return nil
    end
    l_1_2 = l_1_2 + 1
    l_1_1 = l_1_4 + 1
    l_1_3 = l_0_6(l_0_3, l_1_1)
  end
  if 0 < l_1_2 and l_0_7(l_0_3, l_1_1, l_1_1 + 1) == ")/" then
    return l_1_1 + 1
  end
  return nil
end

local function l_0_10()
  local l_2_0
  local l_2_1 = l_0_8(l_0_3, "[/?#%s]")
  while l_2_1 do
    local l_2_2
    if l_0_7(l_0_3, l_2_1, l_2_1 + 1) == "/(" then
      l_2_2 = l_0_9(l_2_1)
    end
    if l_2_2 then
      if l_2_0 == nil or l_0_8(l_0_7(l_0_3, l_2_1, l_2_2), "[?#%s]") then
        l_2_0 = l_2_2 + 1
      end
      l_2_1 = l_0_8(l_0_3, "[/?#%s]", l_2_2)
    else
      if l_2_0 and l_2_0 < l_2_1 and l_0_7(l_0_3, l_2_1, l_2_1 + 3) == "/..?" then
        return true
      end
      local l_2_3 = l_0_6(l_0_3, l_2_1)
      if l_2_3 ~= 47 then
        l_2_0 = nil
      end
      l_2_1 = l_0_8(l_0_3, "[/?#%s]", l_2_1 + 1)
    end
  end
  return false
end

if not l_0_10() then
  return mp.CLEAN
end
return mp.INFECTED
