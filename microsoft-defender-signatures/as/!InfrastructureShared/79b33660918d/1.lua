-- Threat: !InfrastructureShared
-- Name: 79b33660918d
-- Type: 21
-- Includes: BMLuaLib

local function l_0_0()
  local l_1_0 = bm.get_current_process_startup_info()
  
  if isnull(l_1_0) or type(l_1_0.ppid) ~= "number" or l_1_0.ppid <= 0 then
    return false, nil
  end
  local l_1_1 = {
    l_1_0.ppid
  }
  local l_1_2 = {
    [l_1_0.ppid] = true
  }
  for l_1_3 = 1, 4 do
    local l_1_4 = {}
    for l_1_5, l_1_6 in ipairs(l_1_1) do
      local l_1_7, l_1_8 = pcall(bm.get_process_relationships, l_1_6)
      if l_1_7 and type(l_1_8) == "table" then
        for l_1_9, l_1_10 in ipairs(l_1_8) do
          if type(l_1_10) == "table" then
            local l_1_11 = type(l_1_10.image_path) == "string" and string.lower(l_1_10.image_path) or ""
            if l_1_11:match("\\w3wp%.exe$") then
              return true, l_1_10.cmd_line or ""
            end
            if type(l_1_10.ppid) == "number" and l_1_10.ppid > 0 and not l_1_2[l_1_10.ppid] then
              l_1_2[l_1_10.ppid] = true
              table.insert(l_1_4, l_1_10.ppid)
            end
          end
        end
      end
    end
    if #l_1_4 == 0 then
      break
    end
    l_1_1 = l_1_4
  end
  return false, nil
end

local l_0_1 = bm.get_current_process_startup_info()
if isnull(l_0_1) or type(l_0_1.command_line) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1.command_line)
local l_0_3
if this_sigattrlog[1].matched then
  local l_0_4 = l_0_2:match("save%s+[\"']?hklm\\([%a]+)") or l_0_2:match("save%s+[\"']?hkey_local_machine\\([%a]+)")
  if l_0_4 == "sam" or l_0_4 == "system" or l_0_4 == "security" then
    l_0_3 = "reg_save_cred_hive"
  end
end
if not l_0_3 and this_sigattrlog[2].matched then
  local l_0_6 = l_0_2:match("^/y%s") ~= nil or l_0_2:match("^/y$") ~= nil or l_0_2:match("%s/y%s") ~= nil or l_0_2:match("%s/y$") ~= nil
  local l_0_8 = l_0_2:match("^/vss%s") ~= nil or l_0_2:match("^/vss$") ~= nil or l_0_2:match("%s/vss%s") ~= nil or l_0_2:match("%s/vss$") ~= nil
  local l_0_9 = l_0_6 or l_0_8
  local l_0_10 = l_0_2:find("\\config\\sam", 1, true) or l_0_2:find("\\config\\system", 1, true) or l_0_2:find("\\config\\security", 1, true)
  if l_0_9 and l_0_10 then
    l_0_3 = "esentutl_cred_hive"
  end
end
if not l_0_3 then
  return mp.CLEAN
end
local l_0_11, l_0_12 = l_0_0()
if not l_0_11 then
  return mp.CLEAN
end
bm.add_related_string("iis_chokepoint", l_0_3, bm.RelatedStringBMReport)
if type(l_0_12) == "string" and 0 < #l_0_12 then
  bm.add_related_string("iis_parent_cmdline", l_0_12, bm.RelatedStringBMReport)
end
add_parents()
return mp.INFECTED
