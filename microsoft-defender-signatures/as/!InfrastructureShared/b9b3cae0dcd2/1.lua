-- Threat: !InfrastructureShared
-- Name: b9b3cae0dcd2
-- Type: 21

local l_0_0
if this_sigattrlog[5] and this_sigattrlog[5].matched then
  l_0_0 = this_sigattrlog[5].utf8p2
elseif this_sigattrlog[6] and this_sigattrlog[6].matched then
  l_0_0 = this_sigattrlog[6].utf8p2
end
if l_0_0 == nil then
  return mp.CLEAN
end
l_0_0 = string.lower(l_0_0)
local l_0_1 = string.match(l_0_0, "%s[%-/]decode%s+(.+)$")
if not l_0_1 then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  if string.sub(l_1_0, 1, 1) == "\"" then
    return string.match(l_1_0, "^\"([^\"]+)\"(%s.*)$")
  end
  return string.match(l_1_0, "^([^%s\"]+)(%s.*)$")
end

local l_0_3, l_0_4 = l_0_2(l_0_1 .. " ")
if not l_0_4 then
  return mp.CLEAN
end
local l_0_5, l_0_6 = l_0_2((l_0_4:gsub("^%s+", "")))
if not l_0_6 or string.find(l_0_6, "%S") then
  return mp.CLEAN
end
if l_0_3 == nil or l_0_5 == nil then
  return mp.CLEAN
end
local l_0_7 = string.match(l_0_5, "%.([%w]+)$")
local l_0_8 = {
  aspx = true,
  ashx = true,
  asmx = true,
  asp = true,
  jsp = true,
  jspx = true,
  php = true,
  phtml = true,
  cshtml = true
}
if l_0_7 == nil or not l_0_8[l_0_7] then
  return mp.CLEAN
end
if string.find(l_0_5, "\\windows\\system32\\", 1, true) then
  return mp.CLEAN
end
bm.add_related_string("WebshellDecodedPage", l_0_5, bm.RelatedStringBMReport)
bm.add_related_string("WebshellEncodedSource", l_0_3, bm.RelatedStringBMReport)
return mp.INFECTED
