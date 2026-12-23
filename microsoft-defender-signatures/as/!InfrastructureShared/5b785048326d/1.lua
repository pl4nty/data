-- Threat: !InfrastructureShared
-- Name: 5b785048326d
-- Type: 21

if not peattributes.isdll then
  return mp.CLEAN
end
if not peattributes.hasexports then
  return mp.CLEAN
end
local l_0_0, l_0_1 = pe.get_exports()
if l_0_0 ~= 2 or l_0_1 == nil then
  return mp.CLEAN
end
local l_0_2 = false
for l_0_3 = 1, l_0_0 do
  if pe.mmap_string_rva(l_0_1[l_0_3].namerva, 64) == "run" then
    l_0_2 = true
    break
  end
end
if not l_0_2 then
  return mp.CLEAN
end
return mp.INFECTED
