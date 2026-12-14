-- Threat: !InfrastructureShared
-- Name: 173b3e61a5c7a
-- Type: 21
-- Includes: LuaFuncHelper

local function l_0_0(l_1_0)
  if l_1_0 ~= nil and l_1_0.matched == true and l_1_0.utf8p2 ~= nil and l_1_0.utf8p2 ~= "" then
    return l_1_0
  end
  return nil
end

local l_0_1 = l_0_0(this_sigattrlog[1]) or l_0_0(this_sigattrlog[2]) or l_0_0(this_sigattrlog[3])
if l_0_1 == nil then
  return mp.CLEAN
end
local l_0_2 = l_0_0(this_sigattrlog[4]) or l_0_0(this_sigattrlog[5]) or l_0_0(this_sigattrlog[6])
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.lower(l_0_1.utf8p2)
local l_0_4 = string.lower(l_0_2.utf8p2)
local l_0_5 = 5
local l_0_6 = {
  "delims=",
  "tokens=",
  "for ",
  "/f ",
  " in ?%(",
  "%) ?do ",
  "& ?start",
  " /min"
}
local l_0_7 = str_count_match(l_0_3, l_0_6)
local l_0_8 = str_count_match(l_0_4, l_0_6)
if l_0_5 > l_0_7 or l_0_5 > l_0_8 then
  return mp.CLEAN
end
local l_0_9, l_0_10 = bm.get_process_relationships()
for l_0_11, l_0_12 in ipairs(l_0_10) do
  local l_0_13 = mp.bitand(l_0_12.reason_ex, bm.RELATIONSHIP_CREATED)
  if l_0_13 == bm.RELATIONSHIP_CREATED then
    local l_0_14 = l_0_12.cmd_line
    if l_0_14 ~= nil and l_0_14 ~= "" then
      local l_0_15 = string.lower(l_0_14)
      local l_0_16 = str_count_match(l_0_15, l_0_6)
      if l_0_5 <= l_0_16 then
        bm.trigger_sig("StartedViaRUNMRU.gen", "StartedViaRUNMRU.gen", l_0_12.ppid)
        bm.trigger_sig_target_propagate("ProcessChainViaRUNMRU", "ProcessChainViaRUNMRU", l_0_12.ppid)
        AppendToRollingQueue("IsProcessChainViaRUNMRU", l_0_12.ppid, l_0_15, 60)
      end
    end
  end
end
return mp.CLEAN
