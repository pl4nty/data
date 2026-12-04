-- Threat: !InfrastructureShared
-- Name: 32b313379377
-- Type: 21
-- Includes: BMLuaLib

local function l_0_0(l_1_0)
  if type(l_1_0) ~= "string" then
    return false
  end
  return string.lower(l_1_0):match("\\w3wp%.exe$") ~= nil
end

local function l_0_1(l_2_0)
  local l_2_1 = bm.get_imagepath()
  local l_2_2 = bm.get_current_process_startup_info()
  if l_0_0(l_2_1) then
    return true, "in_process_w3wp", l_2_2 and l_2_2.command_line or ""
  end
  if isnull(l_2_2) or type(l_2_2.ppid) ~= "number" or l_2_2.ppid <= 0 then
    return false, nil, nil
  end
  local l_2_3 = {
    l_2_2.ppid
  }
  local l_2_4 = {
    [l_2_2.ppid] = true
  }
  for l_2_5 = 1, l_2_0 or 4 do
    local l_2_6 = {}
    for l_2_7, l_2_8 in ipairs(l_2_3) do
      local l_2_9, l_2_10 = pcall(bm.get_process_relationships, l_2_8)
      if l_2_9 and type(l_2_10) == "table" then
        for l_2_11, l_2_12 in ipairs(l_2_10) do
          if type(l_2_12) == "table" then
            if l_0_0(l_2_12.image_path) then
              return true, "descendant_of_w3wp", l_2_12.cmd_line or ""
            end
            if type(l_2_12.ppid) == "number" and l_2_12.ppid > 0 and not l_2_4[l_2_12.ppid] then
              l_2_4[l_2_12.ppid] = true
              table.insert(l_2_6, l_2_12.ppid)
            end
          end
        end
      end
    end
    if #l_2_6 == 0 then
      break
    end
    l_2_3 = l_2_6
  end
  return false, nil, nil
end

local l_0_2 = this_sigattrlog[1]
if not l_0_2 or not l_0_2.matched then
  return mp.CLEAN
end
local l_0_3 = tonumber(l_0_2.np2)
if not l_0_3 then
  return mp.CLEAN
end
if mp.bitand(l_0_3, 48) == 0 then
  return mp.CLEAN
end
local l_0_4, l_0_5, l_0_6 = l_0_1(4)
if not l_0_4 then
  return mp.CLEAN
end
bm.add_related_string("iis_chokepoint", "lsass_vm_access_" .. l_0_5, bm.RelatedStringBMReport)
bm.add_related_string("lsass_access_mask", string.format("0x%x", l_0_3), bm.RelatedStringBMReport)
if type(l_0_6) == "string" and 0 < #l_0_6 then
  bm.add_related_string("iis_parent_cmdline", l_0_6, bm.RelatedStringBMReport)
end
add_parents()
return mp.INFECTED
