-- Threat: !InfrastructureShared
-- Name: 2c29fb08bb7a
-- Type: 21

local l_0_0 = mp.getfilename()
if l_0_0 == nil then
  return mp.CLEAN
end
if string.find(l_0_0, "%-%>%[PSBase64%]%[StrBase64Decoded%]") then
  return mp.CLEAN
end
local l_0_1 = mp.getfilesize()
if l_0_1 == nil then
  return mp.CLEAN
end
if 50 < l_0_1 and l_0_1 < 1200 then
  mp.readprotection(false)
  local l_0_2 = mp.readfile(0, l_0_1)
  mp.readprotection(true)
  if l_0_2 == nil or #l_0_2 == 0 or #l_0_2 ~= l_0_1 then
    return mp.CLEAN
  end
  local l_0_3 = "[Ff][Rr][Oo][Mm][Bb][Aa][Ss][Ee][6][4][Ss][Tt][Rr][Ii][Nn][Gg]%s*%(%s*[\"'](.-)[\"']%s*%)"
  local l_0_4 = l_0_2:match(l_0_3)
  if l_0_4 == nil or l_0_4 == "" then
    return mp.CLEAN
  end
  local l_0_5 = MpCommon.Base64Decode(l_0_4)
  if l_0_5 ~= nil and l_0_5 ~= "" then
    mp.vfo_add_buffer(l_0_5, "[PSBase64][StrBase64Decoded]", mp.ADD_VFO_TAKE_ACTION_ON_DAD)
    return mp.INFECTED
  end
end
return mp.CLEAN
