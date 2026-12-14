-- Threat: !InfrastructureShared
-- Name: 1cf78665b40b9
-- Type: 21

if not hstrlog[1].matched then
  return mp.CLEAN
end
local l_0_0 = hstrlog[2].matched or hstrlog[4].matched or hstrlog[5].matched or hstrlog[6].matched
local l_0_1 = hstrlog[7].matched or hstrlog[8].matched or hstrlog[9].matched
if l_0_0 and l_0_1 then
  return mp.INFECTED
end
if not l_0_0 and not hstrlog[3].matched then
  return mp.CLEAN
end
local l_0_2 = mp.getfilesize()
if l_0_2 == nil or l_0_2 <= 0 then
  return mp.CLEAN
end
local l_0_3 = l_0_2
if 1048576 < l_0_3 then
  l_0_3 = 1048576
end

local function l_0_4(l_1_0)
  local l_1_1 = mp.BMSearchFile(0, l_0_3, l_1_0)
  return l_1_1 ~= nil and 0 <= l_1_1
end

if not l_0_0 then
  l_0_0 = l_0_4("\131\225\015\144\002\006\015\182\020\144\004\001\016\t\025)9IYiy\137\153\169\185\201\217\233\249\144\002\001\015\182\f\144\004\001\016\b\024(8HXhx\136\152\168\184\200\216\232\2482\209\136\020\024H\255\192\144\002\005\144\004\001\002HI;\144\004\001\003\192-\207r\144\000")
  if not l_0_0 then
    return mp.CLEAN
  end
end
if l_0_1 then
  return mp.INFECTED
end
if l_0_4("\132\144\001\001t\144\001\001H\144\001\004\144\002\003\233\144\001\004\232\144\001\004H\144\001\004\144\002\003\195\144\000") or l_0_4("\132\144\001\001t\144\001\001\144\002\a\232\144\001\004\235\144\001\001\232\144\001\004H\144\001\004\144\002\003\195\144\000") then
  return mp.INFECTED
end
return mp.CLEAN
