-- Threat: !InfrastructureShared
-- Name: 27cb3dd1cf278
-- Type: 21
-- Includes: BMLuaLib

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local function r0_0()
  local r1_0 = bm.get_current_process_startup_info()
  if not isnull(r1_0) and type(r1_0.ppid) == "number" and not (r1_0.ppid <= 0) then
    local r1_1 = { r1_0.ppid }
    local r1_2 = { [r1_0.ppid] = true }
    for r1_3 = 1, 4 do
      local r1_4 = {}
      for r1_5, r1_6 in ipairs(r1_1) do
        local r1_7, r1_8 = pcall(bm.get_process_relationships, r1_6)
        if r1_7 and type(r1_8) == "table" then
          for r1_9, r1_10 in ipairs(r1_8) do
            if type(r1_10) == "table" then
              local r1_11 = type(r1_10.image_path)
              r1_11 = r1_11 == "string" and string.lower(r1_10.image_path) or ""
              if r1_11:match("\\w3wp%.exe$") then
                return true, r1_10.cmd_line or ""
              end
              if type(r1_10.ppid) == "number" and r1_10.ppid > 0 and not r1_2[r1_10.ppid] then
                r1_2[r1_10.ppid] = true
                table.insert(r1_4, r1_10.ppid)
              end
            end
          end
        end
      end
      if #r1_4 == 0 then
        break
      end
      r1_1 = r1_4
    end
    return false, nil
  end
  return false, nil
end

local r0_1 = bm.get_current_process_startup_info()
if not isnull(r0_1) and type(r0_1.command_line) == "string" then
  local r0_2 = string.lower(r0_1.command_line)
  local r0_3 = r0_2:find("169.254.169.254", 1, true)
    and r0_2:find("/metadata/identity/oauth2/token", 1, true)
  local r0_4 = r0_2:find(":40342", 1, true)
    and (r0_2:find("/metadata/identity/", 1, true) or r0_2:find("/metadata/instance", 1, true))
    and (r0_2:find("token", 1, true) or r0_2:find("authorization", 1, true))
  if not r0_3 and not r0_4 then
    return mp.CLEAN
  end
  local r0_5, r0_6 = r0_0()
  if r0_5 then
    bm.add_related_string("iis_chokepoint", "cloud_imds_token_access", bm.RelatedStringBMReport)
    if type(r0_6) == "string" and #r0_6 > 0 then
      bm.add_related_string("iis_parent_cmdline", r0_6, bm.RelatedStringBMReport)
    end
    add_parents()
    return mp.INFECTED
  end
  return mp.CLEAN
end
return mp.CLEAN
