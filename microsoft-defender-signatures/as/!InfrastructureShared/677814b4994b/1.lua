-- Threat: !InfrastructureShared
-- Name: 677814b4994b
-- Type: 21

if peattributes.isdll == true and pe.get_exports_count() == 8 then
  local l_0_0, l_0_1 = pe.get_exports()
  local l_0_2 = pe.mmap_string_rva(l_0_1[2].namerva, 64)
  if l_0_2 == "GetErrorMessageModule" then
    return mp.INFECTED
  end
end
return mp.CLEAN
