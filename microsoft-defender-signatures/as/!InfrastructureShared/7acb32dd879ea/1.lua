-- Threat: !InfrastructureShared
-- Name: 7acb32dd879ea
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_imagepath()
if r0_0 ~= nil and r0_0 ~= "" then
  local r0_1 = bm.get_current_process_startup_info()
  if r0_1 ~= nil and r0_1.command_line ~= nil and not (#r0_1.command_line < 20) then
    local r0_2 = r0_1.command_line
    local r0_3 = string.lower(r0_0)
    local r0_4 = string.lower(r0_2)
    local r0_5 = r0_3:sub(-8) == "\\cmd.exe"
    local r0_6 = r0_3
    local r0_7 = r0_6.sub
    r0_7 = r0_7(r0_6, -15)
    r0_7 = r0_7 == "\\powershell.exe" or r0_3:sub(-9) == "\\pwsh.exe"
    r0_6 = r0_5 or r0_7
    if r0_6 and #r0_2 >= 24 then
      local r0_8 = string.find(r0_4, "2>&1", 1, true)
      if r0_8 then
        local r0_9 = {}
        local r0_10, r0_11, r0_12 = string.gmatch(r0_4,
          "()%f[%w]echo%s+[\"']?(%x%x%x%x%x%x%x%x)[\"']?[;&%s]")
        for r0_13, r0_14 in r0_10, r0_11, r0_12 do
          local r0_15 = string.sub(r0_14, 1, 4)
          local r0_16 = r0_9[r0_15]
          if r0_16 == nil then
            r0_16 = {}
            r0_9[r0_15] = r0_16
          end
          r0_16[#r0_16 + 1] = { pos = r0_13, hex = r0_14 }
        end
        r0_10, r0_11, r0_12 = string.gmatch(r0_4,
          "()[;&]%s*echo%s+[\"']?(%x%x%x%x%x%x%x%x)(%x%x%x%x)%f[%W]")
        for r0_17, r0_18, r0_19 in r0_10, r0_11, r0_12 do
          local r0_20 = r0_9[r0_19]
          if r0_20 ~= nil then
            for r0_21 = 1, #r0_20 do
              local r0_22 = r0_20[r0_21]
              if r0_22.pos < r0_17 and r0_22.hex ~= r0_18 then
                TrackPidAndTechniqueBM("BM", "T1059", "AiServerAgentRecon")
                add_parents()
                return mp.INFECTED
              end
            end
          end
        end
      end
      local r0_23 = 0
      local r0_24, r0_25, r0_26 = string.gmatch(r0_4, "===[a-z0-9_ %-][a-z0-9_ %-]+===")
      for r0_27 in r0_24, r0_25, r0_26 do
        r0_23 = r0_23 + 1
      end
      if r0_23 >= 2 then
        local r0_28 = string.find(r0_4, "whoami", 1, true)
        r0_28 = r0_28
          or string.find(r0_4, "ipconfig", 1, true)
          or string.find(r0_4, "systeminfo", 1, true)
          or string.find(r0_4, "tasklist", 1, true)
          or string.find(r0_4, "net user", 1, true)
          or string.find(r0_4, "net localgroup", 1, true)
          or string.find(r0_4, "netstat", 1, true)
          or string.find(r0_4, "quser", 1, true)
          or string.find(r0_4, "qwinsta", 1, true)
          or string.find(r0_4, "sc query", 1, true)
          or string.find(r0_4, "icacls", 1, true)
          or string.find(r0_4, "schtasks /query", 1, true)
          or string.find(r0_4, "bitsadmin", 1, true)
          or string.find(r0_4, "wmic ", 1, true)
          or string.find(r0_4, "===dirc===", 1, true)
          or string.find(r0_4, "===ips===", 1, true)
          or string.find(r0_4, "===who===", 1, true)
          or string.find(r0_4, "===acldef===", 1, true)
        local r0_29 = string.find(r0_4, "git rev-parse", 1, true)
        if (not r0_29 or r0_28) and (r0_28 or string.find(r0_4, "hostname", 1, true)) then
          TrackPidAndTechniqueBM("BM", "T1059", "AiServerAgentRecon")
          add_parents()
          return mp.INFECTED
        end
      end
    end
    if r0_6 or r0_3:sub(-13) == "\\certutil.exe" then
      local r0_30 = string.gsub(r0_4, "/", "\\")
      local r0_31 = string.find(r0_30, "\\temp\\", 1, true)
      r0_31 = r0_31
        or string.find(r0_30, "\\tmp\\", 1, true)
        or string.find(r0_30, "\\users\\public\\", 1, true)
        or string.find(r0_30, "\\programdata\\", 1, true)
        or string.find(r0_30, "\\wwwroot\\", 1, true)
        or string.find(r0_30, "\\htdocs\\", 1, true)
        or string.find(r0_30, "\\webapps\\", 1, true)
        or string.find(r0_30, "\\inetpub\\", 1, true)
        or string.find(r0_30, "\\mssql\\", 1, true)
        or string.find(r0_4, "%temp%", 1, true)
        or string.find(r0_4, "$env:temp", 1, true)
      local r0_32 = string
      local r0_33 = r0_32.find(r0_30, "\\wwwroot\\", 1, true)
      r0_33 = r0_33
        or string.find(r0_30, "\\htdocs\\", 1, true)
        or string.find(r0_30, "\\webapps\\", 1, true)
        or string.find(r0_30, "\\inetpub\\", 1, true)
      local r0_34 = string
      local r0_35 = r0_34.find(r0_4, ".aspx", 1, true)
      r0_35 = r0_35
        or string.find(r0_4, ".ashx", 1, true)
        or string.find(r0_4, ".asmx", 1, true)
        or string.find(r0_4, ".jsp", 1, true)
        or string.find(r0_4, ".php", 1, true)
      local r0_36 = r0_35
        or string.find(r0_4, ".exe", 1, true)
        or string.find(r0_4, ".dll", 1, true)
        or string.find(r0_4, ".ps1", 1, true)
        or string.find(r0_4, ".bat", 1, true)
        or string.find(r0_4, ".cmd", 1, true)
      local r0_37 = string.find(r0_4, ".py.b64", 1, true)
      r0_37 = r0_37
        or string.find(r0_4, ".ps1.b64", 1, true)
        or string.find(r0_4, ".exe.b64", 1, true)
        or string.find(r0_4, ".dll.b64", 1, true)
        or string.find(r0_4, ".aspx.b64", 1, true)
        or string.find(r0_4, ".ashx.b64", 1, true)
        or string.find(r0_4, ".asmx.b64", 1, true)
        or string.find(r0_4, ".jsp.b64", 1, true)
        or string.find(r0_4, ".php.b64", 1, true)
        or string.find(r0_4, ".bat.b64", 1, true)
        or string.find(r0_4, ".cmd.b64", 1, true)
      local r0_38 = false
      local r0_39 = string.find(r0_4, "certutil", 1, true)
      r0_38 = r0_39
        and (string.find(r0_4, "-decode", 1, true) or string.find(r0_4, "/decode", 1, true))
        and (string.find(r0_4, ".b64", 1, true)
          or r0_33
          or r0_35
          or r0_31
            and (string.find(r0_4, "2>&1", 1, true) or string.find(r0_4, "chcp 437", 1, true)))
        and true
        or r0_38
      if not r0_38
        and (string.find(r0_4, "appendalltext", 1, true)
          or string.find(r0_4, "writealltext", 1, true)
          or string.find(r0_4, "add-content", 1, true))
        and string.find(r0_4, ".b64", 1, true)
        and (r0_31 or r0_37) then
        r0_38 = true
      end
      local r0_40 = r0_38
      if not r0_38 then
        local r0_41 = string.find(r0_4, "frombase64string", 1, true)
        r0_40 = r0_41
        if r0_41 then
          local r0_42, r0_43
          r0_43 = string.find(r0_4, "writeallbytes", 1, true)
          r0_42 = r0_43
          if not r0_43 then
            r0_42 = string.find(r0_4, "writealltext", 1, true)
          end
          r0_40 = r0_42
          if r0_42 then
            r0_40 = r0_36
            if r0_36 then
              local r0_44 = not (r0_35
                or string.find(r0_4, "writeall[a-z]+%s*%([^,%c]*\\posh%-ssh\\") == nil
                  and string.find(r0_4, "writeall[a-z]+%s*%([^,%c]*\\codex%-runtimes\\") == nil)
              r0_40 = not r0_44
            end
          end
        end
      end
      local r0_45 = r0_40
      if not r0_40 then
        r0_45 = r0_38
      end
      if r0_45 then
        TrackPidAndTechniqueBM("BM", "T1140", "AiServerB64Stage")
        add_parents()
        return mp.INFECTED
      end
    end
    local r0_46 = r0_3:sub(-11)
    r0_46 = r0_46 == "\\python.exe"
      or r0_3:sub(-12) == "\\python3.exe"
      or r0_3:sub(-12) == "\\pythonw.exe"
      or r0_3:sub(-7) == "\\py.exe"
    if (r0_6 or r0_46)
      and #r0_2 >= 24
      and string.find(r0_4, "b64decode", 1, true)
      and (string.find(r0_4, "exec(", 1, true) or string.find(r0_4, "compile(", 1, true)) then
      local r0_47 = r0_46
        or string.find(r0_3, "\\python", 1, true)
        or string.find(r0_4, "python", 1, true)
      local r0_48 = string.find(r0_4, '^%s*"?[^"%c]*python[0-9%.w]*%.?e?x?e?"?%s+%-m%s+pytest')
      r0_48 = r0_48 ~= nil
        or string.find(r0_4, '^%s*"?[^"%c]*python[0-9%.w]*%.?e?x?e?"?%s+%-m%s+ipykernel') ~= nil
        or string.find(r0_4,
            '^%s*"?[^"%c]*python[0-9%.w]*%.?e?x?e?"?%s+"?[^"%c]*\\site%-packages\\pip\\')
          ~= nil
      local r0_49 = r0_5
        and string.find(r0_4, '[/%s]c%s+"?[^"&|;%c]*ssh%.?e?x?e?"?%s+[^&|;%c]*batchmode=yes') ~= nil
        or string.find(r0_4,
            '^%s*"?[^"%c]*python[0-9%.w]*%.?e?x?e?"?%s+"?[^"%c]*%.py"?%s+[^%c]*%-o"?%s+"?batchmode=yes')
          ~= nil
      if r0_47 and not r0_48 and not r0_49 then
        TrackPidAndTechniqueBM("BM", "T1059.006", "AiServerPythonB64Exec")
        add_parents()
        return mp.INFECTED
      end
    end
    local r0_50 = r0_3:sub(-8)
    r0_50 = r0_50 == "\\csc.exe" or r0_5 and string.find(r0_4, "csc.exe", 1, true) ~= nil
    if r0_50 then
      local r0_51 = string.match
      r0_51 = r0_51(r0_4, '[/%-]out:"([^"]+)"') or string.match(r0_4, "[/%-]out:([^%s\"']+)")
      if r0_51 ~= nil then
        local r0_52 = string.gsub(r0_51, "/", "\\")
        local r0_53 = r0_52:sub(-4)
        r0_53 = r0_53 == ".exe"
          or r0_52:sub(-4) == ".dll" and string.find(r0_4, ".cs", 1, true) ~= nil
        local r0_54 = string
        local r0_55 = r0_54.find
        r0_55 = r0_55(r0_52, "\\windows\\temp\\", 1, true)
          or string.find(r0_52, "\\users\\public\\", 1, true)
          or string.find(r0_52, "\\appdata\\local\\temp\\", 1, true)
          or string.find(r0_52, "\\programdata\\", 1, true)
          or string.find(r0_52, "^[a-z]:\\temp\\") ~= nil
          or string.find(r0_52, "^[a-z]:\\tmp\\") ~= nil
          or string.find(r0_52, "%temp%", 1, true)
          or string.find(r0_52, "%tmp%", 1, true)
          or string.find(r0_52, "\\mssql\\", 1, true)
        local r0_56 = string
        local r0_57 = r0_56.find(r0_52, "temporary asp.net files", 1, true)
        r0_57 = r0_57
          or string.find(r0_52, "\\obj\\", 1, true)
          or string.find(r0_52, "\\bin\\debug\\", 1, true)
          or string.find(r0_52, "\\bin\\release\\", 1, true)
          or string.find(r0_52, "app_code", 1, true)
          or string.find(r0_52, "app_web_", 1, true)
        if r0_53 and r0_55 and not r0_57 then
          TrackPidAndTechniqueBM("BM", "T1027.004", "AiServerAdaptPrivEsc")
          add_parents()
          return mp.INFECTED
        end
      end
    end
    if r0_6 and string.find(r0_4, "assembly]::load(", 1, true) then
      local r0_58 = string.find(r0_4, "readallbytes", 1, true)
      r0_58 = r0_58
        or string.find(r0_4, "downloaddata", 1, true)
        or string.find(r0_4, "frombase64string", 1, true)
      local r0_59 = string.find(r0_4, "\\temp\\", 1, true)
      r0_59 = r0_59
        or string.find(r0_4, "\\users\\public\\", 1, true)
        or string.find(r0_4, "frombase64string", 1, true)
        or string.find(r0_4, "downloaddata", 1, true)
      if r0_58 and r0_59 then
        TrackPidAndTechniqueBM("BM", "T1620", "AiServerAdaptPrivEsc")
        add_parents()
        return mp.INFECTED
      end
    end
    local r0_60 = string.find(r0_4, "\\htdocs\\", 1, true)
    r0_60 = r0_60
      or string.find(r0_4, "\\wwwroot\\", 1, true)
      or string.find(r0_4, "\\inetpub\\", 1, true)
      or string.find(r0_4, "\\webapps\\", 1, true)
      or string.find(r0_4, "_sam.hiv", 1, true)
      or string.find(r0_4, "_sys.hiv", 1, true)
      or string.find(r0_4, "_sec.hiv", 1, true)
      or string.find(r0_4, "_lsa.hiv", 1, true)
      or string.find(r0_4, "_system.hiv", 1, true)
      or string.find(r0_4, "_security.hiv", 1, true)
      or string.find(r0_4, "_cache.hiv", 1, true)
    local r0_61 = r0_3
    if (r0_61:sub(-8) == "\\reg.exe" or r0_5)
      and string.find(r0_4, "save", 1, true)
      and (string.find(r0_4, "hklm\\sam", 1, true)
        or string.find(r0_4, "hklm\\system", 1, true)
        or string.find(r0_4, "hklm\\security", 1, true))
      and r0_60 then
      TrackPidAndTechniqueBM("BM", "T1003.002", "AiServerAdaptPrivEsc")
      add_parents()
      return mp.INFECTED
    end
    r0_61 = r0_3
    if (r0_61:sub(-13) == "\\esentutl.exe" or r0_5 and string.find(r0_4, "esentutl", 1, true) ~= nil)
      and (string.find(r0_4, "\\system32\\config\\", 1, true)
        or string.find(r0_4, "/vss", 1, true)
        or string.find(r0_4, "-vss", 1, true))
      and (string.find(r0_4, "/y", 1, true) or string.find(r0_4, "-y", 1, true))
      and r0_60 then
      TrackPidAndTechniqueBM("BM", "T1003.002", "AiServerAdaptPrivEsc")
      add_parents()
      return mp.INFECTED
    end
    if #r0_2 >= 32
      and r0_3:sub(-9) == "\\curl.exe"
      and not string.find(r0_4, '"messages"', 1, true)
      and not string.find(r0_4, "/v1/chat/completions", 1, true)
      and not string.find(r0_4, "/v1/responses", 1, true)
      and (string.find(r0_4, "http://", 1, true) or string.find(r0_4, "https://", 1, true)) then
      local r0_62 = false
      local r0_63, r0_64, r0_65 = string.gmatch(r0_4,
        "()%s%-(%a+)%s+[\"']?([a-z0-9%+/%=_][a-z0-9%+/%=_%-]+)")
      for r0_66, r0_67, r0_68 in r0_63, r0_64, r0_65 do
        if not r0_62
          and (r0_67 == "encodedcommand" or r0_67 == "enc" or r0_67 == "ec" or r0_67 == "e")
          and #r0_68 >= 64 then
          local r0_69 = r0_66 - 140
          r0_69 = r0_69 < 1 and 1 or r0_69
          local r0_70 = string.sub(r0_4, r0_69, r0_66)
          local r0_71 = string.find(r0_70, "powershell", 1, true)
          if r0_71 or string.find(r0_70, "pwsh", 1, true) then
            r0_62 = true
          end
        end
      end
      if r0_62 then
        TrackPidAndTechniqueBM("BM", "T1059.001", "AiServerWebStagingTool")
        add_parents()
        return mp.INFECTED
      end
    end
    if #r0_2 >= 32
      and r0_3:sub(-8) == "\\tar.exe"
      and not string.find(r0_4, "\\temp\\claude\\", 1, true)
      and not string.find(r0_4, "/temp/claude/", 1, true)
      and not string.find(r0_4, "scratchpad", 1, true) then
      local r0_72, r0_73 = " ", r0_2
      r0_72 = r0_72 .. r0_73 .. " "
      r0_73 = string
      if r0_73.find(r0_72, "%s%-[a-zA-Z]*x[a-zA-Z]*%s") ~= nil then
        local r0_74 = string.match(r0_72, '%s%-[a-zA-Z]*f[a-zA-Z]*%s+"([^"]+)"')
        r0_74 = r0_74
          or string.match(r0_72, "%s%-[a-zA-Z]*f[a-zA-Z]*%s+'([^']+)'")
          or string.match(r0_72, "%s%-[a-zA-Z]*f[a-zA-Z]*%s+([^%s\"']+)")
        local r0_75 = string.match(r0_72, '%s%-C%s+"([^"]+)"')
        r0_75 = r0_75
          or string.match(r0_72, "%s%-C%s+'([^']+)'")
          or string.match(r0_72, "%s%-C%s+([^%s\"']+)")
        if r0_74 ~= nil and r0_75 ~= nil then
          local r0_76 = string.gsub(string.lower(r0_74), "/", "\\")
          local r0_77 = string
          local r0_78 = r0_77.find(r0_76, "\\inetpub\\", 1, true)
          r0_78 = r0_78
            or string.find(r0_76, "\\wwwroot\\", 1, true)
            or string.find(r0_76, "\\htdocs\\", 1, true)
            or string.find(r0_76, "\\webapps\\", 1, true)
          local r0_79 = r0_76
          local r0_80 = r0_79.sub
          r0_80 = r0_80(r0_79, -4)
          r0_80 = r0_80 == ".zip"
            or r0_76:sub(-4) == ".tar"
            or r0_76:sub(-4) == ".tgz"
            or r0_76:sub(-3) == ".gz"
          r0_79 = string
          local r0_81 = r0_79.gsub(string.lower(r0_75), "/", "\\")
          local r0_82 = string
          local r0_83 = r0_82.find
          r0_83 = r0_83(r0_81, "\\windows\\temp", 1, true)
            or string.find(r0_81, "^[a-z]:\\temp") ~= nil
            or string.find(r0_81, "^[a-z]:\\tmp") ~= nil
            or string.find(r0_81, "\\users\\public", 1, true)
            or string.find(r0_81, "\\appdata\\local\\temp", 1, true)
            or string.find(r0_81, "\\programdata\\[^\\]+\\temp") ~= nil
            or string.find(r0_81, "%temp%", 1, true)
            or string.find(r0_81, "%tmp%", 1, true)
          if r0_78 and r0_80 and r0_83 then
            TrackPidAndTechniqueBM("BM", "T1560.001", "AiServerWebStagingTool")
            add_parents()
            return mp.INFECTED
          end
        end
      end
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
