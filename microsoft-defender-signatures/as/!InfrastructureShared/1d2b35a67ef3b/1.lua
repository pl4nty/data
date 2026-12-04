-- Threat: !InfrastructureShared
-- Name: 1d2b35a67ef3b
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
  local r0_3 = r0_2:find("\\temporary asp.net files\\", 1, true)
  if not r0_3 and not r0_2:find("\\roslyn\\vbcscompiler", 1, true) then
    local r0_4, r0_5 = r0_0()
    if r0_4 then
      local r0_6 = r0_2:find("\\ilasm.exe", 1, true)
      r0_6 = r0_6 ~= nil
      local r0_7 = r0_2.match
      r0_7 = r0_7(r0_2, '[/%-]out:%s*"([^"]+)"') or r0_2:match("[/%-]out:%s*([^%s]+)")
      if r0_6 then
        r0_7 = r0_7
          or r0_2:match('[/%-]output[:=]%s*"([^"]+)"')
          or r0_2:match("[/%-]output[:=]%s*([^%s]+)")
      end
      local r0_8 = r0_7
        and (r0_7:find("\\windows\\temp\\", 1, true)
          or r0_7:find("\\users\\public\\", 1, true)
          or r0_7:find("\\programdata\\", 1, true)
          or r0_7:find("\\inetpub\\", 1, true) and r0_7:find("\\bin\\", 1, true))
      if r0_8 then
        bm.add_related_string("iis_chokepoint",
          r0_6 and "ilasm_payload_build" or "compiler_payload_build", bm.RelatedStringBMReport)
        local r0_9 = type(r0_5)
        if r0_9 == "string" and #r0_5 > 0 then
          bm.add_related_string("iis_parent_cmdline", r0_5, bm.RelatedStringBMReport)
        end
        r0_9 = pcall
        local r0_10 = bm_AddRelatedFileFromCommandLine
        local r0_11 = r0_1.command_line
        r0_9(r0_10, r0_11, nil, nil, 1)
        add_parents()
        r0_9 = mp
        r0_9 = r0_9.INFECTED
        return r0_9
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
