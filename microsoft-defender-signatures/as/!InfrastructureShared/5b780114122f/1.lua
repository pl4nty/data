-- Threat: !InfrastructureShared
-- Name: 5b780114122f
-- Type: 21

if peattributes.isdll == true then
  local l_0_0, l_0_1 = pe.get_exports()
  local l_0_2 = pe.mmap_string_rva(l_0_1[1].namerva, 64)
  if l_0_2 == "OfflineKeylogRun" then
    return mp.INFECTED
  end
end
return mp.CLEAN
