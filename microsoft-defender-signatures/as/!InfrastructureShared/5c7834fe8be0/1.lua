-- Threat: !InfrastructureShared
-- Name: 5c7834fe8be0
-- Type: 21

if not peattributes.no_security then
  return mp.CLEAN
end
local l_0_0 = mp.getfilesize()
if not l_0_0 or l_0_0 <= 900000 or 1000000 <= l_0_0 then
  return mp.CLEAN
end

local function l_0_1()
  local l_1_0 = hstrlog[4].VA - 96
  local l_1_1 = pe.mmap_va_nofastfail(l_1_0, 38)
  for l_1_2 = 1, 32 do
    if l_1_1:sub(l_1_2, l_1_2 + 2) == "H\141\021" then
      local l_1_3 = mp.readu_u32(l_1_1, l_1_2 + 3)
      if 2147483648 <= l_1_3 then
        l_1_3 = l_1_3 - 4294967296
      end
      local l_1_4 = pe.mmap_va_nofastfail(l_1_0 + l_1_2 + 6 + l_1_3, 256)
      if #l_1_4 ~= 256 then
        return nil
      end
      return crypto.ComputeEntropy(l_1_4)
    end
  end
  return nil
end

mp.readprotection(false)
local l_0_2 = l_0_1()
mp.readprotection(true)
if not l_0_2 or l_0_2 < 7 then
  return mp.CLEAN
end
return mp.INFECTED
