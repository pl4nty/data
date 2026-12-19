-- Threat: !InfrastructureShared
-- Name: 57782975e83d
-- Type: 21

if peattributes.isexe ~= true then
  return mp.CLEAN
end
if pehdr == nil or pesecs == nil then
  return mp.CLEAN
end
local l_0_0 = mp.GetCertificateInfo()
if l_0_0 ~= nil then
  for l_0_1, l_0_2 in pairs(l_0_0) do
    if l_0_2.Signers ~= nil then
      return mp.CLEAN
    end
  end
end
local l_0_3 = pehdr.NumberOfSections
if l_0_3 == nil or l_0_3 < 1 or 16 < l_0_3 then
  return mp.CLEAN
end
local l_0_4 = pesecs[l_0_3]
if l_0_4 == nil or l_0_4.Name == nil or l_0_4.Characteristics == nil or l_0_4.PointerToRawData == nil or l_0_4.SizeOfRawData == nil then
  return mp.CLEAN
end
if mp.bitand(l_0_4.Characteristics, 3758096384) ~= 3758096384 then
  return mp.CLEAN
end
if l_0_4.SizeOfRawData < 86016 then
  return mp.CLEAN
end
local l_0_5 = mp.getfilesize()
if l_0_5 == nil or l_0_4.PointerToRawData <= 0 or l_0_5 < l_0_4.PointerToRawData + l_0_4.SizeOfRawData then
  return mp.CLEAN
end
local l_0_6 = tostring(l_0_4.Name)
if l_0_6 == ".text2" then
  if l_0_4.VirtualAddress == nil or l_0_4.VirtualAddress ~= pehdr.AddressOfEntryPoint then
    return mp.CLEAN
  end
elseif l_0_6 == ".reloc" then
  if l_0_4.SizeOfRawData < 131072 then
    return mp.CLEAN
  end
else
  return mp.CLEAN
end
return mp.INFECTED
