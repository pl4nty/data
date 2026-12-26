-- Threat: !InfrastructureShared
-- Name: !#Lua:DllSideLoad.FpTableProfile
-- Type: 10
-- MpAttributes: RPF:TopLevelFile & pea_isdll & pea_amd64_image & pea_hasexports & pea_no_security & MpTrustChecked & MpTrustCheck_NotDigitallySigned & !MpTrustCheck_CatalogSigned & !MpTrustCheck_TrustedViaCodeIntegrity & HSTR:SuspSection.A

local l_0_0 = versioning.GetOrgID()
local l_0_1 = 0
if type(l_0_0) == "string" and l_0_0:lower() == "73284de8-51d8-4472-a3a4-7d73a30b7aef" then
  l_0_1 = 100000
end
if l_0_1 <= 0 then
  return mp.CLEAN
end
if versioning.IsSampled(l_0_1, false, false, false) ~= true then
  return mp.CLEAN
end
if not (pehdr and pehdr.NumberOfSections == 7 and pesecs and pesecs[5] and pesecs[5].Name == ".fptable" and pesecs[6] and pesecs[6].Name == ".rsrc" and pesecs[7]) or pesecs[7].Name ~= ".reloc" then
  return mp.CLEAN
end
local l_0_2 = pe.get_exports_count()
if type(l_0_2) ~= "number" or l_0_2 < 10 then
  return mp.CLEAN
end
for l_0_3, l_0_4 in ipairs({
  2164955584,
  605320675,
  1467596470,
  2307734577,
  2789928595,
  1358384353
}) do
  local l_0_5 = pe.query_import(pe.IMPORT_STATIC, l_0_4)
  if type(l_0_5) ~= "number" or l_0_5 <= 0 then
    return mp.CLEAN
  end
end
local l_0_6 = pe.get_imports()
if type(l_0_6) ~= "number" or l_0_6 < 64 or 96 < l_0_6 then
  return mp.CLEAN
end
return mp.INFECTED
