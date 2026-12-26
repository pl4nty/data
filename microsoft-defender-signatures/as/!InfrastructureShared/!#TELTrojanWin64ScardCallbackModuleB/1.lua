-- Threat: !InfrastructureShared
-- Name: !#TEL:Trojan:Win64/ScardCallbackModule.B
-- Type: 10
-- MpAttributes: RPF:TopLevelFile & pea_isdll & pea_amd64_image & pea_hasexports & pea_no_resources & pea_no_security & MpTrustChecked & MpTrustCheck_NotDigitallySigned & !MpTrustCheck_CatalogSigned & !MpTrustCheck_TrustedViaCodeIntegrity

if mp.get_mpattribute("Lua:Win32/FileExports.A!pyinit__scard") ~= true or mp.get_mpattribute("Lua:Context/FileExportCount.A!1") ~= true then
  return mp.CLEAN
end
local l_0_0 = versioning.GetOrgID()
local l_0_1 = 0
if type(l_0_0) == "string" then
  l_0_0 = l_0_0:lower()
  if l_0_0 == "26e8b179-9fbe-40fd-8f34-37cdee8c4766" or l_0_0 == "e6e2b814-cd64-4ac3-9e16-91753ff30617" or l_0_0 == "bcfa1838-fccc-4999-9d5b-5ec1ac1a4776" then
    l_0_1 = 100000
  end
end
if l_0_1 <= 0 then
  return mp.CLEAN
end
if versioning.IsSampled(l_0_1, false, false, false) ~= true then
  return mp.CLEAN
end
local l_0_2 = pehdr and pehdr.SizeOfCode
if type(l_0_2) ~= "number" or l_0_2 < 1048576 then
  return mp.CLEAN
end
local l_0_3 = mp.getfilesize()
if type(l_0_3) ~= "number" or l_0_2 > l_0_3 or l_0_2 * 5 < l_0_3 * 4 then
  return mp.CLEAN
end
local l_0_4 = {
  {
    549077776,
    2317610579,
    2006128033,
    3486433531
  },
  {
    500853408,
    3074672611,
    1257454609,
    4071549259
  },
  {
    2459606784,
    939733571,
    3316894129,
    2112756971
  },
  {
    2952443568,
    90381299,
    4174635009,
    1083061595
  },
  {
    3898264672,
    1120100643,
    3212024529,
    120475531
  }
}

local function l_0_5(l_1_0)
  local l_1_1 = pe.query_import(pe.IMPORT_STATIC, l_1_0)
  return type(l_1_1) == "number" and 0 < l_1_1
end

for l_0_6, l_0_7 in ipairs(l_0_4) do
  if l_0_5(l_0_7[1]) and l_0_5(l_0_7[2]) and (l_0_5(l_0_7[3]) or l_0_5(l_0_7[4])) then
    return mp.INFECTED
  end
end
return mp.CLEAN
