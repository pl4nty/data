-- Threat: !InfrastructureShared
-- Name: 7378b678f1f1
-- Type: 21

if mp.HSTR_WEIGHT == nil or mp.HSTR_WEIGHT < 20 then
  return mp.CLEAN
end
local l_0_0 = mp.getfilesize()
if l_0_0 == nil or l_0_0 < 512 or 2097152 < l_0_0 then
  return mp.CLEAN
end
local l_0_1 = {
  "H\141\132\bP\002\000\000H\139\148$\144\001\004H\139\200\232\144\001\004H\139\132$\144\001\004H\005\000\000\001\000\144\000",
  "H\129\193P\002\000\000H\003\203\232\144\001\004H\139T$\144\001\001H\141\139\000\000\001\000\232\144\001\004H+\222\144\000",
  "H\137\180\aP\002\000\000H\139D$\144\001\001H\137\135\000\000\001\000I+\254H\137D$ L\137<\a\144\000"
}
for l_0_2, l_0_3 in ipairs(l_0_1) do
  local l_0_4 = mp.BMSearchFile(0, l_0_0, l_0_3)
  if l_0_4 ~= nil and 0 <= l_0_4 then
    return mp.INFECTED
  end
end
return mp.CLEAN
