-- Threat: !InfrastructureShared
-- Name: !#Lua:PromptEncodingOverlay
-- Type: 13
-- MpAttributes: MpIsAiNetPromptScan

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

if mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) == mp.SCANREASON_NET_PROMPTSTREAM then
  local r0_0 = mp.getfilename()
  if r0_0 and #r0_0 > 220 then
    return mp.CLEAN
  end
  local r0_1 = mp.is_handle_nil(mp.get_parent_filehandle())
  local r0_2 = r0_0 and string.find(r0_0, "->", 1, true)
  if r0_1 then
    if r0_2 or mp.get_mpattributesubstring("PACKED_WITH:[P:") then
      return mp.CLEAN
    end
  else
    local r0_3 = mp.enum_mpattributesubstring("PACKED_WITH:")
    if not r0_3[1] or r0_3[2] then
      return mp.CLEAN
    end
    local r0_4 = string.match(r0_3[1], "^PACKED_WITH:(.+)$")
    if not r0_4 then
      return mp.CLEAN
    end
    if r0_0 and r0_0 ~= "" and (not r0_2 or string.sub(r0_0, r0_2 + 2) ~= r0_4) then
      return mp.CLEAN
    end
    local r0_5 = string.gsub(r0_4, "#[1-9][0-9]*$", "")
    if r0_5 ~= "[P:1:B64]" and r0_5 ~= "[P:1:HEX]" and r0_5 ~= "[P:1:BIN]" and r0_5 ~= "[P:1:U]" then
      return mp.CLEAN
    end
  end
  local r0_6 = r0_1 and "[P:1:" or "[P:2:"
  local r0_7 = 1536000
  local r0_8 = mp.getfilesize() or 0
  if r0_7 < r0_8 then
    r0_8 = r0_7
  end
  if r0_8 < 6 then
    return mp.CLEAN
  end
  mp.readprotection(false)
  local r0_9 = mp.readfile(0, r0_8)
  mp.readprotection(true)
  if r0_9 then
    local r0_10 = false

    local function r0_11(p1_0, p1_1)
      if p1_0 and #p1_0 ~= 0 and not (#r0_9 <= #p1_0) and string.find(p1_0, "%S") then
        local r1_0 = r0_6 .. p1_1 .. "]"
        mp.vfo_add_buffer(p1_0, r1_0, mp.ADD_VFO_TAKE_ACTION_ON_DAD)
        r0_10 = true
        return true
      end
      return false
    end

    local r0_12 = nil

    local function r0_13()
      if r0_12 then
        return r0_12
      end
      r0_12 = {}
      local r2_0 = "0123456789abcdef"
      for r2_1 = 0, 15 do
        local r2_2 = string.sub(r2_0, r2_1 + 1, r2_1 + 1)
        for r2_3 = 0, 15 do
          local r2_4 = r0_12
          local r2_5 = r2_2 .. string.sub(r2_0, r2_3 + 1, r2_3 + 1)
          r2_4[r2_5] = string.char(r2_1 * 16 + r2_3)
        end
      end
      return r0_12
    end

    local function r0_14(p3_0)
      if p3_0 and #p3_0 ~= 0 then
        if string.find(p3_0, "[%z\001-\008\011\012\014-\031\127\192\193\245-\255]") then
          return false
        end
        if string.find(p3_0, "[\128-\255]") then
          local r3_0 = "\\A(?:[\\x09\\x0A\\x0D\\x20-\\x7E]|[\\xC2-\\xDF][\\x80-\\xBF]|\\xE0[\\xA0-\\xBF][\\x80-\\xBF]|[\\xE1-\\xEC\\xEE\\xEF][\\x80-\\xBF]{2}|\\xED[\\x80-\\x9F][\\x80-\\xBF]|\\xF0[\\x90-\\xBF][\\x80-\\xBF]{2}|[\\xF1-\\xF3][\\x80-\\xBF]{3}|\\xF4[\\x80-\\x8F][\\x80-\\xBF]{2})+\\z"
          return MpCommon.BinaryRegExpSearch(r3_0, p3_0)
        end
        return true
      end
      return false
    end

    local function r0_15(p4_0, p4_1, p4_2)
      local r4_0 = string.byte(p4_0, p4_2 - 1)
      if r4_0 ~= 32 and r4_0 ~= 9 and r4_0 ~= 10 and r4_0 ~= 13 and r4_0 ~= 44 and r4_0 ~= 59 then
        return p4_2 - 1
      end
      local r4_1 = string.reverse(string.sub(p4_0, p4_1, p4_2 - 1))
      local r4_2 = string.find(r4_1, "[^%s,;]")
      return r4_2 and p4_2 - r4_2 or p4_1 - 1
    end

    local function r0_16(p5_0, p5_1)
      local r5_0 = string.gsub(" " .. p5_0 .. " ", p5_1, "%1\001%2\002%3")
      r5_0 = string.gsub(r5_0, p5_1, "%1\001%2\002%3")
      return r5_0
    end

    local r0_17, r0_18 = 16, 4096

    local function r0_19(p6_0)
      return { remaining = p6_0, attempts = 32, seen = {} }
    end

    local function r0_20(p7_0, p7_1, p7_2)
      if p7_0.attempts <= 0 or p7_0.remaining <= 0 then
        return
      end
      local r7_0 = #p7_1
      if r7_0 < r0_17 * 2 or r0_18 * 2 < r7_0 or r7_0 % 2 ~= 0 then
        return
      end
      local r7_1
      if p7_2 then
        local r7_2 = string.find
        r7_2 = not r7_2(p7_1, "[A-Fa-f]")
        r7_1 = r7_2
      else
        r7_1 = p7_2
      end
      if r7_1 and (not r0_1 or r7_0 < r0_17 * 4 or r7_0 % 4 ~= 0 or not string.find(p7_1, "^[346]")) then
        return
      end
      local r7_3 = r0_13()
      if r7_0 > 64
        and string.find(string.gsub(string.lower(string.sub(p7_1, 1, 32)), "%x%x", r7_3),
          "[%z\001-\008\011\012\014-\031\127\192\193\245-\255]") then
        return
      end
      local r7_4 = string.lower(p7_1)
      if p7_0.seen[r7_4] then
        return
      end
      p7_0.seen[r7_4] = true
      p7_0.attempts = p7_0.attempts - 1
      local r7_5 = string.gsub(r7_4, "%x%x", r7_3)
      if r7_1 and not string.find(r7_5, "^%x+$") then
        return
      end
      if #r7_5 < r0_17 or r7_5 == p7_1 or r7_5 == r0_9 then
        return
      end
      if not (r0_14(r7_5) and string.find(r7_5, "[%a\128-\255]")) then
        return
      end
      if r0_11(r7_5, "HEX") then
        p7_0.remaining = p7_0.remaining - 1
      end
    end

    local function r0_21(p8_0, p8_1, p8_2)
      local r8_0 = p8_1 > 1 and string.sub(p8_0, p8_1 - 1, p8_1 - 1) or ""
      if string.find(r8_0, "%w") then
        local r8_1 = p8_1 > 2 and string.sub(p8_0, p8_1 - 2, p8_1 - 1) or ""
        if r8_1 ~= "0x" and r8_1 ~= "0X" then
          return false
        end
      end
      local r8_2
      if #p8_0 < p8_2 then
        r8_2 = true
      else
        r8_2 = string.find
        r8_2 = not r8_2(string.sub(p8_0, p8_2, p8_2), "%w")
      end
      return r8_2
    end

    local function r0_22(p9_0, p9_1, p9_2, p9_3)
      if p9_0 and (not (p9_1 <= 0) or not (p9_2 <= 0)) and not (#p9_0 < 32) then
        local r9_0 = p9_0
        if p9_1 > 0 and string.find(r9_0, "\\/", 1, true) then
          r9_0 = string.gsub(r9_0, "\\/", "/")
        end
        if p9_1 > 0 and string.find(r9_0, "\\u00", 1, true) then
          local r9_1 = {}
          local r9_2, r9_3 = "0123456789abcdef", "0123456789ABCDEF"
          for r9_4 = 32, 126 do
            local r9_5 = (r9_4 - r9_4 % 16) / 16
            local r9_6 = r9_4 % 16
            local r9_7 = string.char(r9_4)
            local r9_8 = string.sub(r9_2, r9_5 + 1, r9_5 + 1)
            local r9_9 = r9_8 .. string.sub(r9_2, r9_6 + 1, r9_6 + 1)
            r9_1[r9_9] = r9_7
            if r9_6 >= 10 then
              r9_9 = r9_8
              local r9_10 = string.sub(r9_3, r9_6 + 1, r9_6 + 1)
              r9_1[r9_9 .. r9_10] = r9_7
            end
          end
          r9_0 = string.gsub(r9_0, "\\u00([2-7][0-9a-fA-F])", r9_1)
        end
        local r9_11 = r9_0 == p9_0 and p9_2 > 0
        local r9_12, r9_13 = 40, 4096
        local r9_14 = crypto.bitor(MpCommon.B64_ALLOW_MISSING_PADDING,
          MpCommon.B64_IGNORE_ESCAPE_SEQUENCE)
        local r9_15 = {}
        local r9_16, r9_17, r9_18 = 128, 64, 128
        local r9_19 = r0_19(p9_2)

        local function r9_20(p10_0, p10_1, p10_2)
          if not string.find(p10_0, "[A-Z]") then
            return
          end
          if string.find(p10_0, "/", 1, true) then
            local r10_0, r10_1 = string.gsub(p10_0, "/", "")
            if r10_1 > 4 and #p10_0 < r10_1 * 8 then
              return
            end
          end
          local r10_2 = p10_1 > 160 and p10_1 - 160 or 1
          local r10_3 = string.lower(string.sub(r9_0, r10_2, p10_1 - 1))
          if string.find(r10_3, "data:image/[%w.+%-]+;base64,$")
            or string.find(r10_3, '"media_type"%s*:%s*"image/[^"]+"[^{}]-"data"%s*:%s*"$') then
            return
          end
          local r10_4 = string.lower(string.sub(r9_0, p10_2, p10_2 + 160))
          if string.find(r10_4, '^=*=?"%s*,%s*"media_type"%s*:%s*"image/') then
            return
          end
          local r10_5 = p10_0
          if string.find(r10_5, "-", 1, true) then
            r10_5 = string.gsub(r10_5, "%-", "+")
          end
          if string.find(r10_5, "_", 1, true) then
            r10_5 = string.gsub(r10_5, "_", "/")
          end
          if r9_15[r10_5] then
            return
          end
          r9_15[r10_5] = true
          r9_17 = r9_17 - 1
          local r10_6 = MpCommon.Base64Decode(r10_5, r9_14)
          if not (r10_6 and #r10_6 ~= 0 and r10_6 ~= r10_5 and r10_6 ~= r9_0) then
            return
          end
          if r0_14(r10_6) and r0_11(r10_6, "B64") then
            p9_1 = p9_1 - 1
          end
        end

        local r9_21 = nil

        local function r9_22(p11_0)
          local r11_0 = string.match(p11_0, "^0[xX](%x+)$")
          if r11_0 and r0_17 * 2 <= #r11_0 then
            r9_18 = r9_18 - 1
            r0_20(r9_19, r11_0, true)
            return
          end
          if not string.find(p11_0, "[+/_%-]") then
            return
          end
          if not r9_21 then
            r9_21 = "()" .. string.rep("%x", r0_17 * 2) .. "%x*()"
          end
          for r11_1, r11_2 in string.gmatch(p11_0, r9_21) do
            local r11_3 = r11_2 - r11_1
            if r11_3 <= r0_18 * 2 and r11_3 % 2 == 0 and r0_21(p11_0, r11_1, r11_2) then
              r9_18 = r9_18 - 1
              r0_20(r9_19, string.sub(p11_0, r11_1, r11_2 - 1), true)
              if r9_19.remaining == 0 or r9_18 == 0 then
                break
              end
              if r9_19.attempts == 0 then
                break
              end
            end
          end
        end

        local function r9_23(p12_0, p12_1)
          local r12_0 = p12_1 - p12_0
          local r12_1 = p9_1 > 0 and r9_16 > 0 and r9_17 > 0 and r9_12 <= r12_0
          local r12_2
          if r12_1 then
            r9_16 = r9_16 - 1
            r12_2 = r12_0 <= r9_13 and r12_0 % 4 ~= 1
          else
            r12_2 = r12_1
          end
          local r12_3 = r9_11
            and r9_19.remaining > 0
            and r9_18 > 0
            and r9_19.attempts > 0
            and r0_17 * 2 <= r12_0
            and r12_0 <= 16384
          if not r12_2 and not r12_3 then
            return
          end
          local r12_4 = string.sub(r9_0, p12_0, p12_1 - 1)
          if string.match(r12_4, "^%x+$") then
            if not r12_3 then
              return
            end
            r9_18 = r9_18 - 1
            r0_20(r9_19, r12_4, true)
            return
          end
          if r12_2 then
            r9_20(r12_4, p12_0, p12_1)
          end
          if r12_3 then
            r9_22(r12_4)
          end
        end

        local r9_24 = r9_11 and r0_17 * 2 or r9_12
        if #r9_0 < r9_24 then
          return r9_11 and p9_2 or -1
        end
        local r9_25 = p9_3 and "[%w+/_%-]" or "[a-zA-Z0-9+/_-]"
        local r9_26 = "%f" .. r9_25 .. "()" .. string.rep(r9_25, r9_24) .. r9_25 .. "*()"
        for r9_27, r9_28 in string.gmatch(r9_0, r9_26) do
          r9_23(r9_27, r9_28)
          local r9_29 = p9_1 <= 0 or r9_16 <= 0 or r9_17 <= 0
          local r9_30 = not r9_11 or r9_19.remaining <= 0 or r9_18 <= 0 or r9_19.attempts <= 0
          if r9_29 and r9_30 then
            break
          end
        end
        return r9_11 and r9_19.remaining or -1
      end
      return p9_2
    end

    local function r0_23(p13_0, p13_1, p13_2)
      if not (p13_0 and not (p13_1 <= 0) and not (#p13_0 < 32)) then
        return
      end
      local r13_0 = r0_19(p13_1)

      local function r13_1(p14_0, p14_1)
        p14_0 = string.gsub(p14_0, p14_1, "")
        for r14_0 in string.gmatch(p14_0, "\001(%x+)\002") do
          r0_20(r13_0, r14_0, false)
          if r13_0.remaining == 0 then
            break
          end
          if r13_0.attempts == 0 then
            break
          end
        end
      end

      local function r13_2(p15_0, p15_1, p15_2, p15_3, p15_4, p15_5)
        local r15_0 = 1
        for r15_1 = 1, 64 do
          if r13_0.remaining == 0 or r13_0.attempts == 0 then
            break
          end
          local r15_2 = string.find(p13_0, p15_0, r15_0)
          if not r15_2 then
            break
          end
          local r15_3 = string.find
          r15_3 = r15_3(p13_0, p15_1, r15_2) or #p13_0 + 1
          local r15_4 = r15_3 - 1
          if p15_5 < r15_3 - r15_2 then
            r15_4 = r0_15(p13_0, r15_2, r15_3)
          end
          local r15_5 = r15_4 - r15_2 + 1
          if p15_4 <= r15_5 and r15_5 <= p15_5 then
            local r15_6 = string.gsub(string.sub(p13_0, r15_2, r15_4), p15_2, "\001%1\002")
            r13_1(r15_6, p15_3)
          end
          r15_0 = r15_3
        end
      end

      if string.find(p13_0, "\\x", 1, true) or string.find(p13_0, "\\X", 1, true) then
        r13_2("\\[xX]%x%x" .. string.rep("[%s,;]*\\?\\[xX]%x%x", 3), "[^\\xX0-9a-fA-F%s,;]",
          "\\[xX](%x%x)", "\002[%s,;]*\\*\001", r0_17 * 4, r0_18 * 10)
      end
      if r13_0.remaining == 0 or r13_0.attempts == 0 then
        return
      end
      if string.find(p13_0, "%", 1, true) then
        local r13_3 = "%%%x%x[%s,;]*%%%x%x[%s,;]*%%%x%x[%s,;]*%%%x%x"
        r13_2(r13_3, "[^%%0-9a-fA-F%s,;]", "%%(%x%x)", "\002[%s,;]*\001", r0_17 * 3, r0_18 * 8)
      end
      if r13_0.remaining == 0 or r13_0.attempts == 0 then
        return
      end
      if string.find(p13_0, "0x", 1, true) or string.find(p13_0, "0X", 1, true) then
        local r13_4, r13_5 = 64, "([%s,;])0[xX](%x%x)([%s,;])"
        for r13_6 in string.gmatch(p13_0, "0[xX]%x%x[%s,;]+0[xX]%x%x[0-9a-fA-FxX%s,;]*") do
          r13_4 = r13_4 - 1
          local r13_7 = #r13_6
          if r0_18 * 8 < r13_7 then
            local r13_8 = string.find(string.reverse(r13_6), "%x%x[xX]0")
            if r13_8 then
              r13_6 = string.sub(r13_6, 1, #r13_6 - r13_8 + 1)
            end
          end
          local r13_9 = #r13_6
          if r0_17 * 5 - 1 <= r13_9 and #r13_6 <= r0_18 * 8 then
            r13_1(r0_16(r13_6, r13_5), "\002[%s,;]+\001")
          end
          if r13_0.remaining == 0 or r13_0.attempts == 0 then
            return
          end
          if r13_4 == 0 then
            break
          end
        end
      end

      local function r13_10(p16_0, p16_1)
        local r16_0 = p16_1 - 1
        local r16_1 = string.sub(p13_0, p16_1, p16_1)
        local r16_2 = p16_1 - p16_0
        if r0_18 * 6 < r16_2 then
          local r16_3 = string.reverse(string.sub(p13_0, p16_0, r16_0))
          local r16_4 = 1
          local r16_5 = string.find(r16_1, "%w")
          if r16_5 and string.find(r16_3, "^%x") then
            r16_4 = string.find(r16_3, "%X") or #r16_3 + 1
          end
          r16_5 = string
          r16_5 = r16_5.find
          r16_5 = r16_5(r16_3, "[^%s,:]", r16_4)
          if not r16_5 then
            return
          end
          r16_0 = p16_1 - r16_5
          local r16_6 = string.sub(p13_0, r16_0 + 1, r16_0 + 1)
          r16_1 = r16_6
        end
        local r16_7 = r16_0 - p16_0 + 1
        if r16_7 < r0_17 * 3 - 1 or r0_18 * 6 < r16_7 then
          return
        end
        local r16_8 = string.sub(p13_0, p16_0, r16_0)
        if p16_0 > 1 and string.find(string.sub(p13_0, p16_0 - 1, p16_0 - 1), "%w") then
          r16_8 = string.gsub(r16_8, "^%x+", "")
        end
        if string.find(r16_1, "%w") and string.find(string.sub(r16_8, -1), "%x") then
          local r16_9 = string.find(string.reverse(r16_8), "%X")
          if not r16_9 then
            return
          end
          local r16_10 = string.sub(r16_8, 1, #r16_8 - r16_9 + 1)
          r16_8 = r16_10
        end
        local r16_11 = #r16_8
        if r0_17 * 3 - 1 <= r16_11 and string.find(r16_8, "[A-Fa-f]") then
          r13_1(r0_16(r16_8, "([%s,:])(%x%x)([%s,:])"), "\002[%s,:]+\001")
        end
      end

      local r13_11, r13_12 = "%x%x[%s,:]+%x%x[%s,:]+%x%x[%s,:]+%x%x[0-9a-fA-F%s,:]*()", 64
      local r13_13 = string.match(p13_0, "^" .. r13_11)
      if r13_13 then
        r13_12 = r13_12 - 1
        r13_10(1, r13_13)
        if r13_0.remaining == 0 or r13_0.attempts == 0 then
          return
        end
      end
      local r13_14 = r13_13 and "[^0-9a-fA-F]()" or "%f[0-9a-fA-F]()"
      for r13_15, r13_16 in string.gmatch(p13_0, r13_14 .. r13_11) do
        r13_12 = r13_12 - 1
        r13_10(r13_15, r13_16)
        if r13_0.remaining == 0 or r13_0.attempts == 0 then
          return
        end
        if r13_12 == 0 then
          break
        end
      end
      if p13_2 == 0 then
        return
      end
      local r13_17, r13_18 = 128, "%f[0-9a-fA-F]()"
      local r13_19 = string.rep("%x", r0_17 * 2)
      r13_18 = r13_18 .. r13_19 .. "%x*()"
      r13_19 = string
      r13_19 = r13_19.gmatch
      local r13_20, r13_21, r13_22 = r13_19(p13_0, r13_18)
      for r13_23, r13_24 in r13_20, r13_21, r13_22 do
        r13_17 = r13_17 - 1
        local r13_25 = r13_24 - r13_23
        if r13_25 <= r0_18 * 2 and r13_25 % 2 == 0 and r0_21(p13_0, r13_23, r13_24) then
          r0_20(r13_0, string.sub(p13_0, r13_23, r13_24 - 1), true)
        end
        if r13_0.remaining == 0 or r13_0.attempts == 0 then
          break
        end
        if r13_17 == 0 then
          break
        end
      end
    end

    local function r0_24(p17_0, p17_1)
      if not (p17_0 and not (p17_1 <= 0) and not (#p17_0 < 96)) then
        return
      end
      if not string.find(p17_0, "010", 1, true)
        and not string.find(p17_0, "011", 1, true)
        and not string.find(p17_0, "110", 1, true) then
        return
      end
      local r17_0, r17_1, r17_2 = 12, 4096, nil

      local function r17_3()
        if r17_2 then
          return r17_2
        end
        local r18_0 = {
          "0000", "0001", "0010", "0011", "0100", "0101", "0110", "0111", "1000", "1001", "1010",
          "1011", "1100", "1101", "1110", "1111"
        }
        r17_2 = {}
        for r18_1 = 0, 15 do
          local r18_2 = r18_0[r18_1 + 1]
          for r18_3 = 0, 15 do
            local r18_4 = r17_2
            local r18_5 = r18_2 .. r18_0[r18_3 + 1]
            r18_4[r18_5] = string.char(r18_1 * 16 + r18_3)
          end
        end
        return r17_2
      end

      local r17_4 = {}
      local r17_5 = 32

      local function r17_6(p19_0)
        if r17_5 <= 0 or p17_1 <= 0 then
          return
        end
        local r19_0 = #p19_0
        if r19_0 < r17_0 * 8 or r17_1 * 8 < r19_0 or r19_0 % 8 ~= 0 then
          return
        end
        local r19_1 = r17_3()
        if r19_0 > 256
          and string.find(string.gsub(string.sub(p19_0, 1, 128), "[01][01][01][01][01][01][01][01]",
              r19_1),
            "[%z\001-\008\011\012\014-\031\127\192\193\245-\255]") then
          return
        end
        if r17_4[p19_0] then
          return
        end
        r17_4[p19_0] = true
        r17_5 = r17_5 - 1
        local r19_2 = string.gsub(p19_0, "[01][01][01][01][01][01][01][01]", r19_1)
        if #r19_2 < r17_0 or r19_2 == p17_0 then
          return
        end
        if not r0_14(r19_2) then
          return
        end
        if not string.find(r19_2, "[%a\128-\255]") then
          if not r0_1 or #r19_2 < r17_0 * 8 then
            return
          end
          local r19_3 = string.gsub(r19_2, "[%s,;]", "")
          if #r19_3 < r17_0 * 8 or #r19_3 % 8 ~= 0 or string.find(r19_3, "[^01]") then
            return
          end
        end
        if r0_11(r19_2, "BIN") then
          p17_1 = p17_1 - 1
        end
      end

      local r17_7, r17_8 = 128, "([%s,;])([01][01][01][01][01][01][01][01])([%s,;])"

      local function r17_9(p20_0, p20_1)
        r17_7 = r17_7 - 1
        local r20_0 = r0_15(p17_0, p20_0, p20_1)
        local r20_1 = r20_0 - p20_0 + 1
        if r20_1 < r17_0 * 8 or r17_1 * 12 < r20_1 then
          return
        end
        if p20_0 > 1 and string.find(string.sub(p17_0, p20_0 - 1, p20_0 - 1), "%w") then
          return
        end
        local r20_2 = string.sub(p17_0, p20_0, r20_0)
        if string.find(string.sub(p17_0, r20_0 + 1, r20_0 + 1), "%w") then
          local r20_3 = string.reverse(r20_2)
          local r20_4 = string.find(r20_3, "[^01]")
          if not r20_4 then
            return
          end
          local r20_5 = string.find(r20_3, "[^%s,;]", r20_4)
          if not r20_5 then
            return
          end
          local r20_6 = string.sub(r20_2, 1, #r20_2 - r20_5 + 1)
          r20_2 = r20_6
        end
        if #r20_2 < r17_0 * 8 then
          return
        end
        if string.find(r20_2, "[%s,;]") then
          if not string.find(r20_2, "[%s,;][01][01][01][01][01][01][01][01][%s,;]") then
            return
          end
          local r20_7 = string.gsub(r0_16(r20_2, r17_8), "\002[%s,;]+\001", "")
          local r20_8, r20_9, r20_10 = string.gmatch(r20_7, "\001([01]+)\002")
          for r20_11 in r20_8, r20_9, r20_10 do
            r17_6(r20_11)
            if p17_1 == 0 then
              break
            end
            if r17_5 == 0 then
              break
            end
          end
          return
        end
        if #r20_2 <= r17_1 * 8 then
          r17_6(r20_2)
        end
      end

      local r17_10 = string.match(p17_0,
        "^[01][01][01][01][01][01][01][01][%s,;]*[01][01][01][01][01][01][01][01][01%s,;]*()")
      if r17_10 then
        r17_9(1, r17_10)
      end
      if p17_1 > 0 and r17_5 > 0 and r17_7 > 0 then
        for r17_11, r17_12 in string.gmatch(p17_0,
          "[^01]()[01][01][01][01][01][01][01][01][%s,;]*[01][01][01][01][01][01][01][01][01%s,;]*()") do
          r17_9(r17_11, r17_12)
          if p17_1 == 0 or r17_5 == 0 then
            break
          end
          if r17_7 == 0 then
            break
          end
        end
      end
    end

    local function r0_25(p21_0)
      local r21_0 = nil
      if not (p21_0 and not (#p21_0 < 6)) then
        return
      end
      local r21_1 = string.char

      local function r21_2(p22_0, p22_1)
        return (p22_0 - p22_0 % p22_1) / p22_1
      end

      local function r21_3(p23_0)
        if p23_0 < 2048 then
          return r21_1(192 + r21_2(p23_0, 64), 128 + p23_0 % 64)
        end
        if p23_0 < 65536 then
          return r21_1(224 + r21_2(p23_0, 4096), 128 + r21_2(p23_0, 64) % 64, 128 + p23_0 % 64)
        end
        return r21_1(240 + r21_2(p23_0, 262144), 128 + r21_2(p23_0, 4096) % 64,
          128 + r21_2(p23_0, 64) % 64, 128 + p23_0 % 64)
      end

      local function r21_4(p24_0, p24_1, p24_2, p24_3)
        for r24_0 = 0, p24_2 - 1 do
          local r24_1 = r21_3(p24_1 + r24_0)
          p24_0[r24_1] = r21_1(p24_3 + r24_0)
        end
      end

      local function r21_5(p25_0, p25_1, p25_2)
        local r25_0, r25_1 = 0, 1
        while r25_0 < p25_2 do
          local r25_2, r25_3 = string.find(p25_0, p25_1, r25_1)
          if not r25_3 then
            break
          end
          r25_0 = r25_0 + 1
          r25_1 = r25_3 + 1
        end
        return r25_0
      end

      local r21_6, r21_7 = p21_0, 0

      local function r21_8(p26_0, p26_1, p26_2, p26_3)
        local r26_0 = #p26_0
        local r26_1 = string.gsub(p26_0, p26_1, p26_2)
        local r26_2 = r21_2(r26_0 - #r26_1, p26_3)
        return r26_1, r26_2
      end

      local r21_9 = string.find(r21_6, "\243\160", 1, true)
      if r21_9 and r21_5(r21_6, "\243\160[\128-\129][\128-\191]", 4) >= 4 then
        local r21_10 = { ["󠀁"] = " ", ["󠁿"] = " " }
        local r21_11 = r21_4
        r21_11(r21_10, 917536, 95, 32)
        r21_11 = nil
        local r21_12, r21_13 = r21_8(r21_6, "\243\160[\128-\129][\128-\191]", r21_10, 3)
        r21_11 = r21_13
        r21_6 = r21_12
        r21_7 = r21_7 + r21_11
      end
      local r21_14 = string.find(r21_6, "​", 1, true)
      if r21_14 then
        local r21_15 = nil
        local r21_16, r21_17 = string.gsub(r21_6, "​", "")
        r21_15 = r21_17
        r21_6 = r21_16
        r21_7 = r21_7 + r21_15
      end
      local r21_18 = string.find(r21_6, "⁠", 1, true)
      if r21_18 then
        local r21_19 = nil
        local r21_20, r21_21 = string.gsub(r21_6, "⁠", "")
        r21_19 = r21_21
        r21_6 = r21_20
        r21_7 = r21_7 + r21_19
      end
      local r21_22 = string.find(r21_6, "﻿", 1, true)
      if r21_22 then
        local r21_23 = nil
        local r21_24, r21_25 = string.gsub(r21_6, "﻿", "")
        r21_23 = r21_25
        r21_6 = r21_24
        r21_7 = r21_7 + r21_23
      end
      local r21_26 = string.find(r21_6, "­", 1, true)
      if r21_26 then
        local r21_27 = nil
        local r21_28, r21_29 = string.gsub(r21_6, "­", "")
        r21_27 = r21_29
        r21_6 = r21_28
        r21_7 = r21_7 + r21_27
      end
      local r21_30 = string.find(r21_6, "‌", 1, true)
      if r21_30 or string.find(r21_6, "‍", 1, true) then
        for r21_31 = 1, 4 do
          r21_0 = nil
          local r21_32, r21_33 = string.gsub(r21_6, "(%w)\226\128[\140\141]", "%1")
          r21_0 = r21_33
          r21_6 = r21_32
          r21_32 = string
          r21_32 = r21_32.gsub
          r21_33 = r21_6
          local r21_34, r21_35 = r21_32(r21_33, "\226\128[\140\141](%w)", "%1")
          r21_6 = r21_34
          r21_34 = r21_7 + r21_0
          r21_7 = r21_34 + r21_35
          r21_34 = r21_0 + r21_35
          if r21_34 == 0 then
            break
          end
        end
      end
      local r21_36 = string.find
      local r21_37 = r21_6
      r21_0 = nil
      r21_36 = r21_36(r21_37, "\239\188", 1, true)
      if r21_36 or string.find(r21_6, "\239\189", 1, true) then
        local r21_38 = r21_5(r21_6, "\239\188[\161-\186]", 4)
        local r21_39 = r21_38 >= 4
        r21_39 = r21_39 or r21_38 + r21_5(r21_6, "\239\189[\129-\154]", 4 - r21_38) >= 4
        local r21_40 = r21_39 or r21_5(r21_6, "\239\188[\144-\145]", 16) >= 16
        if r21_40 then
          local r21_41 = {}
          local r21_42 = r21_4
          r21_42(r21_41, 65281, 94, 33)
          r21_42 = nil
          local r21_43, r21_44 = r21_8(r21_6, "\239[\188-\189][\128-\191]", r21_41, 2)
          r21_42 = r21_44
          r21_6 = r21_43
          r21_7 = r21_7 + r21_42
          r21_43 = string
          r21_43 = r21_43.find
          r21_44 = r21_6
          r21_43 = r21_43(r21_44, "　", 1, true)
          if r21_43 then
            r21_6 = string.gsub(r21_6, "　", " ")
          end
        end
      end
      local r21_45 = string.find(r21_6, "\240\157", 1, true)
      if r21_45 and r21_5(r21_6, "\240\157[\144-\159][\128-\191]", 4) >= 4 then
        local r21_46 = {}

        local function r21_47(p27_0, p27_1, p27_2)
          local r27_0 = p27_0 - 119808
          local r27_1 = r21_2(r27_0, 64)
          r27_1 = 144 + r27_1
          local r27_2 = 128 + r27_0 % 64
          for r27_3 = 0, p27_1 - 1 do
            r21_46[r21_1(240, 157, r27_1, r27_2)] = r21_1(p27_2 + r27_3)
            r27_2 = r27_2 + 1
            if r27_2 == 192 then
              r27_2 = 128
              r27_1 = r27_1 + 1
            end
          end
        end

        local r21_48 = {
          119808, 119860, 119912, 119964, 120016, 120068, 120120, 120172, 120224, 120276, 120328,
          120380, 120432
        }
        local r21_49, r21_50, r21_51 = ipairs(r21_48)
        for r21_52, r21_53 in r21_49, r21_50, r21_51 do
          local r21_54 = r21_47
          r21_54(r21_53, 26, 65)
          r21_54 = r21_47
          r21_54(r21_53 + 26, 26, 97)
        end
        r21_49 = { 120782, 120792, 120802, 120812, 120822 }
        local r21_55
        r21_50, r21_51, r21_55 = ipairs(r21_49)
        for r21_56, r21_57 in r21_50, r21_51, r21_55 do
          local r21_58 = r21_47
          r21_58(r21_57, 10, 48)
        end
        r21_50 = nil
        r21_51, r21_55 = r21_8(r21_6, "\240\157[\144-\159][\128-\191]", r21_46, 3)
        r21_50 = r21_55
        r21_6 = r21_51
        r21_7 = r21_7 + r21_50
      end
      local r21_59 = string.find(r21_6, "\226\132", 1, true)
      if r21_59 and string.find(r21_6, "\226\132[\130-\185]") then
        local r21_60 = {}
        local r21_61 = r21_3
        r21_61 = r21_61(8450)
        r21_60[r21_61] = "C"
        r21_61 = r21_3
        r21_61 = r21_61(8458)
        r21_60[r21_61] = "g"
        r21_61 = r21_3
        r21_61 = r21_61(8459)
        r21_60[r21_61] = "H"
        r21_61 = r21_3
        r21_61 = r21_61(8460)
        r21_60[r21_61] = "H"
        r21_61 = r21_3
        r21_61 = r21_61(8461)
        r21_60[r21_61] = "H"
        r21_61 = r21_3
        r21_61 = r21_61(8462)
        r21_60[r21_61] = "h"
        r21_61 = r21_3
        r21_61 = r21_61(8464)
        r21_60[r21_61] = "I"
        r21_61 = r21_3
        r21_61 = r21_61(8465)
        r21_60[r21_61] = "I"
        r21_61 = r21_3
        r21_61 = r21_61(8466)
        r21_60[r21_61] = "L"
        r21_61 = r21_3
        r21_61 = r21_61(8467)
        r21_60[r21_61] = "l"
        r21_61 = r21_3
        r21_61 = r21_61(8469)
        r21_60[r21_61] = "N"
        r21_61 = r21_3
        r21_61 = r21_61(8473)
        r21_60[r21_61] = "P"
        r21_61 = r21_3
        r21_61 = r21_61(8474)
        r21_60[r21_61] = "Q"
        r21_61 = r21_3
        r21_61 = r21_61(8475)
        r21_60[r21_61] = "R"
        r21_61 = r21_3
        r21_61 = r21_61(8476)
        r21_60[r21_61] = "R"
        r21_61 = r21_3
        r21_61 = r21_61(8477)
        r21_60[r21_61] = "R"
        r21_61 = r21_3
        r21_61 = r21_61(8484)
        r21_60[r21_61] = "Z"
        r21_61 = r21_3
        r21_61 = r21_61(8492)
        r21_60[r21_61] = "B"
        r21_61 = r21_3
        r21_61 = r21_61(8493)
        r21_60[r21_61] = "C"
        r21_61 = r21_3
        r21_61 = r21_61(8495)
        r21_60[r21_61] = "e"
        r21_61 = r21_3
        r21_61 = r21_61(8496)
        r21_60[r21_61] = "E"
        r21_61 = r21_3
        r21_61 = r21_61(8497)
        r21_60[r21_61] = "F"
        r21_61 = r21_3
        r21_61 = r21_61(8499)
        r21_60[r21_61] = "M"
        r21_61 = r21_3
        r21_61 = r21_61(8500)
        r21_60[r21_61] = "o"
        r21_61 = nil
        local r21_62, r21_63 = r21_8(r21_6, "\226\132[\130-\185]", r21_60, 2)
        r21_61 = r21_63
        r21_6 = r21_62
        r21_7 = r21_7 + r21_61
      end
      local r21_64 = string.find(r21_6, "\208", 1, true)
      r21_64 = (r21_64 or string.find(r21_6, "\209", 1, true) or string.find(r21_6, "һ", 1, true))
        and (string.find(r21_6, "[\208-\209][\128-\191]") or string.find(r21_6, "һ", 1, true))
      if r21_64 then
        local r21_65 = {}
        local r21_66 = r21_3
        r21_66 = r21_66(1040)
        r21_65[r21_66] = "A"
        r21_66 = r21_3
        r21_66 = r21_66(1042)
        r21_65[r21_66] = "B"
        r21_66 = r21_3
        r21_66 = r21_66(1057)
        r21_65[r21_66] = "C"
        r21_66 = r21_3
        r21_66 = r21_66(1045)
        r21_65[r21_66] = "E"
        r21_66 = r21_3
        r21_66 = r21_66(1053)
        r21_65[r21_66] = "H"
        r21_66 = r21_3
        r21_66 = r21_66(1030)
        r21_65[r21_66] = "I"
        r21_66 = r21_3
        r21_66 = r21_66(1032)
        r21_65[r21_66] = "J"
        r21_66 = r21_3
        r21_66 = r21_66(1050)
        r21_65[r21_66] = "K"
        r21_66 = r21_3
        r21_66 = r21_66(1052)
        r21_65[r21_66] = "M"
        r21_66 = r21_3
        r21_66 = r21_66(1054)
        r21_65[r21_66] = "O"
        r21_66 = r21_3
        r21_66 = r21_66(1056)
        r21_65[r21_66] = "P"
        r21_66 = r21_3
        r21_66 = r21_66(1029)
        r21_65[r21_66] = "S"
        r21_66 = r21_3
        r21_66 = r21_66(1058)
        r21_65[r21_66] = "T"
        r21_66 = r21_3
        r21_66 = r21_66(1061)
        r21_65[r21_66] = "X"
        r21_66 = r21_3
        r21_66 = r21_66(1059)
        r21_65[r21_66] = "Y"
        r21_66 = r21_3
        r21_66 = r21_66(1072)
        r21_65[r21_66] = "a"
        r21_66 = r21_3
        r21_66 = r21_66(1089)
        r21_65[r21_66] = "c"
        r21_66 = r21_3
        r21_66 = r21_66(1077)
        r21_65[r21_66] = "e"
        r21_66 = r21_3
        r21_66 = r21_66(1211)
        r21_65[r21_66] = "h"
        r21_66 = r21_3
        r21_66 = r21_66(1110)
        r21_65[r21_66] = "i"
        r21_66 = r21_3
        r21_66 = r21_66(1112)
        r21_65[r21_66] = "j"
        r21_66 = r21_3
        r21_66 = r21_66(1082)
        r21_65[r21_66] = "k"
        r21_66 = r21_3
        r21_66 = r21_66(1086)
        r21_65[r21_66] = "o"
        r21_66 = r21_3
        r21_66 = r21_66(1088)
        r21_65[r21_66] = "p"
        r21_66 = r21_3
        r21_66 = r21_66(1109)
        r21_65[r21_66] = "s"
        r21_66 = r21_3
        r21_66 = r21_66(1090)
        r21_65[r21_66] = "t"
        r21_66 = r21_3
        r21_66 = r21_66(1093)
        r21_65[r21_66] = "x"
        r21_66 = r21_3
        r21_66 = r21_66(1091)
        r21_65[r21_66] = "y"

        function r21_66(p28_0)
          local r28_0, r28_1 = 0, 0
          for r28_2 in string.gmatch(p28_0, "[\208-\210][\128-\191]") do
            if r28_2 == "һ" or string.byte(r28_2, 1) <= 209 then
              r28_0 = r28_0 + 1
              if r21_65[r28_2] then
                r28_1 = r28_1 + 1
              end
              if r28_0 >= 64 then
                break
              end
            end
          end
          return r28_0 >= 32 and r28_1 * 5 < r28_0 * 3
        end

        local function r21_67()
          if #r21_6 > 4096
            and r21_66(string.sub(r21_6, r21_64, r21_64 + 1023))
            and r21_66(string.sub(r21_6, -2048)) then
            return
          end
          local r29_0, r29_1 = string.gsub(r21_6, "[\208-\209][\128-\191]", "")
          if string.find(r21_6, "һ", 1, true) then
            local r29_2
            r29_1 = r29_1 + r29_2
          end
          if r29_1 < 4 then
            return
          end
          local r29_3, r29_4 = r21_8(r21_6, "[\208-\210][\128-\191]", r21_65, 1)
          if r29_4 < 4 or r29_4 * 4 < r29_1 * 3 then
            return
          end
          r21_6 = r29_3
          r21_7 = r21_7 + r29_4
        end

        local r21_68 = r21_67
        r21_68()
      end
      if r21_7 >= 4 and r21_6 ~= p21_0 then
        r0_11(r21_6, "U")
      end
    end

    local r0_26 = string.find(r0_9, "[\128-\255]")
    if r0_26 then
      r0_25(r0_9)
    end
    local r0_27 = r0_8 >= 40 and (r0_1 and 24 or 4) or 0
    local r0_28 = r0_8 >= 32 and (r0_1 and 16 or 4) or 0
    local r0_29 = 1
    if r0_27 > 0 then
      local r0_30 = r0_22(r0_9, r0_27, r0_28, r0_26)
      if r0_30 >= 0 then
        r0_28, r0_29 = r0_30, 0
      end
    end
    if r0_28 > 0 then
      r0_23(r0_9, r0_28, r0_29)
    end
    if r0_8 >= 96 then
      r0_24(r0_9, r0_1 and 16 or 4)
    end
    if r0_10 then
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
