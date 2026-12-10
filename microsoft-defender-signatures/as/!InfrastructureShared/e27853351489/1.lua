-- Threat: !InfrastructureShared
-- Name: e27853351489
-- Type: 21

if not peattributes.hasexports or not peattributes.no_security then
  return mp.CLEAN
end
local l_0_0, l_0_1 = pe.get_exports()
if l_0_0 ~= 2 then
  return mp.CLEAN
end
local l_0_2 = pe.mmap_string_rva(l_0_1[1].namerva, 64)
l_0_2 = string.lower(l_0_2)
if l_0_2 ~= "run" then
  return mp.CLEAN
end
return mp.INFECTED
