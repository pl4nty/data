-- Threat: !InfrastructureShared
-- Name: !#Lua:IISNemesClassIndicators.A
-- Type: 13
-- MpAttributes: AGGR:IISGeneratedVbSource.A

local l_0_0, l_0_1 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_PATH), mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_0 or not l_0_1 then
  return mp.CLEAN
end
if string.find(l_0_0, "\\temporary asp.net files\\", 1, true) == nil then
  return mp.CLEAN
end
if headerpage == nil then
  return mp.CLEAN
end
local l_0_2 = tostring(headerpage)
local l_0_3 = string.match(l_0_2, "Public[ \t]+Class[ \t]+([%a_][%w_]*)[ \t]*\r?\n[ \t]*" .. "Inherits[ \t]+Global%.System%.Web%.UI%.Page")
if not l_0_3 or #l_0_3 <= 140 then
  return mp.CLEAN
end
local l_0_4 = 0
local l_0_5 = 0
local l_0_6 = 0
for l_0_7 = 1, #l_0_3 do
  if string.byte(l_0_3, l_0_7) == 95 then
    l_0_4 = l_0_4 + 1
    l_0_5 = l_0_5 + 1
    if l_0_6 < l_0_5 then
      l_0_6 = l_0_5
    end
  else
    l_0_5 = 0
  end
end
local l_0_8 = string.lower(l_0_3)
local l_0_9 = string.find(l_0_8, "__windows_winsxs", 1, true)
local l_0_10 = string.find(l_0_8, "_x86_netfx4_aspnet_webadmin_", 1, true) or string.find(l_0_8, "_amd64_netfx4_aspnet_webadmin_", 1, true)
local l_0_11 = string.find(l_0_8, "_error_aspx", 1, true)
local l_0_12 = string.find(l_0_8, "_default_aspx", 1, true)
local l_0_13 = string.find(l_0_8, "_if_", 1, true)
local l_0_14 = string.find(l_0_8, "_end_sub_", 1, true)
local l_0_15 = string.find(l_0_8, "_const_", 1, true)
local l_0_16 = string.find(l_0_8, "_endif_", 1, true)
local l_0_18 = l_0_13 and l_0_14 and l_0_13 < l_0_14
local l_0_20 = l_0_15 and l_0_16 and l_0_15 < l_0_16
local l_0_21 = string.find(l_0_8, "_shared_sub_new_", 1, true)
local l_0_22 = string.find(l_0_8, "_shared_function_", 1, true)
if 140 < #l_0_3 then
  mp.set_mpattribute("Lua:IISNemesClassLengthGT140.A")
end
if 192 <= #l_0_3 then
  mp.set_mpattribute("Lua:IISNemesClassLengthGTE192.A")
end
if 256 <= #l_0_3 then
  mp.set_mpattribute("Lua:IISNemesClassLengthGTE256.A")
end
if 384 <= #l_0_3 then
  mp.set_mpattribute("Lua:IISNemesClassLengthGTE384.A")
end
if 25 <= l_0_4 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreCountGTE25.A")
end
if 40 <= l_0_4 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreCountGTE40.A")
end
if 64 <= l_0_4 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreCountGTE64.A")
end
if 96 <= l_0_4 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreCountGTE96.A")
end
if 16 <= l_0_6 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreRunGTE16.A")
end
if 24 <= l_0_6 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreRunGTE24.A")
end
if 32 <= l_0_6 then
  mp.set_mpattribute("Lua:IISNemesClassUnderscoreRunGTE32.A")
end
if l_0_9 then
  mp.set_mpattribute("Lua:IISNemesClassWindowsWinSxs.A")
end
if l_0_10 then
  mp.set_mpattribute("Lua:IISNemesClassAspNetWebAdmin.A")
end
if l_0_11 then
  mp.set_mpattribute("Lua:IISNemesClassErrorAspx.A")
end
if l_0_12 then
  mp.set_mpattribute("Lua:IISNemesClassDefaultAspx.A")
end
if l_0_13 then
  mp.set_mpattribute("Lua:IISNemesClassVbIf.A")
end
if l_0_14 then
  mp.set_mpattribute("Lua:IISNemesClassVbEndSub.A")
end
if l_0_18 then
  mp.set_mpattribute("Lua:IISNemesClassVbIfEndSub.A")
end
if l_0_20 then
  mp.set_mpattribute("Lua:IISNemesClassVbConstEndIf.A")
end
if l_0_21 then
  mp.set_mpattribute("Lua:IISNemesClassVbSharedSubNew.A")
end
if l_0_22 then
  mp.set_mpattribute("Lua:IISNemesClassVbSharedFunction.A")
end
if l_0_9 or l_0_10 or l_0_11 or l_0_12 or l_0_13 or l_0_14 or l_0_20 or l_0_21 or l_0_22 then
  return mp.INFECTED
end
return mp.CLEAN
