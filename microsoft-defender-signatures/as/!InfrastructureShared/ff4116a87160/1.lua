-- Threat: !InfrastructureShared
-- Name: ff4116a87160
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = nri.GetURI()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)

local function l_0_2(l_1_0, l_1_1, l_1_2)
  if l_1_0 == nil then
    return false
  end
  if string.lower(l_1_0) ~= l_1_1 then
    return false
  end
  return string.find(l_1_1, l_1_2, 1, true) ~= nil
end

local l_0_3, l_0_4
if this_sigattrlog[1].matched and l_0_2(this_sigattrlog[1].utf8p1, l_0_1, "%e2%80%9c") then
  l_0_3 = "Utf8QuoteLeft"
  l_0_4 = "%e2%80%9c"
elseif this_sigattrlog[2].matched and l_0_2(this_sigattrlog[2].utf8p1, l_0_1, "%e2%80%9d") then
  l_0_3 = "Utf8QuoteRight"
  l_0_4 = "%e2%80%9d"
elseif this_sigattrlog[3].matched and l_0_2(this_sigattrlog[3].utf8p1, l_0_1, "%e2%80%a8") then
  l_0_3 = "Utf8LineSep"
  l_0_4 = "%e2%80%a8"
elseif this_sigattrlog[4].matched and l_0_2(this_sigattrlog[4].utf8p1, l_0_1, "%u201c") then
  l_0_3 = "EscQuoteLeft"
  l_0_4 = "%u201c"
elseif this_sigattrlog[5].matched and l_0_2(this_sigattrlog[5].utf8p1, l_0_1, "%u201d") then
  l_0_3 = "EscQuoteRight"
  l_0_4 = "%u201d"
elseif this_sigattrlog[6].matched and l_0_2(this_sigattrlog[6].utf8p1, l_0_1, "%u2028") then
  l_0_3 = "EscLineSep"
  l_0_4 = "%u2028"
end
if l_0_3 == nil then
  return mp.CLEAN
end
local l_0_5 = {
  "/.../",
  "..?\\",
  "\\..\\"
}
if not contains(l_0_1, l_0_5, true) then
  return mp.CLEAN
end
nri.AddTelemetry(mp.bitor(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), nri.Telemetry_QUERY), {
  MatchedAlias = l_0_3,
  MatchedFragment = l_0_4,
  MatchedSurface = "URI",
  Assessment = "UriArtifactsOnly"
})
return mp.INFECTED
