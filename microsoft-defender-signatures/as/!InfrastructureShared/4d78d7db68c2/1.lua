-- Threat: !InfrastructureShared
-- Name: 4d78d7db68c2
-- Type: 21

if peattributes.isdll == true and pe.get_exports_count() == 1 then
  local l_0_0, l_0_1 = pe.get_exports()
  local l_0_2 = pe.mmap_string_rva(l_0_1[1].namerva, 64)
  if l_0_2 == "_run@4" then
    return mp.INFECTED
  end
end
return mp.CLEAN
