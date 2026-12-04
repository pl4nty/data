-- Threat: !InfrastructureShared
-- Name: AgentDiscoveryCore
-- Type: 1

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

function AgentDiscoveryRun(p1_0)
  if p1_0 == "macos" then
    mp.set_mpattribute("MpDisableCaching")
  end
  local r1_0 = mp.GetScannedPPID()
  if r1_0 ~= nil and r1_0 ~= "" then
    local r1_1 = MpCommon.DoesProcessHaveAttribute(r1_0, "AIDiscovery:Agent")
      or MpCommon.DoesProcessHaveAttribute(r1_0, "inherit:AIDiscovery:Agent")
    if r1_1 then
      local r1_2 = MpCommon.DoesProcessHaveAttribute
      r1_2 = r1_2(r1_0, "AIDiscovery:Vendor")
        or MpCommon.DoesProcessHaveAttribute(r1_0, "inherit:AIDiscovery:Vendor")
      if r1_2 then
        return mp.CLEAN
      end
    end

    local function r1_3(p2_0)
      if p2_0 == nil then
        return ""
      end
      return string.lower(p2_0)
    end

    local function r1_4(p3_0, p3_1)
      local r3_0 = string.lower(p3_1)
      return function(p4_0)
        local r4_0 = string.find(r1_3(p3_0(p4_0)), r3_0, 1, true)
        return r4_0 ~= nil
      end
    end

    local function r1_5(p5_0, p5_1)
      local r5_0 = {}
      for r5_1, r5_2 in ipairs(p5_1) do
        r5_0[r5_1] = string.lower(r5_2)
      end
      return function(p6_0)
        local r6_0 = r1_3(p5_0(p6_0))
        for r6_1, r6_2 in ipairs(r5_0) do
          if string.find(r6_0, r6_2, 1, true) ~= nil then
            return true
          end
        end
        return false
      end
    end

    local function r1_6(p7_0, p7_1)
      local r7_0 = {}
      for r7_1, r7_2 in ipairs(p7_1) do
        r7_0[r7_1] = string.lower(r7_2)
      end
      return function(p8_0)
        local r8_0 = r1_3(p7_0(p8_0))
        for r8_1, r8_2 in ipairs(r7_0) do
          if string.find(r8_0, r8_2, 1, true) == nil then
            return false
          end
        end
        return true
      end
    end

    local function r1_7()
      return function()
        return true
      end
    end

    local function r1_8(p11_0)
      return p11_0.image_path
    end

    local function r1_9(p12_0)
      return p12_0.cmdline
    end

    local function r1_10(p13_0)
      return r1_4(r1_8, p13_0)
    end

    local function r1_11(p14_0)
      return r1_5(r1_8, p14_0)
    end

    local function r1_12(p15_0)
      return r1_4(r1_9, p15_0)
    end

    local function r1_13(p16_0)
      return r1_5(r1_9, p16_0)
    end

    local function r1_14(p17_0)
      return r1_6(r1_9, p17_0)
    end

    local r1_15 = nil
    if p1_0 == "macos" then
      local function r1_16(p18_0, p18_1)
        local r18_0 = #p18_0
        r18_0 = #p18_1 <= r18_0 and p18_0:sub(-#p18_1) == p18_1
        return r18_0
      end

      local function r1_17(p19_0, p19_1)
        return r1_16(r1_3(p19_0), string.lower(p19_1))
      end

      local function r1_18(p20_0)
        local r20_0 = {}
        local r20_1, r20_2, r20_3 = {}, 1, nil
        while #p20_0 >= r20_2 do
          local r20_4 = p20_0:sub(r20_2, r20_2)
          if r20_3 == nil then
            if r20_4 == "'" or r20_4 == '"' then
              r20_3 = r20_4
              r20_2 = r20_2 + 1
            elseif r20_4:match("%s") == nil then
              r20_1[#r20_1 + 1] = r20_4
              r20_2 = r20_2 + 1
            else
              if #r20_1 > 0 then
                r20_0[#r20_0 + 1] = table.concat(r20_1)
                r20_1 = {}
              end
              r20_2 = r20_2 + 1
            end
          elseif r20_4 == "\\"
            and #p20_0 > r20_2
            and (p20_0:sub(r20_2 + 1, r20_2 + 1) == r20_3 or p20_0:sub(r20_2 + 1, r20_2 + 1) == "\\") then
            r20_1[#r20_1 + 1] = p20_0:sub(r20_2 + 1, r20_2 + 1)
            r20_2 = r20_2 + 2
          elseif r20_4 == r20_3 then
            r20_3 = nil
            r20_2 = r20_2 + 1
          else
            r20_1[#r20_1 + 1] = r20_4
            r20_2 = r20_2 + 1
          end
        end
        if #r20_1 > 0 then
          r20_0[#r20_0 + 1] = table.concat(r20_1)
        end
        return r20_0
      end

      local function r1_19(p21_0)
        return p21_0:match("([^/]+)$") or ""
      end

      local function r1_20(p22_0)
        local r22_0 = r1_3(p22_0)
        if r22_0 ~= "python" and r22_0 ~= "python3" then
          local r22_1 = r22_0:match("^python3%.(%d+)$")
          local r22_2 = not (r22_1 == nil or not (tonumber(r22_1) <= 2147483647))
          return r22_2
        end
        return true
      end

      local r1_21 = { ["-u"] = true, ["-B"] = true, ["-s"] = true, ["-E"] = true, ["-I"] = true }
      local r1_22 = {
        ["--expose-gc"] = true, ["--use-system-ca"] = true, ["--no-warnings"] = true,
        ["--enable-source-maps"] = true, ["--experimental-strip-types"] = true
      }

      local function r1_23(p23_0, p23_1)
        local r23_0 = 2
        while #p23_0 >= r23_0 do
          local r23_1 = p23_0[r23_0]
          if r23_1 == "--" then
            r23_0 = r23_0 + 1
            if #p23_0 < r23_0 then
              return nil
            end
            return r23_0
          end
          local r23_2 = nil
          if p23_1 then
            r23_2 = r1_21[r23_1]
          else
            local r23_3 = r1_22[r23_1]
            if r23_3 then
              r23_2 = r23_3
            else
              r23_2 = r23_1:sub(1, #"--max-old-space-size=") == "--max-old-space-size="
            end
          end
          if not r23_2 then
            if p23_1 and r23_1 == "-m" then
              return r23_0
            end
            if r23_1:sub(1, 1) == "-" then
              return nil
            end
            return r23_0
          end
          r23_0 = r23_0 + 1
        end
        return nil
      end

      local function r1_24(p24_0, p24_1)
        local r24_0 = r1_18(p24_0.cmdline or "")
        if #r24_0 < 2 then
          return nil
        end
        local r24_1 = r1_19(r24_0[1])
        if p24_1 then
          if not r1_20(r24_1) then
            return nil
          end
        elseif r24_1 ~= "node" and r24_1 ~= "bun" then
          return nil
        end
        local r24_2 = r1_23(r24_0, p24_1)
        if r24_2 == nil then
          return nil
        end
        return r24_0, r24_2
      end

      local function r1_25(p25_0)
        if p25_0.parent_context_loaded then
          return p25_0.parent_context
        end
        p25_0.parent_context_loaded = true
        local r25_0 = p25_0.parent
        if r25_0 ~= nil and r25_0.image_path ~= nil and r25_0.image_path ~= "" then
          local r25_1 = r25_0.ppid
          local r25_2 = ""
          local r25_3 = {}
          if r25_1 ~= nil and r25_1 ~= "" then
            local r25_4 = mp.GetProcessCommandLine(r25_1)
            r25_2 = r25_4 or ""
            r25_4 = mp
            r25_4 = r25_4.GetParentProcInfo
            r25_4 = r25_4(r25_1)
            if r25_4 then
              r25_3 = r25_4
            else
              r25_2, r25_3 = r25_2, {}
            end
          end
          p25_0.parent_context = { image_path = r25_0.image_path, cmdline = r25_2, parent = r25_3 }
          return p25_0.parent_context
        end
        return nil
      end

      local function r1_26(p26_0)
        if p26_0 ~= nil and p26_0:match("^%d[%d%.]*%d$") ~= nil then
          local r26_0, r26_1 = 0, p26_0
          r26_1 = r26_1 .. "."
          local r26_2, r26_3, r26_4 = r26_1:gmatch("(.-)%.")
          for r26_5 in r26_2, r26_3, r26_4 do
            if r26_5 == "" or r26_5:match("^%d+$") == nil or tonumber(r26_5) > 2147483647 then
              return false
            end
            r26_0 = r26_0 + 1
          end
          return r26_0 >= 2 and r26_0 <= 4
        end
        return false
      end

      local function r1_27(p27_0, p27_1)
        return r1_26(p27_1)
          and r1_10("/.local/share/claude/versions/")(p27_0)
          and r1_17(p27_0.image_path, "/" .. p27_1)
      end

      local function r1_28(p28_0, p28_1)
        local r28_0 = r1_3(p28_0.cmdline)
        local r28_1 = "application." .. string.lower(p28_1) .. "."
        local r28_2 = r28_0:find(r28_1, 1, true)
        if r28_2 == nil then
          return false
        end
        local r28_3 = r28_2 + #r28_1
        return #r28_0 >= r28_3 and r28_0:sub(r28_3, r28_3):match("%d") ~= nil
      end

      local function r1_29(p29_0)
        local r29_0 = r1_3(p29_0)
        local r29_1 = r29_0 == "@deepseek-ai/dsh"
          or r29_0:sub(1, #"@deepseek-ai/dsh" + 1) == "@deepseek-ai/dsh" .. "@"
            and #"@deepseek-ai/dsh" + 1 < #r29_0
        return r29_1
      end

      local function r1_30(p30_0, p30_1)
        local r30_0 = r1_3(p30_0)
        return r30_0 == p30_1 or r1_16(r30_0, "/" .. p30_1) or r1_16(r30_0, "\\" .. p30_1)
      end

      local function r1_31(p31_0)
        local r31_0 = r1_3(p31_0)
        local r31_1 = r31_0 == "--check"
          or r31_0 == "-c"
          or r31_0 == "--eval"
          or r31_0:sub(1, #"--eval=") == "--eval="
          or r31_0 == "-e"
          or r31_0:sub(1, 2) == "-e" and #r31_0 > 2
          or r31_0 == "--print"
          or r31_0:sub(1, #"--print=") == "--print="
          or r31_0 == "-p"
          or r31_0:sub(1, 2) == "-p" and #r31_0 > 2
        return r31_1
      end

      local function r1_32(p32_0)
        local r32_0 = {
          "/node_modules/@deepseek-ai/dsh/lib/bin.js",
          "\\node_modules\\@deepseek-ai\\dsh\\lib\\bin.js",
          "/node_modules/@deepseek-ai/dsh/lib/scrubbed.js",
          "\\node_modules\\@deepseek-ai\\dsh\\lib\\scrubbed.js"
        }
        for r32_1, r32_2 in ipairs(r32_0) do
          if r1_17(p32_0, r32_2) then
            return true
          end
        end
        return false
      end

      local function r1_33(p33_0)
        local r33_0 = r1_18(p33_0.cmdline or "")
        if #r33_0 == 0 then
          return false
        end
        for r33_1, r33_2 in ipairs(r33_0) do
          if r1_30(r33_2, "npx") and r33_1 + 1 <= #r33_0 and r1_29(r33_0[r33_1 + 1]) then
            return true
          end
          if r1_30(r33_2, "pnpm")
            and r33_1 + 2 <= #r33_0
            and r1_3(r33_0[r33_1 + 1]) == "dlx"
            and r1_29(r33_0[r33_1 + 2]) then
            return true
          end
        end
        if not (#r33_0 < 2) and r1_30(r33_0[1], "node") then
          for r33_3 = 2, #r33_0 do
            if r1_31(r33_0[r33_3]) or r1_32(r33_0[r33_3]) then

            end
          end
          return false
        end
        return false
      end

      local function r1_34(p34_0)
        return r1_11({
            "/.amp/bin/amp", "/Cellar/ampcode/", "/node_modules/@ampcode/cli/",
            "/node_modules/@sourcegraph/amp/"
          })(p34_0)
      end

      local r1_35 = {
        " gateway", " agent", " onboard", " status", " channels", " cron", " provider", " --help",
        " --version"
      }

      local function r1_36(p35_0)
        local r35_0, r35_1 = r1_24(p35_0, true)
        if r35_0 == nil then
          return false
        end
        local r35_2 = r35_0[r35_1]
        if r35_2 == "-m" then
          local r35_3 = r35_1 + 1 <= #r35_0 and r35_0[r35_1 + 1] == "nanobot"
          return r35_3
        end
        if r1_16(r35_2, "/bin/nanobot") then
          local r35_4 = r1_3(p35_0.cmdline)
          for r35_5, r35_6 in ipairs(r1_35) do
            if r35_4:find(r35_6, 1, true) ~= nil then
              return true
            end
          end
          return false
        end
        return false
      end

      local function r1_37(p36_0)
        return p36_0 == "/opt/hermes/.venv/bin/hermes"
          or r1_16(p36_0, "/.hermes/hermes-agent/venv/bin/hermes")
          or r1_16(p36_0, "/.hermes/hermes-agent/.venv/bin/hermes")
          or r1_16(p36_0, "/venv/bin/hermes") and p36_0:find("/.hermes/installs/", 1, true) ~= nil
      end

      local function r1_38(p37_0, p37_1)
        while #p37_0 >= p37_1 do
          local r37_0 = p37_0[p37_1]
          if r37_0 == "--profile" or r37_0 == "-p" then
            p37_1 = p37_1 + 1
            if #p37_0 < p37_1 then
              return false
            end
            p37_1 = p37_1 + 1
          else
            if r37_0:sub(1, #"--profile=") ~= "--profile=" then
              break
            end
            p37_1 = p37_1 + 1
          end
        end
        local r37_1 = p37_1 + 1
        if not (#p37_0 < r37_1) and p37_0[p37_1] == "gateway" and p37_0[p37_1 + 1] == "run" then
          for r37_2 = p37_1 + 2, #p37_0 do
            if p37_0[r37_2] == "--help" or p37_0[r37_2] == "-h" then
              return false
            end
          end
          return true
        end
        return false
      end

      local function r1_39(p38_0)
        local r38_0, r38_1 = r1_24(p38_0, true)
        if r38_0 == nil then
          return false
        end
        if r38_0[r38_1] == "-m" then
          r38_1 = r38_1 + 1
          return #r38_0 >= r38_1 and r38_0[r38_1] == "hermes_cli.main" and r1_38(r38_0, r38_1 + 1)
        end
        return r1_37(r38_0[r38_1]) and r1_38(r38_0, r38_1 + 1)
      end

      local r1_40 = { "-linux-x86_64", "-linux-aarch64" }

      local function r1_41(p39_0)
        local r39_0 = r1_3(p39_0.image_path)
        if r39_0:find("/.grok/bin/", 1, true) == nil then
          if r39_0:find("/.grok/downloads/", 1, true) == nil then
            return false
          end
          for r39_1, r39_2 in ipairs(r1_40) do
            if r1_16(r39_0, r39_2) then
              return true
            end
          end
          return false
        end
        return true
      end

      local function r1_42(p40_0)
        local r40_0 = r1_3(p40_0)
        if r40_0:sub(1, #"grok-") == "grok-" then
          for r40_1, r40_2 in ipairs(r1_40) do
            if r1_16(r40_0, r40_2) then
              return true
            end
          end
          local r40_3 = r1_26
          local r40_4 = p40_0.sub
          return r40_3(r40_4(p40_0, #"grok-" + 1))
        end
        return false
      end

      local function r1_43(p41_0)
        local r41_0, r41_1 = r1_24(p41_0, false)
        if r41_0 ~= nil and not (#r41_0 < r41_1 + 1) then
          if r41_0[r41_1]:sub(1, 1) == "/" then
            return r41_0[r41_1], r41_0[r41_1 + 1]
          end
          return nil
        end
        return nil
      end

      local function r1_44(p42_0)
        return r1_3(r1_19(p42_0.image_path)) == "qwen-code-desktop"
          and r1_16(p42_0.image_path, "/usr/bin/qwen-code-desktop")
      end

      local function r1_45(p43_0)
        local r43_0, r43_1 = r1_43(p43_0)
        if r43_0 == nil then
          return false
        end
        local r43_2 = r1_25(p43_0)
        if r43_1 == "serve" and r1_16(r43_0, "/lib/cli-entry.js") then
          return r43_2 ~= nil and r1_44(r43_2)
        end
        if r43_1 == "--acp" and r1_16(r43_0, "/lib/cli.js") and r43_2 ~= nil then
          local r43_3 = r1_25(r43_2)
          if r43_3 ~= nil and r1_44(r43_3) then
            local r43_4, r43_5 = r1_43(r43_2)
            if r43_4 ~= nil and r43_5 == "serve" and r1_16(r43_4, "/lib/cli-entry.js") then
              local r43_6 = r43_4.sub
              r43_6 = r43_6(r43_4, 1, #r43_4 - #"cli-entry.js") .. "cli.js"
              r43_6 = r43_0 == r43_6
              return r43_6
            end
            return false
          end
          return false
        end
        return false
      end

      local function r1_46(p44_0)
        local r44_0 = r1_3(p44_0.cmdline)
        local r44_1 = r44_0:find("qwen-code", 1, true)
        if r44_1 == nil
          or r44_0:find("cli.js", 1, true) == nil and r44_0:find("cli-entry.js", 1, true) == nil then
          r44_1 = false
        else
          r44_1 = not r1_45(p44_0)
        end
        return r44_1
      end

      local r1_47 = { node = true, bun = true, ["cursor-agent"] = true, agent = true }

      local function r1_48(p45_0, p45_1)
        local r45_0 = {
          ["--api-key"] = true, ["--endpoint"] = true, ["--model"] = true, ["--workspace"] = true,
          ["--mode"] = true, ["--output-format"] = true, ["--header"] = true, ["-H"] = true,
          ["--worker-dir"] = true, ["--name"] = true
        }
        local r45_1 = {
          status = true, whoami = true, about = true, models = true, login = true, logout = true,
          ls = true, ["--help"] = true, ["-h"] = true, ["--version"] = true, ["-v"] = true,
          ["--list-models"] = true, ["cleanup-install-versions"] = true, update = true
        }
        while #p45_0 >= p45_1 do
          local r45_2 = p45_0[p45_1]
          if r45_0[r45_2] then
            p45_1 = p45_1 + 1
            if #p45_0 < p45_1 then
              return false
            end
          elseif r45_2 == "--resume" then
            p45_1 = p45_1 + 1
          else
            if r45_1[r45_2] then
              return false
            end
            if r45_2 == "-p" or r45_2 == "--print" then
              return true
            end
            if r45_2:sub(1, 1) ~= "-" then
              return true
            end
          end
          p45_1 = p45_1 + 1
        end
        return true
      end

      local function r1_49(p46_0)
        local r46_0 = p46_0.image_path
        if r1_16(r46_0, "/node")
          and (r46_0:find("/cursor-agent/versions/", 1, true) ~= nil
            or r46_0:find("/cursor-agent-storage/versions/", 1, true) ~= nil) then
          local r46_1 = r1_18(p46_0.cmdline or "")
          if #r46_1 < 2 then
            return false
          end
          local r46_2 = r1_19(r46_1[1])
          if r1_47[r46_2] then
            local r46_3 = r1_23(r46_1, false)
            if r46_3 == nil then
              return false
            end
            local r46_4 = r46_0.sub
            r46_4 = r46_4(r46_0, 1, #r46_0 - #"node") .. "index.js"
            local r46_5 = r46_1[r46_3] == r46_4 and r1_48(r46_1, r46_3 + 1)
            return r46_5
          end
          return false
        end
        return false
      end

      local function r1_50(p47_0)
        local r47_0, r47_1 = r1_24(p47_0, false)
        if r47_0 ~= nil and not (#r47_0 < r47_1 + 1) then
          local r47_2 = r47_0[r47_1]
          return r47_0[r47_1 + 1] == "gateway"
            and (r1_16(r47_2, "/openclaw/openclaw.mjs") or r1_16(r47_2, "/openclaw/dist/index.js"))
        end
        return false
      end

      local function r1_51(p48_0)
        local r48_0, r48_1 = r1_24(p48_0, false)
        return r48_0 ~= nil
          and r1_16(r48_0[r48_1], "/node_modules/@oh-my-pi/pi-coding-agent/dist/cli.js")
      end

      local function r1_52(p49_0)
        if r1_11({
            "/.vscode/extensions/kilocode.kilo-code-",
            "/.vscode-server/extensions/kilocode.kilo-code-"
          })(p49_0) then
          local r49_0 = r1_18(p49_0.cmdline or "")
          return #r49_0 > 1 and r49_0[2] == "serve"
        end
        return false
      end

      local function r1_53(p50_0)
        local r50_0 = r1_3(p50_0.image_path)
        return r50_0:find(".app/", 1, true) == nil and r50_0:find(".app.", 1, true) == nil
      end

      local r1_54 = r1_7()
      local r1_55 = {}
      local r1_56 = {}
      local r1_57 = {
        name = "buzz", vendor = "block", atid = "7967a5c1-2f53-7a8d-7f80-b518bfecfbfb"
      }
      local r1_58 = r1_10
      r1_58 = r1_58("/Buzz.app/Contents/MacOS/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["buzz-desktop"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "claude_desktop", vendor = "anthropic", atid = "2c8b82c4-d647-5bb0-036f-b97b3e7ba2eb"
      }
      r1_58 = r1_11
      r1_58 = r1_58({ "/Applications/Claude.app/", "/Applications/Utilities/Claude.app/" })
      r1_57.check = r1_58
      r1_58 = {
        name = "claude_code", vendor = "anthropic", atid = "10bea2a8-665b-0c5c-9c9f-8c92dc2ea294",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.claude = r1_56
      r1_56 = {}
      r1_57 = {
        name = "claude_desktop", vendor = "anthropic", atid = "2c8b82c4-d647-5bb0-036f-b97b3e7ba2eb"
      }

      function r1_58(p51_0)
        return r1_28(p51_0, "com.anthropic.claudefordesktop")
      end

      r1_57.check = r1_58
      r1_58 = {}
      r1_58.name = "copilot-app"
      r1_58.vendor = "github"
      r1_58.atid = "5ec25d49-edd4-8e8e-05ad-4cc2e2862849"

      function r1_58.check(p52_0)
        return r1_28(p52_0, "com.github.githubapp")
      end

      local r1_59 = {
        name = "codex_desktop", vendor = "openai", atid = "6e9f6e7e-6603-d645-8bab-35cbca16b961",
        check = function(p53_0)
          return r1_28(p53_0, "com.openai.codex")
        end
      }
      local r1_60 = {
        name = "warp", vendor = "warp", atid = "042a770a-3392-59c2-8d1e-38af2d17f8dd",
        check = function(p54_0)
          return r1_28(p54_0, "dev.warp.warp-stable")
        end
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_56[3] = r1_59
      r1_56[4] = r1_60
      r1_55.xpcproxy = r1_56
      r1_56 = {}
      r1_57 = {
        name = "claude_code", vendor = "anthropic", atid = "10bea2a8-665b-0c5c-9c9f-8c92dc2ea294"
      }
      r1_58 = r1_10
      r1_59 = "/@anthropic-ai/claude-code/bin/"
      r1_58 = r1_58(r1_59)
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["claude.exe"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "gemini_cli", vendor = "google", atid = "56b0b430-e1f2-1f5d-3afc-c239777988fb"
      }
      r1_58 = r1_13
      r1_58 = r1_58({
          "/bin/gemini", "/node_modules/.bin/gemini", "/@google/gemini-cli/dist/index.js",
          "/@google/gemini-cli/dist/index.cjs"
        })
      r1_57.check = r1_58
      r1_58 = {
        name = "deepseek_harness", vendor = "deepseek",
        atid = "37a87c3e-3193-7d5c-50e3-6eefc17d0544", check = r1_33
      }
      r1_59 = {
        name = "openclaw", vendor = "openclaw", atid = "44609225-a725-6933-2176-4f6fe91cd344"
      }
      r1_60 = r1_12
      r1_60 = r1_60("/bin/openclaw")
      r1_59.check = r1_60
      r1_60 = { name = "pi", vendor = "earendil", atid = "e3f0fbe2-6cbb-fb95-e657-7db8036b3969" }
      local r1_61 = r1_14
      r1_61 = r1_61({ "earendil-works", "pi-coding-agent", "cli.js" })
      r1_60.check = r1_61
      r1_61 = {
        name = "qwen_code_desktop", vendor = "alibaba",
        atid = "afbfbc39-084a-e873-47e1-9e6f2e4ff703", check = r1_45
      }
      local r1_62 = {
        name = "qwen_code", vendor = "alibaba", atid = "7c5b6d96-036c-1311-cd08-bd735af44b7c",
        check = r1_46
      }
      local r1_63 = {
        name = "cursor", vendor = "anysphere", atid = "3eca39de-0876-1095-8b7f-83e0cbd106d3",
        check = r1_49
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_56[3] = r1_59
      r1_56[4] = r1_60
      r1_56[5] = r1_61
      r1_56[6] = r1_62
      r1_56[7] = r1_63
      r1_56[8] = {
        name = "openclaw", vendor = "openclaw", atid = "44609225-a725-6933-2176-4f6fe91cd344",
        check = r1_50
      }
      r1_56[9] = {
        name = "oh_my_pi", vendor = "stencil", atid = "538c5848-9edb-7e10-f9ee-608f4c774f66",
        check = r1_51
      }
      r1_55.node = r1_56
      r1_56 = {}
      r1_57 = {
        name = "amp_cli", vendor = "amp", atid = "e56d2b11-35ae-a482-25eb-9b25a9c788be",
        check = r1_34
      }
      r1_56[1] = r1_57
      r1_55.amp = r1_56
      r1_56 = {}
      r1_57 = {
        name = "amp_cli", vendor = "amp", atid = "e56d2b11-35ae-a482-25eb-9b25a9c788be",
        check = r1_34
      }
      r1_56[1] = r1_57
      r1_55["amp.exe"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "copilot", vendor = "microsoft", atid = "4db2e094-6283-e752-635e-c889ed8bb45b"
      }
      r1_58 = r1_10
      r1_59 = "/Applications/Copilot.app/"
      r1_58 = r1_58(r1_59)
      r1_57.check = r1_58
      r1_58 = {}
      r1_58.name = "copilot-cli"
      r1_58.vendor = "github"
      r1_58.atid = "cb8219f6-4821-44ed-6106-155582bf0efe"

      function r1_58.check(p55_0)
        return not r1_10(".app/")(p55_0)
      end

      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.copilot = r1_56
      r1_56 = {}
      r1_57 = {
        name = "openclaw", vendor = "openclaw", atid = "44609225-a725-6933-2176-4f6fe91cd344",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_55.openclaw = r1_56
      r1_56 = {}
      r1_57 = {
        name = "copilot-app", vendor = "github", atid = "5ec25d49-edd4-8e8e-05ad-4cc2e2862849"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/GitHub Copilot.app")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.github = r1_56
      r1_56 = {}
      r1_57 = {
        name = "chatgpt_desktop", vendor = "openai", atid = "aeb0118e-cfba-0538-1d7e-8708121db057"
      }
      r1_58 = r1_11
      r1_58 = r1_58({ "/Applications/ChatGPT.app/", "/Applications/ChatGPT.localized/ChatGPT.app/" })
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.chatgpt = r1_56
      r1_56 = {}
      r1_57 = {
        name = "chatgpt_classic", vendor = "openai", atid = "0781d08d-1077-e9e6-1b38-66dcc97eda7f"
      }
      r1_58 = r1_11
      r1_58 = r1_58({
          "/Applications/ChatGPT Classic.app/",
          "/Applications/ChatGPT Classic.localized/ChatGPT Classic.app/",
          "/Applications/ChatGPT (Classic).app/"
        })
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["chatgpt classic"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "codex_desktop", vendor = "openai", atid = "6e9f6e7e-6603-d645-8bab-35cbca16b961"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/Codex.app")
      r1_57.check = r1_58
      r1_58 = {
        name = "codex_cli", vendor = "openai", atid = "af30b4b6-d6da-2414-2f26-d47b502ac273",
        check = r1_53
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.codex = r1_56
      r1_56 = {}
      r1_57 = {
        name = "nanobot", vendor = "nanobot", atid = "126ae904-efec-59e7-0f2d-4e93fcae3f12",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_55.nanobot = r1_56
      r1_56 = {}
      r1_57 = {
        name = "nanobot", vendor = "nanobot", atid = "126ae904-efec-59e7-0f2d-4e93fcae3f12",
        check = r1_36
      }
      r1_58 = {
        name = "hermes_agent", vendor = "nous_research",
        atid = "d35c32e8-71ba-a7cd-0603-7d8fd6aa1fb6", check = r1_39
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.python = r1_56
      r1_56 = {}
      r1_57 = {
        name = "nanobot", vendor = "nanobot", atid = "126ae904-efec-59e7-0f2d-4e93fcae3f12",
        check = r1_36
      }
      r1_58 = {
        name = "hermes_agent", vendor = "nous_research",
        atid = "d35c32e8-71ba-a7cd-0603-7d8fd6aa1fb6", check = r1_39
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.python3 = r1_56
      r1_56 = {}
      r1_57 = {
        name = "zeroclaw", vendor = "zeroclaw", atid = "57e1a240-bfdb-e794-cce1-f1d5ae4042a7",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_55.zeroclaw = r1_56
      r1_56 = {}
      r1_57 = {
        name = "opencode", vendor = "anoma", atid = "0c813329-4c65-a125-88b5-195c07a8dce8",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_55["opencode.exe"] = r1_56
      r1_56 = {}
      r1_57 = { name = "opencode", vendor = "anoma", atid = "0c813329-4c65-a125-88b5-195c07a8dce8" }
      r1_58 = r1_10
      r1_58 = r1_58("/.opencode/bin/")
      r1_57.check = r1_58
      r1_58 = {
        name = "opencode", vendor = "anoma", atid = "0c813329-4c65-a125-88b5-195c07a8dce8",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.opencode = r1_56
      r1_56 = {}
      r1_57 = {
        name = "clawpilot", vendor = "microsoft", atid = "c7a6c8ab-8ac0-1b9d-4504-7b5e37bf7360"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/Clawpilot.app")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.clawpilot = r1_56
      r1_56 = {}
      r1_57 = {
        name = "scout", vendor = "microsoft", atid = "43849c25-a0cc-bcbe-bb98-a7c126573fe5",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_55["microsoft scout"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "antigravity_desktop", vendor = "google",
        atid = "a2766fb1-60b1-8a68-c6f5-4bc79a1c70c5"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/Antigravity.app")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.antigravity = r1_56
      r1_56 = {}
      r1_57 = {
        name = "antigravity_desktop", vendor = "google",
        atid = "a2766fb1-60b1-8a68-c6f5-4bc79a1c70c5"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/Antigravity.app/")
      r1_57.check = r1_58
      r1_58 = {
        name = "antigravity_ide", vendor = "google", atid = "a7eae699-e4aa-7616-978c-92d8e2a33ee1"
      }
      r1_59 = r1_10
      r1_60 = "/Applications/Antigravity IDE.app"
      r1_59 = r1_59(r1_60)
      r1_58.check = r1_59
      r1_59 = {
        name = "windsurf", vendor = "cognition", atid = "d8564ebd-b97b-6ffc-cba9-c5bbe5a18309"
      }
      r1_60 = r1_10
      r1_61 = "/Applications/Windsurf.app/"
      r1_60 = r1_60(r1_61)
      r1_59.check = r1_60
      r1_60 = {
        name = "kiro_ide", vendor = "amazon", atid = "d71c6a23-52bd-4a1a-24b5-1eb0447d09ac"
      }
      r1_61 = r1_10
      r1_62 = "/Kiro.app/"
      r1_61 = r1_61(r1_62)
      r1_60.check = r1_61
      r1_61 = {
        name = "trae_ide", vendor = "bytedance", atid = "d625b5c7-cd06-af35-0873-7ee79377aab3"
      }
      r1_62 = r1_10
      r1_63 = "/Trae.app/"
      r1_62 = r1_62(r1_63)
      r1_61.check = r1_62
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_56[3] = r1_59
      r1_56[4] = r1_60
      r1_56[5] = r1_61
      r1_55.electron = r1_56
      r1_56 = {}
      r1_57 = {
        name = "antigravity_desktop", vendor = "google",
        atid = "a2766fb1-60b1-8a68-c6f5-4bc79a1c70c5"
      }
      r1_58 = r1_11
      r1_59 = {
        "/Antigravity.app/Contents/Resources/bin/", "/Antigravity 2.app/Contents/Resources/bin/"
      }
      r1_62 = nil
      r1_58 = r1_58(r1_59)
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.language_server = r1_56
      r1_56 = {}
      r1_57 = {
        name = "antigravity_ide", vendor = "google", atid = "a7eae699-e4aa-7616-978c-92d8e2a33ee1"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Antigravity IDE.app/Contents/Frameworks/Antigravity IDE Helper (Plugin).app/Contents/MacOS/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["antigravity ide helper (plugin)"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "antigravity_cli", vendor = "google", atid = "3c4c2d83-a35a-3670-5f28-667af70c1943"
      }
      r1_58 = r1_11
      r1_58 = r1_58({ "/.local/bin/", "/.gemini/bin/" })
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.agy = r1_56
      r1_56 = {}
      r1_57 = {
        name = "windsurf", vendor = "cognition", atid = "d8564ebd-b97b-6ffc-cba9-c5bbe5a18309"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/Windsurf.app")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.windsurf = r1_56
      r1_56 = {}
      r1_57 = {
        name = "cline_cli", vendor = "cline", atid = "55a4771d-2f95-718d-5cd1-bba61fa2f1b8"
      }

      function r1_58(p56_0)
        return r1_11({ "/node_modules/cline/", "/Cellar/cline/" })(p56_0)
          or r1_10("/node_modules/@cline/cli-")(p56_0) and r1_10("/bin/cline")(p56_0)
      end

      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.cline = r1_56
      r1_56 = {}
      r1_57 = {
        name = "cortex_code", vendor = "snowflake", atid = "dcc73620-fefb-0113-5cd1-7a01f3cf73e6"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Cortex Code.app/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["cortex code"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "cortex_code_cli", vendor = "snowflake",
        atid = "d9945ae2-6076-0e51-e51d-70fc5bad1e0f"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/.local/share/cortex/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.cortex = r1_56
      r1_56 = {}
      r1_57 = {
        name = "devin_desktop", vendor = "cognition", atid = "cd80d41c-351a-4699-d9a5-1537c0a463a1"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Devin.app/Contents/MacOS/")
      r1_57.check = r1_58
      r1_58 = {
        name = "devin_cli", vendor = "cognition", atid = "bfa63e17-ccf0-0de3-ed25-215ae4527006"
      }
      r1_59 = r1_11
      r1_60 = {
        "/Caskroom/devin-cli/", "/devin/cli/bin/", "/extensions/windsurf/devin/bin/",
        "/devin/cli/_versions/"
      }
      r1_59 = r1_59(r1_60)
      r1_58.check = r1_59
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.devin = r1_56
      r1_56 = {}
      r1_57 = {
        name = "devin_desktop", vendor = "cognition", atid = "cd80d41c-351a-4699-d9a5-1537c0a463a1"
      }
      r1_58 = r1_10
      r1_59 = "/Devin.app/Contents/"
      r1_58 = r1_58(r1_59)
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["devin helper (plugin)"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "devin_desktop", vendor = "cognition", atid = "cd80d41c-351a-4699-d9a5-1537c0a463a1"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Devin.app/Contents/Resources/app/extensions/windsurf/bin/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.language_server_macos_arm = r1_56
      r1_56 = {}
      r1_57 = {
        name = "foundry_local", vendor = "microsoft", atid = "22d30330-3342-f4a1-fcb2-43c37b022e88"
      }
      r1_58 = r1_11
      r1_58 = r1_58({ "/foundrylocal/", "/foundry-cli/", "/.local/opt/foundry-cli-osx-arm64/bin/" })
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.foundry = r1_56
      r1_56 = {}
      r1_57 = {
        name = "foundry_local", vendor = "microsoft", atid = "22d30330-3342-f4a1-fcb2-43c37b022e88"
      }
      r1_58 = r1_11
      r1_58 = r1_58({ "/foundrylocal/", "/foundry-cli/", "/.local/opt/foundry-cli-osx-arm64/bin/" })
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.foundrylocald = r1_56
      r1_56 = {}
      r1_57 = {
        name = "goose_desktop", vendor = "aaif", atid = "b8aa1ea2-52af-4283-bf53-eb3dfa909a86"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Goose.app/")
      r1_57.check = r1_58
      r1_58 = { name = "goose_cli", vendor = "aaif", atid = "97483b0c-ca4a-e4b3-b54f-1354157f10e6" }
      r1_59 = r1_11
      r1_59 = r1_59({ "/Cellar/goose/", "/.local/bin/" })
      r1_58.check = r1_59
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.goose = r1_56
      r1_56 = {}
      r1_57 = {
        name = "grok_build", vendor = "spacexai", atid = "b89f05f1-1b66-9cdf-2b1d-4a684b2442a7"
      }

      function r1_58(p57_0)
        return r1_10("/Grok Build.app/")(p57_0) or r1_41(p57_0)
      end

      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.grok = r1_56
      r1_56 = {}
      r1_57 = {
        name = "grok_build", vendor = "spacexai", atid = "b89f05f1-1b66-9cdf-2b1d-4a684b2442a7",
        check = r1_41
      }
      r1_56[1] = r1_57
      r1_55.agent = r1_56
      r1_56 = {}
      r1_57 = {
        name = "grok_bot", vendor = "spacexai", atid = "0535c02a-cb74-b6ae-aa3e-3a2b8873917a"
      }
      r1_58 = r1_10
      r1_59 = "/Applications/Grok Bot.app/Contents/MacOS/"
      r1_58 = r1_58(r1_59)
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["grok bot"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "junie", vendor = "jetbrains", atid = "70cee1bc-8a36-2445-9559-f8111565911a"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/junie.app/Contents/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.junie = r1_56
      r1_56 = {}
      r1_57 = {
        name = "kimi_code_cli", vendor = "moonshot_ai",
        atid = "0a3eded1-aec5-f9a2-b5ae-9b04b00c93e9"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/.kimi-code/bin/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.kimi = r1_56
      r1_56 = {}
      r1_57 = {
        name = "kilo_cli", vendor = "kilocode", atid = "1417fe62-d520-b57d-df81-5f84af352849"
      }
      r1_58 = r1_11
      r1_58 = r1_58({
          "/Cellar/kilo/", "/node_modules/@kilocode/cli/", "/.local/bin/kilo",
          "/opt/homebrew/bin/kilo", "/usr/local/bin/kilo"
        })
      r1_57.check = r1_58
      r1_58 = {
        name = "kilo_cli", vendor = "kilocode", atid = "1417fe62-d520-b57d-df81-5f84af352849",
        check = r1_52
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.kilo = r1_56
      r1_56 = {}
      r1_57 = {
        name = "kiro_cli", vendor = "amazon", atid = "f5fb4181-a90d-3720-03ec-189e71e40a94",
        check = r1_54
      }
      r1_56[1] = r1_57
      r1_55["kiro-cli"] = r1_56
      r1_56 = {}
      r1_57 = {
        name = "kiro_cli", vendor = "amazon", atid = "f5fb4181-a90d-3720-03ec-189e71e40a94"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Kiro CLI.app/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.kiro_cli_desktop = r1_56
      r1_56 = {}
      r1_57 = {
        name = "kiro_ide", vendor = "amazon", atid = "d71c6a23-52bd-4a1a-24b5-1eb0447d09ac"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/Kiro.app/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.kiro = r1_56
      r1_56 = {}
      r1_57 = { name = "zcode", vendor = "z_ai", atid = "fed9c455-743a-7927-2049-edc6982bee7f" }
      r1_58 = r1_10
      r1_58 = r1_58("/Applications/ZCode.app/Contents/MacOS/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.zcode = r1_56
      r1_56 = {}
      r1_57 = {
        name = "kiro_ide", vendor = "amazon", atid = "d71c6a23-52bd-4a1a-24b5-1eb0447d09ac"
      }
      r1_58 = r1_10
      r1_58 = r1_58("/Kiro.app/Contents/Frameworks/Kiro Helper (Plugin).app/Contents/MacOS/")
      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55["kiro helper (plugin)"] = r1_56
      r1_56 = "lm studio"
      r1_57 = {}
      r1_58 = {
        name = "lm_studio", vendor = "element_labs", atid = "7a59ab71-7f58-13f5-6d16-7f93b2adefb5"
      }
      r1_59 = r1_10("/LM Studio.app/")
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = "bionic"
      r1_57 = {}
      r1_58 = {
        name = "bionic", vendor = "element_labs", atid = "3e08df1e-2f76-a90c-bdf0-160e7f0ad2f7"
      }
      r1_59 = r1_10
      r1_59 = r1_59("/Bionic.app/")
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = "ollama"
      r1_57 = {}
      r1_58 = { name = "ollama", vendor = "ollama", atid = "9b6dd624-9111-d0cc-6a24-5b1effcc5a88" }
      r1_59 = r1_10
      r1_59 = r1_59("/Ollama.app/")
      r1_58.check = r1_59
      r1_59 = {
        name = "ollama", vendor = "ollama", atid = "9b6dd624-9111-d0cc-6a24-5b1effcc5a88",
        check = r1_54
      }
      r1_57[1] = r1_58
      r1_57[2] = r1_59
      r1_55[r1_56] = r1_57
      r1_56 = "perplexity"
      r1_57 = {}
      r1_58 = {
        name = "perplexity_desktop", vendor = "perplexity",
        atid = "a955e425-64f0-add0-975e-b748ad30e590"
      }
      r1_59 = r1_11
      r1_59 = r1_59({ "/Perplexity.app/", "/Perplexity 2.app/" })
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = {}
      r1_57 = { name = "pi", vendor = "earendil", atid = "e3f0fbe2-6cbb-fb95-e657-7db8036b3969" }

      function r1_58(p58_0)
        return r1_12("/.pi/agent/")(p58_0) or r1_10("pi-coding-agent")(p58_0)
      end

      r1_57.check = r1_58
      r1_56[1] = r1_57
      r1_55.pi = r1_56
      r1_56 = "poe"
      r1_57 = {}
      r1_58 = {
        name = "poe_desktop", vendor = "quora", atid = "e451e616-3930-b5a0-43b4-0e1758131002"
      }
      r1_59 = r1_11
      r1_59 = r1_59({ "/Poe.app/", "/Poe 2.app/" })
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = "qclaw"
      r1_57 = {}
      r1_58 = { name = "qclaw", vendor = "tencent", atid = "4a9f9764-0900-548e-9fa4-fbe4186df19d" }
      r1_59 = r1_10
      r1_59 = r1_59("/QClaw.app/")
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = {}
      r1_57 = {
        name = "qwen_code_desktop", vendor = "alibaba",
        atid = "afbfbc39-084a-e873-47e1-9e6f2e4ff703", check = r1_45
      }
      r1_58 = {
        name = "oh_my_pi", vendor = "stencil", atid = "538c5848-9edb-7e10-f9ee-608f4c774f66",
        check = r1_51
      }
      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.bun = r1_56
      r1_56 = "qwen code desktop"
      r1_57 = {}
      r1_58 = {
        name = "qwen_code_desktop", vendor = "alibaba",
        atid = "afbfbc39-084a-e873-47e1-9e6f2e4ff703"
      }
      r1_59 = r1_10
      r1_59 = r1_59("/Qwen Code Desktop.app/")
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = "qwen"
      r1_57 = {}
      r1_58 = {
        name = "qwen_studio", vendor = "alibaba", atid = "7ededcd7-fc8a-837c-a4c2-7891e6acffc5"
      }
      r1_59 = r1_10
      r1_59 = r1_59("/Qwen.app/")
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = "stable"
      r1_57 = {}
      r1_58 = { name = "warp", vendor = "warp", atid = "042a770a-3392-59c2-8d1e-38af2d17f8dd" }
      r1_59 = r1_10
      r1_59 = r1_59("/Warp.app/")
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = {}
      r1_57 = { name = "warp", vendor = "warp", atid = "042a770a-3392-59c2-8d1e-38af2d17f8dd" }
      r1_58 = r1_10
      r1_59 = "/Warp.app/"
      r1_58 = r1_58(r1_59)
      r1_57.check = r1_58
      r1_58 = {}
      r1_58.name = "warp"
      r1_58.vendor = "warp"
      r1_58.atid = "042a770a-3392-59c2-8d1e-38af2d17f8dd"

      function r1_58.check(p59_0)
        return p59_0.image_path == "/opt/warpdotdev/warp"
      end

      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.warp = r1_56
      r1_56 = {}
      r1_57 = {
        name = "cursor", vendor = "anysphere", atid = "3eca39de-0876-1095-8b7f-83e0cbd106d3"
      }
      r1_58 = r1_11
      r1_58 = r1_58({ "/Applications/Cursor.app/", "/Applications/Cursor 2.app/" })
      r1_57.check = r1_58
      r1_58 = {}
      r1_58.name = "cursor"
      r1_58.vendor = "anysphere"
      r1_58.atid = "3eca39de-0876-1095-8b7f-83e0cbd106d3"

      function r1_58.check(p60_0)
        return p60_0.image_path == "/usr/share/cursor/cursor"
      end

      r1_56[1] = r1_57
      r1_56[2] = r1_58
      r1_55.cursor = r1_56
      r1_56 = "cursor helper (plugin)"
      r1_57 = {}
      r1_58 = {
        name = "cursor", vendor = "anysphere", atid = "3eca39de-0876-1095-8b7f-83e0cbd106d3"
      }
      r1_59 = r1_11({ "/Applications/Cursor.app/", "/Applications/Cursor 2.app/" })
      r1_58.check = r1_59
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = ".codex-wrapped"
      r1_57 = {}
      r1_58 = {
        name = "codex_cli", vendor = "openai", atid = "af30b4b6-d6da-2414-2f26-d47b502ac273",
        check = r1_53
      }
      r1_57[1] = r1_58
      r1_55[r1_56] = r1_57
      r1_56 = MpCommon
      r1_57 = "GetImagePathFromPid"
      r1_56 = r1_56[r1_57]
      r1_57 = r1_0
      r1_59 = nil
      r1_56 = r1_56(r1_57)
      if r1_56 ~= nil and r1_56 ~= "" then
        local r1_64 = r1_19(r1_56)
        if r1_64 == "" then
          return mp.CLEAN
        end
        local r1_65 = mp.GetProcessCommandLine
        r1_65 = r1_65(r1_0) or ""
        local r1_66 = mp.GetParentProcInfo
        r1_66 = r1_66() or {}
        local r1_67 = { image_path = r1_56, cmdline = r1_65, parent = r1_66 }
        local r1_68 = r1_55[r1_3(r1_64)]
        local r1_69, r1_70 = nil, r1_27
        r1_70 = r1_70(r1_67, r1_64)
        if r1_70 then
          local r1_71 = {
            {
              name = "claude_code", vendor = "anthropic",
              atid = "10bea2a8-665b-0c5c-9c9f-8c92dc2ea294", check = r1_54
            }
          }
          r1_68, r1_69 = r1_71, r1_64
        elseif r1_20(r1_64) then
          r1_68, r1_69 = r1_55.python3, r1_69
        elseif r1_42(r1_64) then
          local r1_72 = {
            {
              name = "grok_build", vendor = "spacexai",
              atid = "b89f05f1-1b66-9cdf-2b1d-4a684b2442a7", check = r1_41
            }
          }
          r1_68 = r1_72
        end
        if r1_68 == nil then
          return mp.CLEAN
        end
        local r1_73 = { candidates = r1_68, context = r1_67, agent_version = r1_69 }
        for r1_74, r1_75 in ipairs(r1_73.candidates) do
          local r1_76 = r1_75.check(r1_73.context)
          if r1_76 then
            MpCommon.AddProcessAttribute(r1_0, "AIDiscovery:Vendor", r1_75.vendor, true)
            if r1_73.agent_version ~= nil then
              MpCommon.AddProcessAttribute(r1_0, "AIDiscovery:Version", r1_73.agent_version, true)
            end
            if r1_75.atid ~= nil then
              MpCommon.AddProcessAttribute(r1_0, "AIDiscovery:Atid", r1_75.atid, true)
            end
            MpCommon.AddProcessAttribute(r1_0, "AIDiscovery:Agent", r1_75.name, true)
            mp.set_mpattribute("MpDisableCaching")
            return mp.INFECTED
          end
        end
        return mp.CLEAN
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
