-- Threat: !InfrastructureShared
-- Name: PHPWebShellLib
-- Type: 1

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

function WsPhpUnhex(p1_0)
  if type(p1_0) == "string" then
    local r1_0 = #p1_0
    if r1_0 ~= 0 and not (r1_0 > 4096) and r1_0 % 2 == 0 then
      if string.find(p1_0, "[^%x]") then
        return nil
      end
      return (string.gsub(p1_0, "%x%x",
        function(p2_0)
          return string.char(tonumber(p2_0, 16))
        end))
    end
    return nil
  end
  return nil
end

local function r0_0(p3_0, p3_1)
  if p3_0 ~= "H" and p3_0 ~= "h" then
    return nil
  end
  if type(p3_1) == "string" and not (#p3_1 > 4096) and not string.find(p3_1, "[^%x]") then
    if p3_1 == "" then
      return ""
    end
    if #p3_1 % 2 ~= 0 then
      p3_1 = p3_1 .. "0"
    end
    if p3_0 == "h" then
      p3_1 = string.gsub(p3_1, "(%x)(%x)", "%2%1")
    end
    return WsPhpUnhex(p3_1)
  end
  return nil
end

function WsPhpRot13(p4_0)
  if type(p4_0) == "string" then
    return (string.gsub(p4_0, "%a",
      function(p5_0)
        local r5_0 = string.byte(p5_0)
        local r5_1 = r5_0 >= 97 and 97 or 65
        return string.char((r5_0 - r5_1 + 13) % 26 + r5_1)
      end))
  end
  return nil
end

function WsPhpUnescapeDq(p6_0)
  if type(p6_0) == "string" then
    if string.find(p6_0, "\\", 1, true) then
      local r6_0 = string.find
      local r6_1 = string.sub
      local r6_2 = string.match
      local r6_3 = {}
      local r6_4, r6_5 = 0, 1
      local r6_6 = #p6_0
      while r6_5 <= r6_6 do
        local r6_7 = r6_0
        r6_7 = r6_7(p6_0, "\\", r6_5, true)
        if not r6_7 or r6_7 == r6_6 then
          r6_4 = r6_4 + 1
          r6_3[r6_4] = r6_1(p6_0, r6_5)
          break
        end
        if r6_5 < r6_7 then
          r6_4 = r6_4 + 1
          r6_3[r6_4] = r6_1(p6_0, r6_5, r6_7 - 1)
        end
        local r6_8 = r6_1(p6_0, r6_7 + 1, r6_7 + 1)
        local r6_9 = 2
        local r6_10 = "\\" .. r6_8
        if r6_8 == "x" or r6_8 == "X" then
          local r6_11 = r6_2(p6_0, "^%x%x?", r6_7 + 2)
          if r6_11 then
            r6_10 = string.char(tonumber(r6_11, 16))
            r6_9 = 2 + #r6_11
          end
        elseif r6_0(r6_8, "[0-7]") then
          local r6_12 = r6_2(p6_0, "^[0-7][0-7]?[0-7]?", r6_7 + 1)
          r6_10 = string.char(tonumber(r6_12, 8) % 256)
          r6_9 = 1 + #r6_12
        elseif r6_8 == "n" then
          r6_10 = "\n"
        elseif r6_8 == "t" then
          r6_10 = "\t"
        elseif r6_8 == "r" then
          r6_10 = "\r"
        elseif r6_8 == "\\" or r6_8 == '"' or r6_8 == "$" then
          r6_10 = r6_8
        end
        r6_4 = r6_4 + 1
        r6_3[r6_4] = r6_10
        r6_5 = r6_7 + r6_9
      end
      return table.concat(r6_3)
    end
    return p6_0
  end
  return ""
end

function WsPhpFamilyMarker(p7_0)
  local r7_0 = {
    "c99shell", "c99_buff_prepare", "r57shell", "r57_get_info", "wso_version", "b374k", "weevely",
    "p0wny", "antsword", "behinder", "godzilla", "china chopper", "phpspy", "phpremoteview",
    "php-reverse-shell", "pentestmonkey"
  }
  for r7_1 = 1, #r7_0 do
    if string.find(p7_0, r7_0[r7_1], 1, true) then
      return true
    end
  end
  return false
end

function WsPhpPrefilter(p8_0)
  local r8_0 = {
    "$_post", "$_get", "$_request", "$_cookie", "$_files", "$_server", "php://input",
    "getallheaders", "eval", "assert", "system", "exec", "passthru", "popen", "create_function",
    "call_user_func", "hex2bin", "base64_decode", "str_rot13", "strrev", "gzinflate", "pack("
  }
  for r8_1 = 1, #r8_0 do
    if string.find(p8_0, r8_0[r8_1], 1, true) then
      return true
    end
  end
  if string.find(p8_0, "unlink", 1, true)
    and (string.find(p8_0, "include", 1, true) or string.find(p8_0, "require", 1, true)) then
    return true
  end
  if string.find(p8_0, "%$[%a_][%w_]*[%s/%*]*%(") then
    return true
  end
  if string.find(p8_0, "%][%s/%*]*%(") then
    return true
  end
  return false
end

function WsPhpSkeleton(p9_0, p9_1)
  local r9_0 = string.find
  local r9_1 = string.sub
  local r9_2 = string.lower
  local r9_3 = string.gsub
  local r9_4 = {}
  local r9_5 = 0
  local r9_6 = #p9_0
  local r9_7, r9_8 = 1, 0

  local function r9_9(p10_0)
    if r9_0(p10_0, "[\001-\007]") then
      p10_0 = r9_3(p10_0, "[\001-\007]", " ")
    end
    r9_5 = r9_5 + 1
    r9_4[r9_5] = r9_2(p10_0)
  end

  local function r9_10(p11_0, p11_1, p11_2)
    r9_5 = r9_5 + 1
    if #p11_0 <= 64 and not r9_0(p11_0, "[^%w_:/%.%*%-%+=]") then
      local r11_0 = r9_2(p11_0)
      p11_0 = r11_0 == "php://input" and "php://input" or p11_0
      if p11_2 then
        r11_0 = r9_4
        local r11_1 = r9_5
        local r11_2 = "\001!"
        local r11_3 = p11_0
        r11_0[r11_1] = r11_2 .. r11_3 .. "\002"
      else
        r11_0 = r9_4
        local r11_4 = r9_5
        local r11_5 = "\001"
        local r11_6 = p11_0
        r11_0[r11_4] = r11_5 .. r11_6 .. "\002"
      end
      return
    end
    r9_4[r9_5] = "\001\007\002"
    p11_1 = p11_1 and r9_3(r9_3(p11_1, "\\\\", ""), "\\%$", "")
    if p11_1 and r9_0(p11_1, "$", 1, true) then
      local r11_7 = 0
      for r11_8 in string.gmatch(p11_1, "%$([%a_][%w_]*)") do
        r11_7 = r11_7 + 1
        if r11_7 > 4 then
          break
        end
        r9_5 = r9_5 + 1
        r9_4[r9_5] = ".$" .. r9_2(r11_8)
      end
    end
  end

  local function r9_11(p12_0, p12_1)
    local r12_0
    local r12_1 = p12_0 + 1
    while true do
      r12_0 = r9_0(p9_0, p12_1, r12_1)
      if not r12_0 or r9_1(p9_0, r12_0, r12_0) ~= "\\" then
        break
      end
      r12_1 = r12_0 + 2
    end
    if r12_0 then
      return r9_1(p9_0, p12_0 + 1, r12_0 - 1), r12_0 + 1
    end
    return r9_1(p9_0, p12_0 + 1), r9_6 + 1
  end

  local function r9_12(p13_0)
    local r13_0 = r9_0(p9_0, "\n", p13_0, true)
    local r13_1 = r9_1(p9_0, p13_0, r13_0 or r9_6)
    local r13_2 = r9_0(r13_1, "?>", 1, true)
    if r13_2 then
      return p13_0 + r13_2 - 1
    end
    if r13_0 then
      return r13_0 + 1
    end
    return r9_6 + 1
  end

  local function r9_13(p14_0, p14_1)
    local r14_0 = p14_0
    local r14_1 = #p14_1
    while true do
      local r14_2 = r9_0(p9_0, "\n", r14_0, true)
      if not r14_2 then
        break
      end
      local r14_3, r14_4
      r14_3, r14_4 = r9_0(p9_0, "^[ \t]*", r14_2 + 1)
      local r14_5 = r14_4 + 1
      if r9_1(p9_0, r14_5, r14_5 + r14_1 - 1) == p14_1 then
        local r14_6 = r9_1(p9_0, r14_5 + r14_1, r14_5 + r14_1)
        if r14_6 == "" or not r9_0(r14_6, "[%w_]") then
          return r14_2, r14_5 + r14_1
        end
      end
      r14_0 = r14_2 + 1
    end
    return nil
  end

  while r9_7 <= r9_6 do
    r9_8 = r9_8 + 1
    if r9_8 > 4000 then
      break
    end
    if p9_1 then
      local r9_14, r9_15, r9_16 = r9_0(p9_0, "([\"'/#?<])", r9_7)
      if r9_14 then
        if r9_7 < r9_14 then
          r9_9(r9_1(p9_0, r9_7, r9_14 - 1))
        end
        if r9_16 == "'" then
          local r9_17, r9_18 = r9_11(r9_14, "['\\]")
          if r9_0(r9_17, "\\", 1, true) then
            r9_17 = r9_3(r9_17, "\\([\\'])", "%1")
          end
          r9_10(r9_17, false)
          r9_7 = r9_18
        elseif r9_16 == '"' then
          local r9_19, r9_20 = r9_11(r9_14, '["\\]')
          local r9_21 = r9_0
          r9_21 = r9_21(r9_19, "\\[xX0-7]")
          local r9_22 = r9_21 ~= nil
          local r9_23 = r9_10
          r9_23(WsPhpUnescapeDq(r9_19), r9_19, r9_22)
          r9_7 = r9_20
        elseif r9_16 == "/" then
          local r9_24 = r9_1(p9_0, r9_14 + 1, r9_14 + 1)
          if r9_24 == "/" then
            r9_7 = r9_12(r9_14)
            r9_9(" ")
          elseif r9_24 == "*" then
            local r9_25 = r9_0(p9_0, "*/", r9_14 + 2, true)
            if r9_25 then
              r9_7 = r9_25 + 2
            else
              r9_7 = r9_6 + 1
            end
            r9_9(" ")
          else
            r9_9("/")
            r9_7 = r9_14 + 1
          end
        elseif r9_16 == "#" then
          if r9_1(p9_0, r9_14 + 1, r9_14 + 1) == "[" then
            r9_9("#")
            r9_7 = r9_14 + 1
          else
            r9_7 = r9_12(r9_14)
            r9_9(" ")
          end
        elseif r9_16 == "?" then
          if r9_1(p9_0, r9_14 + 1, r9_14 + 1) == ">" then
            r9_9(";")
            p9_1 = false
            r9_7 = r9_14 + 2
          else
            r9_9("?")
            r9_7 = r9_14 + 1
          end
        else
          local r9_26, r9_27, r9_28, r9_29 = nil, nil, nil, nil
          if r9_1(p9_0, r9_14, r9_14 + 2) == "<<<" then
            r9_26, r9_27, r9_28, r9_29 = r9_0(p9_0, "^<<<[ \t]*([\"']?)([%a_][%w_]*)%1[ \t]*\r?\n",
              r9_14)
          end
          if r9_26 then
            local r9_30, r9_31 = r9_13(r9_27, r9_29)
            local r9_32 = nil
            if r9_30 then
              local r9_33 = r9_1
              r9_33 = r9_33(p9_0, r9_27 + 1, r9_30 - 1)
              r9_7, r9_32 = r9_31, r9_33
            else
              r9_32 = r9_1(p9_0, r9_27 + 1)
              r9_7 = r9_6 + 1
            end
            r9_10(r9_32, r9_28 ~= "'" and (r9_32 or false))
          else
            r9_9("<")
            r9_7 = r9_14 + 1
          end
        end
      else
        r9_9(r9_1(p9_0, r9_7))
        r9_7 = r9_6 + 1
      end
    else
      local r9_34 = r9_0(p9_0, "<?", r9_7, true)
      if not r9_34 then
        break
      end
      r9_7 = r9_34 + 2
      local r9_35 = r9_2(r9_1(p9_0, r9_7, r9_7 + 2))
      if r9_35 == "xml" then
        local r9_36 = r9_0
        r9_36 = r9_36(p9_0, "?>", r9_7, true)
        if not r9_36 then
          break
        end
        r9_7 = r9_36 + 2
      else
        if r9_35 == "php" then
          r9_7 = r9_7 + 3
        elseif r9_1(p9_0, r9_7, r9_7) == "=" then
          r9_7 = r9_7 + 1
          r9_9(" echo ")
        end
        p9_1 = true
        r9_9(" ")
      end
    end
  end
  local r9_37 = table.concat(r9_4)
  local r9_38 = r9_3
  r9_38 = r9_38(r9_37, "%s+", " ")
  r9_38 = r9_3(r9_38, " ?([^%w_ ]) ?", "%1")
  return r9_38
end

function WsPhpSkeletonFast(p15_0, p15_1)
  local r15_0 = string.find
  local r15_1 = string.sub
  local r15_2 = string.gsub
  local r15_3 = p15_0
  if not p15_1 then
    local r15_4 = r15_0(r15_3, "<?", 1, true)
    if not r15_4 then
      return "", false
    end
    r15_3 = r15_1(r15_3, r15_4)
  end
  if r15_0(r15_3, "[\001-\007]") then
    r15_3 = r15_2(r15_3, "[\001-\007]", " ")
  end
  if r15_0(r15_3, "\\", 1, true) then
    local r15_5 = r15_2(r15_3, "\\\\", "\005")
    r15_5 = r15_2(r15_5, "\\[\"']", "\004")
    r15_3 = r15_5
    r15_5 = r15_2
    r15_5 = r15_5(r15_3, "\\%$", "\004")
    r15_3 = r15_5
    r15_5 = r15_0
    local r15_6 = r15_3
    r15_5 = r15_5(r15_6, "\\[xX]%x%x")
    if r15_5 then
      r15_3 = r15_2(r15_3, "\\[xX](%x%x)",
        function(p16_0)
          local r16_0 = string.char(tonumber(p16_0, 16))
          if r15_0(r16_0, "[%w_]") then
            return "\003" .. r16_0
          end
          return nil
        end,
        256)
    end
    r15_5 = r15_0
    r15_6 = r15_3
    if r15_5(r15_6, "\\[0-7][0-7][0-7]") then
      r15_3 = r15_2(r15_3, "\\([0-7][0-7][0-7])",
        function(p17_0)
          local r17_0 = string.char(tonumber(p17_0, 8) % 256)
          if r15_0(r17_0, "[%w_]") then
            return "\003" .. r17_0
          end
          return nil
        end,
        128)
    end
  end
  if r15_0(r15_3, "<<<", 1, true) then
    r15_3 = r15_2(r15_3, "<<<[\"']?([%a_][%w_]*)[\"']?\r?\n.-\n[ \t]*%1", "\001\007\002")
  end
  r15_3 = r15_2(r15_3, [["([^"
]*)"]], "\001%1\002")
  if r15_0(r15_3, "\001[^\002$]*%$[%a_]") then
    r15_3 = r15_2(r15_2(r15_3, "\001([^\002$]*)(%$[%a_][%w_]*)", "%2.\001%1"),
      "\001([^\002$]*)(%$[%a_][%w_]*)", "%2.\001%1")
  end
  local r15_7 = r15_2
  r15_7 = r15_7(r15_3, "'([^'\n\001\002]*)'", "\001%1\002")
  r15_7 = r15_2(r15_7, "\001[^\002]*[^%w_:/%.%*%-%+=\003\002][^\002]*\002", "\001\007\002")
  r15_3 = r15_7
  r15_7 = r15_0
  r15_7 = r15_7(r15_3, "?>", 1, true)
  if r15_7 then
    local r15_8 = r15_2(r15_3, "%?>.-<%?", "\006")
    r15_8 = r15_2(r15_8, "\006[pP][hH][pP]", ";")
    r15_3 = r15_8
    r15_8 = r15_2
    r15_8 = r15_8(r15_3, "\006=", ";echo ")
    r15_3 = r15_8
    r15_8 = r15_2
    local r15_9 = r15_3
    r15_8 = r15_8(r15_9, "\006", ";")
    r15_3 = r15_8
    r15_8 = r15_0
    r15_9 = r15_3
    r15_8 = r15_8(r15_9, "?>", 1, true)
    if r15_8 then
      local r15_10 = r15_1
      r15_10 = r15_10(r15_3, 1, r15_8 - 1)
      r15_3 = r15_10 .. ";"
    end
  end
  local r15_11 = r15_2(r15_3, "<%?[pP][hH][pP]", " ")
  r15_11 = r15_2(r15_11, "<%?=", " echo ")
  r15_3 = r15_11
  r15_11 = r15_2
  r15_11 = r15_11(r15_3, "<%?", " ")
  r15_3 = r15_11
  r15_11 = r15_0
  local r15_12 = r15_3
  r15_11 = r15_11(r15_12, "/*", 1, true)
  if r15_11 then
    r15_3 = r15_2(r15_2(r15_3, "([%s;{}%(%),])/%*.-%*/", "%1 "), "(%w)/%*[^/\n\001\002]-%*/", "%1 ")
  end
  r15_11 = r15_0
  r15_12 = r15_3
  r15_11 = r15_11(r15_12, "//", 1, true)
  if r15_11 then
    r15_3 = r15_2(r15_3, [[([;{}%s%)])//[^
]*]], "%1")
  end
  r15_11 = r15_0
  r15_11 = r15_11(r15_3, "#", 1, true)
  if r15_11 then
    r15_3 = r15_2(r15_3, [[([;{}%s%)])#[^%[
][^
]*]], "%1")
  end
  local r15_13 = false
  r15_12 = r15_0
  if r15_12(r15_3, "64_", 1, true) then
    r15_3 = r15_2(r15_3,
      "[bB][aA][sS][eE]64_[dD][eE][cC][oO][dD][eE]%s*%(%s*\001([^\002]*)\002%s*%)",
      function(p18_0)
        if not (#p18_0 < 4) and not (#p18_0 > 4096) and not r15_0(p18_0, "[\003\007]") then
          local r18_0, r18_1 = pcall(MpCommon.Base64Decode, p18_0)
          if r18_0
            and type(r18_1) == "string"
            and #r18_1 ~= 0
            and not (#r18_1 > 64)
            and not r15_0(r18_1, "[^%w_:/%.%*%-]") then
            r15_13 = true
            return "\001!" .. r18_1 .. "\002"
          end
          return nil
        end
        return nil
      end,
      32)
  end
  r15_12 = r15_0
  r15_12 = r15_12(r15_3, "\001", 1, true)
  if r15_12 then
    local r15_14, r15_15 = string.lower, r15_1
    r15_14 = r15_14(r15_15(r15_3, 1, r15_12 - 1))
    r15_15 = r15_1
    r15_15 = r15_15(r15_3, r15_12)
    r15_3 = r15_14 .. r15_15
    r15_14 = r15_2(r15_3, "\002[^\001]*\001", string.lower)
    r15_3 = r15_14
    r15_14 = r15_2(r15_3, "\002[^\001]*$", string.lower)
    r15_3 = r15_14
  else
    r15_3 = string.lower(r15_3)
  end
  local r15_16 = r15_2(r15_2(r15_3, "%s+", " "), " ?([^%w_ ]) ?", "%1")
  return r15_16, r15_13
end

function WsPhpAnalyze(p19_0, p19_1)
  local r19_0, r19_1, r19_2, r19_3, r19_4, r19_5, r19_6, r19_7, r19_8, r19_9, r19_10, r19_11, r19_12, r19_13
  local r19_14 = {}
  if type(p19_0) == "string" then
    local r19_15 = string.find
    local r19_16 = string.sub
    local r19_17 = string.lower
    local r19_18 = string.gsub
    local r19_19 = string.gmatch
    local r19_20 = string.match
    local r19_21 = {
      system = true, exec = true, shell_exec = true, passthru = true, popen = true, proc_open = true,
      pcntl_exec = true, assert = true, create_function = true, call_user_func = true,
      call_user_func_array = true
    }
    local r19_22 = {
      _get = true, _post = true, _request = true, _cookie = true, _files = true, _server = true,
      _env = true, _session = true, globals = true, this = true
    }
    local r19_23 = { _get = true, _post = true, _request = true, _cookie = true, _files = true }

    local function r19_24(p20_0, p20_1, p20_2, p20_3)
      local r20_0 = p20_3 or p19_0
      local r20_1 = p20_0 .. "("
      local r20_2, r20_3, r20_4 = 1, 0, 0
      while r20_3 < p20_1 and r20_4 < p20_1 * 4 + 12 do
        local r20_5, r20_6 = r19_15(r20_0, r20_1, r20_2, true)
        if not r20_5 then
          return
        end
        r20_2 = r20_6 + 1
        r20_4 = r20_4 + 1
        local r20_7 = true
        if r20_5 > 1 then
          local r20_8 = r19_16(r20_0, r20_5 - 1, r20_5 - 1)
          if r19_15(r20_8, "[%w_%$]") then
            r20_7 = false
          elseif r20_8 == ">" or r20_8 == ":" then
            local r20_9 = r19_16
            local r20_10 = r20_0
            local r20_11 = r20_5 > 2 and r20_5 - 2 or 1
            r20_9 = r20_9(r20_10, r20_11, r20_5 - 1)
            if r20_9 == "->" or r20_9 == "::" then
              r20_7 = false
            end
          elseif r20_8 == "\\" then
            if r20_5 > 2 and r19_15(r19_16(r20_0, r20_5 - 2, r20_5 - 2), "[%w_]") then
              r20_7 = false
            end
          elseif r20_8 == " " or r20_8 == "&" then
            local r20_12 = r19_16
            local r20_13 = r20_0
            local r20_14 = r20_5 > 10 and r20_5 - 10 or 1
            r20_12 = r20_12(r20_13, r20_14, r20_5 - 1)
            r20_13 = r19_15
            if r20_13(r20_12, "function[ &]$") or r19_15(r20_12, "new $") then
              r20_7 = false
            end
          end
        end
        if r20_7 then
          r20_3 = r20_3 + 1
          local r20_15, r20_16 = r19_15(r20_0, "^%b()", r20_6)
          local r20_17 = nil
          if r20_15 then
            r20_17 = r19_16(r20_0, r20_15 + 1, r20_16 - 1)
          else
            r20_17 = r19_16(r20_0, r20_6 + 1, r20_6 + 240)
          end
          if #r20_17 > 1200 then
            r20_17 = r19_16(r20_17, 1, 1200)
          end
          p20_2(r20_17, r20_5)
        end
      end
      if p20_3 and r20_3 < p20_1 then
        r19_14["Analysis.Incomplete"] = true
      end
    end

    local function r19_25(p21_0, p21_1)
      local r21_0 = false
      r19_24(p21_0, 1,
        function()
          r21_0 = true
        end,
        p21_1)
      return r21_0
    end

    local function r19_26(p23_0)
      return r19_15(p23_0, "headers(", 1, true) ~= nil
        and (r19_25("getallheaders", p23_0) or r19_25("apache_request_headers", p23_0))
    end

    local function r19_27(p24_0, p24_1)
      return r19_15(p24_0, "^" .. p24_1) ~= nil
        or r19_15(p24_0, "[^$:]" .. p24_1) ~= nil
        or r19_15(p24_0, "^:" .. p24_1) ~= nil
        or r19_15(p24_0, "[^:]:" .. p24_1) ~= nil
    end

    local function r19_28(p25_0)
      return r19_27(p25_0, "%$_post%f[^%w_]")
        or r19_27(p25_0, "%$_get%f[^%w_]")
        or r19_27(p25_0, "%$_request%f[^%w_]")
        or r19_27(p25_0, "%$_cookie%f[^%w_]")
        or r19_27(p25_0, "%$_files%f[^%w_]")
    end

    local r19_29 = "[pP][hH][pP]://[iI][nN][pP][uU][tT]"

    local function r19_30(p26_0)
      if r19_15(p26_0, "$_", 1, true) then
        if r19_28(p26_0) then
          return true
        end
        if r19_15(p26_0, r19_29) then
          return true
        end
        if r19_26(p26_0) then
          return true
        end
        if r19_27(p26_0, "%$_server%[%$") then
          return true
        end
        if r19_27(p26_0, "%$_server%[\001!?[hH][tT][tT][pP]_") then
          return true
        end
        return false
      end
      if r19_15(p26_0, r19_29) then
        return true
      end
      if r19_26(p26_0) then
        return true
      end
      return false
    end

    local function r19_31(p27_0)
      if r19_15(p27_0, "(", 1, true) then
        if r19_15(p27_0, "escapeshell", 1, true) then
          p27_0 = r19_18(r19_18(p27_0, "escapeshellarg%b()", ""), "escapeshellcmd%b()", "")
        end
        if r19_15(p27_0, "isset(", 1, true) then
          p27_0 = r19_18(p27_0, "isset%b()", "")
        end
        if r19_15(p27_0, "empty(", 1, true) then
          p27_0 = r19_18(p27_0, "empty%b()", "")
        end
        if r19_15(p27_0, "count(", 1, true) then
          p27_0 = r19_18(p27_0, "count%b()", "")
        end
        if r19_15(p27_0, "strlen(", 1, true) then
          p27_0 = r19_18(p27_0, "strlen%b()", "")
        end
        if r19_15(p27_0, "md5(", 1, true) then
          p27_0 = r19_18(p27_0, "md5%b()", "")
        end
        if r19_15(p27_0, "sha1(", 1, true) then
          p27_0 = r19_18(p27_0, "sha1%b()", "")
        end
        return p27_0
      end
      return p27_0
    end

    local function r19_32(p28_0)
      if r19_15(p28_0, "val(", 1, true) then
        p28_0 = r19_18(r19_18(p28_0, "intval%b()", ""), "floatval%b()", "")
      end
      if r19_15(p28_0, "absint(", 1, true) then
        p28_0 = r19_18(p28_0, "absint%b()", "")
      end
      if r19_15(p28_0, "(int)", 1, true) then
        p28_0 = r19_18(r19_18(p28_0, "%(int%)%$[%w_]+%b[]", ""), "%(int%)%$[%w_]+", "")
      end
      if r19_15(p28_0, "(float)", 1, true) then
        p28_0 = r19_18(r19_18(p28_0, "%(float%)%$[%w_]+%b[]", ""), "%(float%)%$[%w_]+", "")
      end
      return p28_0
    end

    local r19_33 = {
      "base64_decode", "gzinflate", "gzuncompress", "gzdecode", "str_rot13", "hex2bin",
      "convert_uudecode", "strrev"
    }
    for r19_34 = 1, #r19_33 do
      if r19_25(r19_33[r19_34]) then
        r19_14["Xform.Decode"] = true
        break
      end
    end
    if p19_1
      or r19_15(p19_0, "pack(\001H*\002", 1, true)
      or r19_15(p19_0, "pack(\001h*\002", 1, true) then
      r19_14["Xform.Decode"] = true
    end
    if r19_25("chr") and r19_25("ord") and r19_15(p19_0, "^", 1, true) then
      r19_14["Xform.CharLoop"] = true
    end
    local r19_35 = false
    if p19_1 then
      r19_35 = true
    end

    local function r19_36(p29_0)
      if r19_15(p29_0, "\007", 1, true) then
        return nil
      end
      if r19_16(p29_0, 1, 1) == "!" then
        return r19_16(p29_0, 2)
      end
      return p29_0
    end

    local function r19_37(p30_0)
      if #p30_0 <= 64 and not r19_15(p30_0, "[^%w_:/%.%*%-]") then
        return "\001!" .. p30_0 .. "\002"
      end
      return "\001\007\002"
    end

    local function r19_38(p31_0)
      if r19_15(p31_0, "\002.\001", 1, true) then
        p31_0 = r19_18(p31_0, "\002%.\001!?", "\003")
      end
      if r19_15(p31_0, "\003", 1, true) then
        p31_0 = r19_18(r19_18(p31_0, "\001!?([^\002]*\003[^\002]*)\002", "\001!%1\002"), "\003", "")
      end
      return p31_0
    end

    local function r19_39(p32_0)
      local r32_0, r32_1 = 0, 0
      if r19_15(p32_0, "pack(", 1, true) then
        local r32_2, r32_3 = r19_18(p32_0, "pack%(\001!?([hH])%*\002,\001([^\002]*)\002%)",
          function(p33_0, p33_1)
            local r33_0 = r19_36(p33_1)
            local r33_1 = r33_0 and r0_0(p33_0, r33_0)
            if r33_1 then
              r19_35 = true
              return r19_37(r33_1)
            end
            return nil
          end,
          32)
        r32_1 = r32_3
        p32_0 = r32_2
        r32_0 = r32_0 + r32_1
      end
      if r19_15(p32_0, "hex2bin(", 1, true) then
        local r32_4, r32_5 = r19_18(p32_0, "hex2bin%(\001([^\002]*)\002%)",
          function(p34_0)
            local r34_0 = r19_36(p34_0)
            local r34_1 = r34_0 and WsPhpUnhex(r34_0)
            if r34_1 then
              r19_35 = true
              return r19_37(r34_1)
            end
            return nil
          end,
          32)
        r32_1 = r32_5
        p32_0 = r32_4
        r32_0 = r32_0 + r32_1
      end
      if r19_15(p32_0, "base64_decode(", 1, true) then
        local r32_6, r32_7 = r19_18(p32_0, "base64_decode%(\001([^\002]*)\002%)",
          function(p35_0)
            local r35_0 = r19_36(p35_0)
            if r35_0 and not (#r35_0 < 4) and not (#r35_0 > 4096) then
              local r35_1, r35_2 = pcall(MpCommon.Base64Decode, r35_0)
              if r35_1 and type(r35_2) == "string" and #r35_2 ~= 0 then
                r19_35 = true
                return r19_37(r35_2)
              end
              return nil
            end
            return nil
          end,
          32)
        r32_1 = r32_7
        p32_0 = r32_6
        r32_0 = r32_0 + r32_1
      end
      if r19_15(p32_0, "strrev(", 1, true) then
        local r32_8, r32_9 = r19_18(p32_0, "strrev%(\001([^\002]*)\002%)",
          function(p36_0)
            local r36_0 = r19_36(p36_0)
            if r36_0 and #r36_0 ~= 0 and not (#r36_0 > 4096) then
              r19_35 = true
              return r19_37(string.reverse(r36_0))
            end
            return nil
          end,
          32)
        r32_1 = r32_9
        p32_0 = r32_8
        r32_0 = r32_0 + r32_1
      end
      if r19_15(p32_0, "str_rot13(", 1, true) then
        local r32_10, r32_11 = r19_18(p32_0, "str_rot13%(\001([^\002]*)\002%)",
          function(p37_0)
            local r37_0 = r19_36(p37_0)
            if r37_0 and #r37_0 ~= 0 and not (#r37_0 > 4096) then
              r19_35 = true
              return r19_37(WsPhpRot13(r37_0))
            end
            return nil
          end,
          32)
        r32_1 = r32_11
        p32_0 = r32_10
        r32_0 = r32_0 + r32_1
      end
      return p32_0, r32_0
    end

    if r19_15(p19_0, "chr(", 1, true) then
      p19_0 = r19_18(p19_0, "chr%((%d+)%)",
        function(p38_0)
          local r38_0 = tonumber(p38_0)
          if r38_0 and not (r38_0 > 255) then
            return r19_37(string.char(r38_0))
          end
          return nil
        end,
        128)
    end
    p19_0 = r19_38(p19_0)
    for r19_40 = 1, 2 do
      local r19_41 = 0
      local r19_42, r19_43 = r19_39(p19_0)
      r19_41 = r19_43
      p19_0 = r19_42
      if r19_41 == 0 then
        break
      end
      local r19_44 = r19_38(p19_0)
      p19_0 = r19_44
    end
    if r19_35 then
      r19_14["Xform.LitDecode"] = true
    end
    local r19_45 = #p19_0
    local r19_46 = {}
    local r19_47, r19_48, r19_49 = nil, 1, 0
    for r19_50 = 1, 160 do
      local r19_51, r19_52 = r19_15(p19_0, "%f[%w_]function%f[^%w_]", r19_48)
      if not r19_51 then
        r19_48 = r19_45 + 1
        break
      end
      r19_48 = r19_52 + 1
      local r19_53, r19_54 = r19_15(p19_0, "^%s*&?[%w_]*%b()", r19_48)
      if r19_54 then
        local r19_55 = r19_15(p19_0, "{", r19_54 + 1, true)
        if r19_55
          and r19_55 - r19_54 <= 256
          and not r19_15(r19_16(p19_0, r19_54 + 1, r19_55 - 1), ";", 1, true) then
          local r19_56, r19_57 = r19_15(p19_0, "^%b{}", r19_55)
          if not r19_57 then
            r19_47 = r19_55
            r19_14["Analysis.Incomplete"] = true
            break
          end
          while r19_49 > 0 and r19_46[r19_49].last < r19_55 do
            r19_49 = r19_46[r19_49].parent
          end
          r19_46[#r19_46 + 1] = { first = r19_55 + 1, last = r19_57 - 1, parent = r19_49 }
          r19_49 = #r19_46
        end
      end
    end
    if r19_48 <= r19_45 and not r19_47 then
      r19_47 = r19_15(p19_0, "%f[%w_]function%f[^%w_]", r19_48)
      if r19_47 then
        r19_14["Analysis.Incomplete"] = true
      end
    end
    local r19_58 = {}

    local function r19_59(p39_0)
      if r19_47 and r19_47 <= p39_0 then
        return nil
      end
      if r19_58[p39_0] == nil then
        local r39_0 = 1
        local r39_1 = #r19_46
        local r39_2 = 0
        while r39_0 <= r39_1 do
          local r39_3 = r39_0 + (r39_1 - r39_0 - (r39_1 - r39_0) % 2) / 2
          if r19_46[r39_3].first <= p39_0 then
            r39_0 = r39_3 + 1
            r39_2 = r39_3
          else
            r39_1 = r39_3 - 1
          end
        end
        while r39_2 > 0 and r19_46[r39_2].last < p39_0 do
          r39_2 = r19_46[r39_2].parent
        end
        r19_58[p39_0] = r39_2
        return r39_2
      end
      return r19_58[p39_0]
    end

    local r19_60 = false
    local r19_61, r19_62 = nil, nil
    local r19_63, r19_64 = 0, 1
    local r19_65 = r19_45 + 1

    local function r19_66(p40_0)
      r19_60 = false
      r19_63 = r19_59(p40_0)
      r19_64 = r19_63 and r19_63 > 0 and r19_46[r19_63].first or 1
      r19_65 = p40_0
      return r19_63 ~= nil
    end

    local function r19_67(p41_0)
      local r41_0 = r19_16(p19_0, p41_0 > 2 and p41_0 - 2 or 1, p41_0 - 1)
      return r41_0 ~= "::" and r41_0 ~= "->" and r19_16(r41_0, -1) ~= "$"
    end

    local r19_68 = {}
    local r19_69, r19_70 = 0, 0
    local r19_71, r19_72, r19_73 = r19_19(p19_0, "\001!([acepsACEPS][%w_]+)\002")
    for r19_74 in r19_71, r19_72, r19_73 do
      r19_70 = r19_70 + 1
      if r19_70 > 60 then
        break
      end
      local r19_75 = r19_17
      r19_75 = r19_75(r19_74)
      if r19_21[r19_75] and not r19_68[r19_75] then
        r19_68[r19_75] = true
        r19_69 = r19_69 + 1
      end
    end
    if r19_69 >= 1 then
      r19_14["Indirect.HiddenSink"] = true
    end
    if r19_69 >= 3 then
      r19_14["Indirect.HiddenSinkMulti"] = true
    end
    r19_71 = {}
    local r19_76 = 0
    local r19_77
    r19_72, r19_73, r19_77 = r19_19(p19_0, "%$([%a_][%w_]*)=\001(!?)([acepsACEPS][%w_]+)\002")
    for r19_78, r19_79, r19_80 in r19_72, r19_73, r19_77 do
      r19_76 = r19_76 + 1
      if r19_76 > 200 then
        break
      end
      local r19_81 = r19_17
      r19_81 = r19_81(r19_80)
      r19_81 = r19_21[r19_81]
      if r19_81 then
        if r19_79 == "!" then
          r19_71[r19_78] = "hidden"
        else
          r19_71[r19_78] = "plain"
        end
      end
    end
    local r19_82 = false
    r19_73 = r19_15(p19_0, "=$_server;", 1, true)
    if r19_73 then
      r19_82 = true
    end

    function r19_73(p42_0)
      local r42_0 = p42_0
      for r42_1 = 1, 32 do
        local r42_2, r42_3, r42_4 = r19_15(p19_0, "([%(%[%){},;%]])", r42_0)
        if not r42_2 then
          if r19_45 - p42_0 < 1500 then
            return r19_16(p19_0, p42_0)
          end
          break
        end
        if r42_2 - p42_0 > 1500 then
          break
        end
        if r42_4 ~= "(" and r42_4 ~= "[" then
          return r19_16(p19_0, p42_0, r42_2 - 1)
        end
        local r42_5 = nil
        if r42_4 == "(" then
          r42_3, r42_5 = r19_15(p19_0, "^%b()", r42_2)
        else
          r42_3, r42_5 = r19_15(p19_0, "^%b[]", r42_2)
        end
        if not r42_5 or r42_5 - p42_0 > 1500 then
          break
        end
        r42_0 = r42_5 + 1
      end
      r19_14["Analysis.Incomplete"] = true
      return ""
    end

    r19_77 = {}
    local r19_83 = r19_15
    r19_83 = r19_83(p19_0, "foreach(", 1, true)
    if r19_83 then
      local r19_84 = 0
      r19_0, r19_1, r19_2 = r19_19(p19_0, "()foreach%(([^;{]-) ?as ?&?(%$[^%)]*)%)")
      local r19_85, r19_86 = nil, nil
      for r19_87, r19_88, r19_89 in r19_0, r19_1, r19_2 do
        r19_84 = r19_84 + 1
        if r19_84 > 40 then
          break
        end
        r19_3, r19_4, r19_5 = r19_19(r19_89, "%$([%a_][%w_]*)")
        r19_6, r19_7 = r19_85, r19_86
        for r19_90 in r19_3, r19_4, r19_5 do
          if not r19_77[r19_90] then
            r19_77[r19_90] = {}
          end
          local r19_91 = r19_77[r19_90]
          local r19_92 = #r19_91 + 1
          local r19_93 = {}
          r19_93.expr = r19_88
          r19_93.pos = r19_87
          local r19_94 = r19_59
          r19_94 = r19_94(r19_87)
          r19_93.scope = r19_94
          r19_91[r19_92] = r19_93
          r19_6, r19_7 = r19_92, r19_93
        end
        r19_85, r19_86 = r19_6, r19_7
      end
      r19_8, r19_9 = r19_85, r19_86
    else
      r19_8 = nil
      r19_9 = nil
    end
    local r19_95 = {}
    local r19_96, r19_97 = 0, nil

    local function r19_98(p43_0)
      if r19_60 then
        return r19_61(p43_0, r19_65)
      end
      return r19_30(p43_0) or r19_61(p43_0, r19_65)
    end

    local function r19_99(p44_0, p44_1, p44_2)
      local r44_0 = r19_65
      r19_65 = p44_2
      local r44_1 = r19_97(p44_0, p44_1)
      r19_65 = r44_0
      return r44_1
    end

    local function r19_100(p45_0, p45_1, p45_2)
      local r45_0 = r19_20(r19_16(p19_0, p45_2, p45_0 - 1), "([^;{}]*)$")
      return (r45_0 == "" or r45_0 == "@") and not r19_15(r19_16(p19_0, p45_0, p45_1 - 1), "[{}]")
    end

    local function r19_101(p46_0, p46_1)
      local r46_0 = p46_0 .. ":" .. r19_65 .. (r19_60 and ":h" or ":r")
      local r46_1 = r19_95[r46_0]
      if r46_1 == nil then
        if not r19_22[p46_0] and r19_63 ~= nil then
          if not (p46_1 > 5) and not (r19_96 >= 60) then
            r19_96 = r19_96 + 1
            r19_95[r46_0] = 0
            local r46_2 = 0
            local r46_3 = r19_64
            local r46_4 = "$" .. p46_0 .. "="
            local r46_5, r46_6 = r19_64, 0
            while r46_6 < 6 do
              local r46_7, r46_8 = r19_15(p19_0, r46_4, r46_5, true)
              if not r46_7 then
                break
              end
              if r19_65 <= r46_7 then
                break
              end
              r46_5 = r46_8 + 1
              r46_6 = r46_6 + 1
              local r46_9 = r19_16(p19_0, r46_8 + 1, r46_8 + 1)
              if r46_9 ~= "=" and r46_9 ~= ">" and r19_67(r46_7) and r19_59(r46_7) == r19_63 then
                local r46_10 = r19_99(r19_73(r46_8 + 1), p46_1 + 1, r46_7)
                if r19_100(r46_7, r19_65, r19_64) then
                  r46_3 = r46_7
                  r46_2 = r46_10
                elseif r46_2 < r46_10 then
                  r46_2 = r46_10
                end
              end
            end
            r46_4 = "$" .. p46_0 .. ".="
            r46_5, r46_6 = r46_3, 0
            while r46_6 < 4 and r46_2 < 2 do
              local r46_11, r46_12 = r19_15(p19_0, r46_4, r46_5, true)
              if not r46_11 then
                break
              end
              if r19_65 <= r46_11 then
                break
              end
              r46_5 = r46_12 + 1
              r46_6 = r46_6 + 1
              if r19_67(r46_11) and r19_59(r46_11) == r19_63 then
                local r46_13 = r19_99(r19_73(r46_12 + 1), p46_1 + 1, r46_11)
                if r46_2 < r46_13 then
                  r46_2 = r46_13
                end
              end
            end
            r46_4 = "$" .. p46_0 .. "["
            r46_5, r46_6 = r46_3, 0
            while r46_6 < 8 and r46_2 < 2 do
              local r46_14, r46_15 = r19_15(p19_0, r46_4, r46_5, true)
              if not r46_14 then
                break
              end
              if r19_65 <= r46_14 then
                break
              end
              r46_5 = r46_15 + 1
              r46_6 = r46_6 + 1
              local r46_16 = r46_15
              local r46_17 = r19_67(r46_14)
              r46_17 = r46_17 and r19_59(r46_14) == r19_63
              local r46_18 = 0
              while r46_17 and r19_16(p19_0, r46_16, r46_16) == "[" do
                local r46_19, r46_20 = r19_15(p19_0, "^%b[]", r46_16)
                r46_18 = r46_18 + 1
                if not r46_20 or r46_18 > 6 then
                  r19_14["Analysis.Incomplete"] = true
                  r46_17 = false
                  break
                end
                r46_16 = r46_20 + 1
              end
              if r46_17 and r19_16(p19_0, r46_16, r46_16) == "=" then
                local r46_21 = r19_16(p19_0, r46_16 + 1, r46_16 + 1)
                if r46_21 ~= "=" and r46_21 ~= ">" then
                  local r46_22 = r19_99(r19_73(r46_16 + 1), p46_1 + 1, r46_14)
                  if r46_2 < r46_22 then
                    r46_2 = r46_22
                  end
                end
              end
            end
            local r46_23 = r19_77[p46_0]
            if r46_23 and r46_2 < 2 then
              for r46_24, r46_25 in ipairs(r46_23) do
                if r46_25.scope == r19_63 and r46_25.pos >= r46_3 and r46_25.pos < r19_65 then
                  local r46_26 = r19_20(r46_25.expr, "^%$([%a_][%w_]*)$")
                  local r46_27 = nil
                  r46_27 = r46_26 and r19_62(r46_26, r46_25.pos, 0) and 2
                    or r19_99(r46_25.expr, p46_1 + 1, r46_25.pos)
                  if r46_2 < r46_27 then
                    r46_2 = r46_27
                  end
                end
              end
            end
            r19_95[r46_0] = r46_2
            return r46_2
          end
          r19_14["Analysis.Incomplete"] = true
          return 0
        end
        return 0
      end
      return r46_1
    end

    function r19_97(p47_0, p47_1)
      if p47_0 == "$_server" then
        r19_82 = true
      end
      local r47_0 = r19_31(p47_0)
      local r47_1 = r19_32(r47_0)
      if r19_98(r47_1) then
        return 2
      end
      do
        local r47_2, r47_3 = 0, 0
        local r47_4 = r19_15(r47_1, "$", 1, true)
        local r47_5
        if r47_4 then
          local r47_6, r47_7, r47_8 = r19_19(r47_1, "%$([%a_][%w_]*)")
          r47_5 = r47_2
          for r47_9 in r47_6, r47_7, r47_8 do
            r47_3 = r47_3 + 1
            if r47_3 > 8 then
              r47_5 = r47_2
              break
            end
            local r47_10 = r19_101(r47_9, p47_1)
            if r47_10 == 2 then
              return 2
            end
            if r47_2 < r47_10 then
              r47_2 = r47_10
            end
          end
        else
          r47_5 = r47_2
        end
        local r47_11 = r47_5 == 1
        local r47_12
        if r47_11 or r47_1 == r47_0 then
          r47_12 = r47_11
        elseif r19_98(r47_0) then
          r47_12 = true
        else
          local r47_13 = 0
          local r47_14, r47_15, r47_16 = r19_19(r47_0, "%$([%a_][%w_]*)")
          r47_12 = r47_11
          for r47_17 in r47_14, r47_15, r47_16 do
            r47_13 = r47_13 + 1
            if r47_13 > 8 then
              break
            end
            if r19_101(r47_17, p47_1) >= 1 then
              r47_12 = true
              break
            end
          end
        end
        if r47_12 then
          local r47_18 = r19_15(p47_0, "chr(", 1, true)
          if r47_18 then
            return 2
          end
          return 1
        end
        return 0
      end
    end

    local function r19_102(p48_0, p48_1, p48_2)
      if r19_66(p48_1) then
        r19_60 = p48_2 == true
        return r19_97(p48_0, 0) == 2
      end
      return false
    end

    local function r19_103(p49_0)
      local r49_0 = {}
      local r49_1, r49_2, r49_3 = 1, 1, 0
      while r49_3 < 32 do
        local r49_4, r49_5, r49_6 = r19_15(p49_0, "([%(%[{,])", r49_2)
        if not r49_4 then
          r49_0[#r49_0 + 1] = r19_16(p49_0, r49_1)
          return r49_0
        end
        r49_3 = r49_3 + 1
        if r49_6 == "," then
          r49_0[#r49_0 + 1] = r19_16(p49_0, r49_1, r49_4 - 1)
          local r49_7 = r49_4 + 1
          r49_2 = r49_4 + 1
          r49_1 = r49_7
          if #r49_0 == 3 then
            return r49_0
          end
        else
          local r49_8
          if r49_6 == "(" then
            local r49_9
            r49_8 = r49_9
          elseif r49_6 == "[" then
            local r49_10
            r49_8 = r49_10
          else
            local r49_11
            r49_8 = r49_11
          end
          if not r49_8 then
            r19_14["Analysis.Incomplete"] = true
            return {}
          end
          r49_2 = r49_8 + 1
        end
      end
      r19_14["Analysis.Incomplete"] = true
      return {}
    end

    local function r19_104(p50_0, p50_1, p50_2)
      local r50_0 = "$" .. p50_0 .. "="
      local r50_1 = r19_59(p50_1)
      local r50_2, r50_3 = r50_1 and r50_1 > 0 and r19_46[r50_1].first or 1, 0
      while r50_3 < 24 do
        local r50_4, r50_5 = r19_15(p19_0, r50_0, r50_2, true)
        if not r50_4 or p50_1 <= r50_4 then
          return true
        end
        r50_3 = r50_3 + 1
        r50_2 = r50_5 + 1
        local r50_6 = r19_16(p19_0, r50_5 + 1, r50_5 + 1)
        if r50_6 ~= "="
          and r50_6 ~= ">"
          and r19_67(r50_4)
          and r50_1 ~= nil
          and r19_59(r50_4) == r50_1 then
          local r50_7 = p50_2
          r50_7(r19_73(r50_5 + 1), r50_4)
        end
      end
      r19_14["Analysis.Incomplete"] = true
      return false
    end

    local function r19_105(p51_0, p51_1)
      local r51_0, r51_1
      if r19_104(p51_0, p51_1,
        function(p52_0, p52_1)
          r51_0, r51_1 = p52_0, p52_1
        end) then
        return r51_0, r51_1
      end
      return nil
    end

    function r19_62(p53_0, p53_1, p53_2)
      if p53_0 == "_server" then
        local r53_0 = r19_16(p19_0, p53_1 > 2 and p53_1 - 2 or 1, p53_1 - 1)
        return r53_0 ~= "::" and r19_16(r53_0, -1) ~= "$"
      end
      local r53_1 = p53_0 .. ":" .. p53_1 .. ":s"
      local r53_2 = r19_95[r53_1]
      if r53_2 == nil then
        local r53_3 = r19_59(p53_1)
        if r53_3 == nil then
          return false
        end
        if not (p53_2 >= 4) and not (r19_96 >= 60) then
          r19_96 = r19_96 + 1
          r19_95[r53_1] = -1
          local r53_4 = r53_3 > 0 and r19_46[r53_3].first or 1
          local r53_5 = false
          local r53_6 = r19_104(p53_0, p53_1,
            function(p54_0, p54_1)
              local r54_0, r54_1 = r19_20(p54_0, "^(&?)%$([%a_][%w_]*)$")
              local r54_2 = r54_0 == "&" and p53_1 or p54_1
              local r54_3 = r54_1 ~= nil and r19_62(r54_1, r54_2, p53_2 + 1)
              if r54_3 or r19_100(p54_1, p53_1, r53_4) then
                r53_5 = r54_3
              end
            end)
          r19_95[r53_1] = r53_6 and r53_5 and 2 or 0
          return r19_95[r53_1] == 2
        end
        r19_14["Analysis.Incomplete"] = true
        return false
      end
      if r53_2 == -1 then
        r19_14["Analysis.Incomplete"] = true
      end
      return r53_2 == 2
    end

    function r19_61(p55_0, p55_1)
      if r19_26(p55_0) then
        return true
      end
      if r19_15(p55_0, "[", 1, true) then
        local r55_0 = 0
        for r55_1, r55_2, r55_3 in r19_19(p55_0, "()%$([%a_][%w_]*)(%b[])") do
          r55_0 = r55_0 + 1
          if r55_0 > 12 then
            r19_14["Analysis.Incomplete"] = true
            return false
          end
          local r55_4 = r19_16
          local r55_5 = r55_1 > 2 and r55_1 - 2 or 1
          r55_4 = r55_4(p55_0, r55_5, r55_1 - 1)
          if r55_4 ~= "::" and r19_16(r55_4, -1) ~= "$" and r19_62(r55_2, p55_1, 0) then
            local r55_6 = r19_20(r55_3, "^%[\001!?([^\002]*)\002%]$")
            local r55_7 = r19_20(r55_3, "^%[%$([%a_][%w_]*)%]$")
            if r55_7 then
              local r55_8 = r19_105(r55_7, p55_1)
              r55_6 = r55_8 and r19_20(r55_8, "^\001!?([^\002]*)\002$")
              if not r55_6 then
                return true
              end
            end
            if r55_6 and r19_16(r19_17(r55_6), 1, 5) == "http_" then
              return true
            end
          end
        end
        return false
      end
      return false
    end

    local function r19_106(p56_0, p56_1, p56_2)
      if p56_2 >= 4 then
        r19_14["Analysis.Incomplete"] = true
        return nil
      end
      local r56_0 = r19_20(p56_0, "^(%b())$")
      if r56_0 then
        p56_0 = r19_16(r56_0, 2, -2)
      end
      local r56_1 = r19_20(p56_0, "^\001!?([^\002]*)\002$")
      if r56_1 then
        if r19_15(r56_1, "\007", 1, true) then
          return nil
        end
        return "l:" .. r19_17(r56_1)
      end
      local r56_2 = r19_20(p56_0, "^%$([%a_][%w_]*)$")
      if r56_2 then
        local r56_3, r56_4 = r19_105(r56_2, p56_1)
        local r56_5 = r56_4 or 1
        local r56_6 = nil
        local r56_7 = r19_59(p56_1)
        for r56_8 = 1, 8 do
          local r56_9, r56_10 = r19_15(p19_0, "$" .. r56_2 .. ".=", r56_5, true)
          if not r56_9 or p56_1 <= r56_9 then
            break
          end
          r56_5 = r56_10 + 1
          if r19_67(r56_9) and r19_59(r56_9) == r56_7 then
            r56_6 = r56_9
          end
        end
        local r56_11 = r19_15
        local r56_12 = p19_0
        local r56_13, r56_14 = "$", r56_2
        local r56_15 = r56_13 .. r56_14 .. ".="
        r56_14 = r56_5
        r56_11 = r56_11(r56_12, r56_15, r56_14, true)
        if r56_11 and r56_11 < p56_1 then
          r19_14["Analysis.Incomplete"] = true
          return nil
        end
        local r56_16 = r19_15
        local r56_17 = p19_0
        r56_14 = "%$"
        local r56_18 = r56_2
        local r56_19 = r56_14 .. r56_18 .. "%b[]="
        r56_18 = r56_4 or 1
        r56_16 = r56_16(r56_17, r56_19, r56_18)
        if r56_16 and r56_16 < p56_1 and r19_59(r56_16) == r56_7 then
          r19_14["Analysis.Incomplete"] = true
          return nil
        end
        if r56_6 then
          local r56_20 = r56_6
          return "m:" .. r56_20
        end
        if r56_3 then
          local r56_21 = r19_106(r56_3, r56_4, p56_2 + 1)
          if r56_21 then
            return r56_21
          end
        end
        local r56_22 = r56_2
        return "v:" .. r56_22 .. ":" .. (r56_4 or 0)
      end
      local r56_23 = {}
      local r56_24 = {}
      local r56_25, r56_26 = true, 1
      for r56_27 = 1, 8 do
        local r56_28, r56_29 = r19_15(p56_0, "^%$[%a_][%w_]*", r56_26)
        if not r56_28 then
          r56_28, r56_29 = r19_15(p56_0, "^\001[^\002]*\002", r56_26)
        end
        if not r56_28 then
          return nil
        end
        local r56_30 = r19_106(r19_16(p56_0, r56_28, r56_29), p56_1, p56_2 + 1)
        if not r56_30 then
          return nil
        end
        r56_23[#r56_23 + 1] = r56_30
        if r19_16(r56_30, 1, 2) == "l:" then
          r56_24[#r56_24 + 1] = r19_16(r56_30, 3)
        else
          r56_25 = false
        end
        if r56_29 == #p56_0 then
          if r56_25 then
            return "l:" .. table.concat(r56_24)
          end
          return "c:" .. table.concat(r56_23, "\004")
        end
        if r19_16(p56_0, r56_29 + 1, r56_29 + 1) ~= "." then
          return nil
        end
        r56_26 = r56_29 + 2
      end
      r19_14["Analysis.Incomplete"] = true
      return nil
    end

    local function r19_107(p57_0, p57_1, p57_2)
      if p57_2 >= 4 then
        r19_14["Analysis.Incomplete"] = true
        return nil
      end
      local r57_0 = r19_20(p57_0, "^%$([%a_][%w_]*)$")
      if r57_0 then
        local r57_1, r57_2 = r19_105(r57_0, p57_1)
        if r57_1 then
          return r19_107(r57_1, r57_2, p57_2 + 1)
        end
        return nil
      end
      local r57_3 = r19_20(p57_0, "^@?fopen(%b())$")
      if r57_3 then
        local r57_4 = r19_103(r19_16(r57_3, 2, -2))
        local r57_5 = r57_4[2] and r19_20(r57_4[2], "^\001!?([^\002]*)\002$")
        if r57_5 and not r19_15(r57_5, "[waxc+]") then
          return nil
        end
        return r57_4[1] and r19_106(r57_4[1], p57_1, 0) or nil
      end
      return nil
    end

    local r19_108 = r19_28
    r19_108 = r19_108(p19_0)
    if r19_108
      or r19_15(p19_0, r19_29)
      or r19_25("getallheaders")
      or r19_25("apache_request_headers") then
      r19_14["Src.Request"] = true
    end
    r19_108 = r19_27
    if r19_108(p19_0, "%$_server%[%$") then
      r19_14["Src.ServerDynKey"] = true
    end
    local r19_109 = r19_15(p19_0, "$_server", 1, true)
    if r19_109 and r19_15(p19_0, "\001!?[hH][tT][tT][pP]_") then
      local r19_110 = {
        http_host = true, http_user_agent = true, http_connection = true, http_cache_control = true,
        http_cookie = true, http_referer = true, http_content_type = true,
        http_content_length = true, http_authorization = true, http_x_requested_with = true,
        http_origin = true, http_pragma = true, http_upgrade_insecure_requests = true,
        http_upgrade = true, http_dnt = true, http_range = true, http_te = true, http_via = true,
        http_expect = true, http_keep_alive = true, http_proxy = true, http_client_ip = true,
        http_x_real_ip = true, http_x_cluster_client_ip = true, http_forwarded = true,
        http_forwarded_for = true, http_true_client_ip = true, http_x_http_method_override = true,
        http_x_original_url = true, http_x_rewrite_url = true, http_front_end_https = true,
        http_x_wap_profile = true, http_profile = true, http_x_csrf_token = true,
        http_x_xsrf_token = true
      }
      local r19_111 = {
        "http_x_forwarded", "http_sec_", "http_cf_", "http_if_", "http_accept", "http_x_wp_",
        "http_x_wc_", "http_x_hub_", "http_x_github_", "http_stripe_"
      }

      local function r19_112(p58_0)
        local r58_0 = r19_17(p58_0)
        local r58_1 = r19_110[r58_0]
        if not r58_1 then
          for r58_2 = 1, #r19_111 do
            local r58_3 = r19_111[r58_2]
            if r19_16(r58_0, 1, #r58_3) == r58_3 then
              r58_1 = true
              break
            end
          end
        end
        if not r58_1 then
          r19_14["Gate.CustomHeader"] = true
        end
      end

      local r19_113 = 0
      for r19_114, r19_115, r19_116 in r19_19(p19_0,
        "()%$([%a_][%w_]*)%[\001!?([hH][tT][tT][pP]_[%w_]+)\002%]") do
        r19_113 = r19_113 + 1
        if r19_113 > 60 then
          r19_14["Analysis.Incomplete"] = true
          break
        end
        if r19_62(r19_115, r19_114, 0) then
          r19_112(r19_116)
        end
      end
      if not r19_14["Gate.CustomHeader"] then
        local r19_117 = 0
        for r19_118, r19_119, r19_120 in r19_19(p19_0, "()%$([%a_][%w_]*)%[%$([%a_][%w_]*)%]") do
          r19_117 = r19_117 + 1
          if r19_117 > 60 then
            r19_14["Analysis.Incomplete"] = true
            break
          end
          if r19_62(r19_119, r19_118, 0) then
            local r19_121 = r19_105(r19_120, r19_118)
            local r19_122
            if r19_121 then
              local r19_123 = r19_20
              r19_123 = r19_123(r19_121, "^\001!?([hH][tT][tT][pP]_[%w_]+)\002$")
              r19_122 = r19_123
            else
              r19_122 = r19_121
            end
            if r19_122 then
              local r19_124 = r19_112
              r19_124(r19_122)
            end
          end
        end
      end
    end
    local r19_125, r19_126 = r19_15(p19_0, "function_exists($", 1, true)
    if r19_126 and r19_15(p19_0, "function_exists($", r19_126 + 1, true) then
      r19_14["Indirect.FuncProbe"] = true
    end
    local r19_127, r19_128, r19_129 = false, false, false

    local function r19_130(p59_0, p59_1)
      r19_127 = true
      if not r19_128 and r19_102(p59_0, p59_1) then
        r19_128 = true
      end
      if r19_128 and not r19_129 and r19_102(p59_0, p59_1, true) then
        r19_129 = true
      end
    end

    local function r19_131(p60_0, p60_1)
      r19_127 = true
      local r60_0 = r19_20(p60_0, "^\001[^\002]*\002,\001[^\002]*\002$")
        or r19_20(p60_0, "^\001[^\002]*\002,%s*'[^']*'%s*$")
      if not r60_0 then
        r19_130(p60_0, p60_1)
      end
    end

    local r19_132 = r19_24
    r19_132("eval", 40, r19_130)
    r19_132 = r19_24
    r19_132("create_function", 10, r19_131)
    r19_132 = r19_24
    r19_132("assert", 20,
      function(p61_0, p61_1)
        local r61_0 = r19_20(p61_0, "^%$([%a_][%w_]*)$")
        if r19_66(p61_1) and (r61_0 and r19_101(r61_0, 0) == 2 or r19_15(p61_0, "^%$_%a+%b[]$")) then
          r19_127 = true
          r19_128 = true
          if not r19_129 and r19_102(p61_0, p61_1, true) then
            r19_129 = true
          end
        end
      end)
    local r19_133, r19_134 = false, false

    local function r19_135(p62_0, p62_1)
      r19_133 = true
      if not r19_134 and r19_102(p62_0, p62_1) then
        r19_134 = true
      end
    end

    local r19_136 = {
      "system", "exec", "shell_exec", "passthru", "popen", "proc_open", "pcntl_exec"
    }
    for r19_137 = 1, #r19_136 do
      local r19_138 = r19_24
      r19_138(r19_136[r19_137], 20, r19_135)
    end
    local r19_139 = {}
    local r19_140, r19_141 = false, false

    local function r19_142(p63_0)
      local r63_0 = 0
      for r63_1, r63_2 in r19_19(p19_0, p63_0) do
        r63_0 = r63_0 + 1
        if r63_0 > 30 then
          break
        end
        local r63_3 = not (r63_1 > 1) and "" or r19_16(p19_0, r63_1 - 1, r63_1 - 1)
        if not r19_15(r63_3, "[%w_%$>:\\]") then
          r19_140 = true
          local r63_4, r63_5 = r19_15(p19_0, "^[%a_]+", r63_1)
          local r63_6 = r19_139
          local r63_7 = #r19_139 + 1
          local r63_8 = {}
          local r63_9 = r19_73(r63_5 + 1)
          r63_8.expr = r63_9
          r63_8.pos = r63_1
          r63_9 = r19_59
          r63_9 = r63_9(r63_1)
          r63_8.scope = r63_9
          r63_6[r63_7] = r63_8
          if not r19_141 and r19_66(r63_1) and (r19_23[r63_2] or r19_101(r63_2, 0) == 2) then
            r19_141 = true
          end
        end
      end
    end

    local r19_143 = r19_15
    r19_143 = r19_143(p19_0, "include", 1, true)
    if r19_143 then
      r19_142("()include[_once]*%(?%$([%a_][%w_]*)")
      local r19_144 = r19_142
      r19_144("()include[_once]*%(?\001[^\002]*\002%.%$([%a_][%w_]*)")
    end
    r19_143 = r19_15
    r19_143 = r19_143(p19_0, "require", 1, true)
    if r19_143 then
      r19_142("()require[_once]*%(?%$([%a_][%w_]*)")
      local r19_145 = r19_142
      r19_145("()require[_once]*%(?\001[^\002]*\002%.%$([%a_][%w_]*)")
    end
    local r19_146 = {}
    local r19_147 = false

    local function r19_148(p64_0, p64_1, p64_2)
      local r64_0 = r19_103(p64_0)
      if not (r64_0[1] and r64_0[2]) then
        return
      end
      local r64_1 = r19_102(r64_0[2], p64_1)
      if r64_1 then
        r19_147 = true
      end
      local r64_2 = r19_146
      local r64_3 = #r19_146 + 1
      local r64_4 = {}
      r64_4.expr = r64_0[1]
      r64_4.pos = p64_1
      local r64_5 = r19_59(p64_1)
      r64_4.scope = r64_5
      r64_4.hot = r64_1
      r64_4.handle = p64_2
      r64_5 = not (p64_2 or r64_0[3] and r64_0[3] ~= "0" and r64_0[3] ~= "lock_ex")
      r64_4.replaces = r64_5
      r64_2[r64_3] = r64_4
    end

    local function r19_149(p65_0, p65_1)
      r19_148(p65_0, p65_1, true)
    end

    local function r19_150(p66_0, p66_1)
      r19_148(p66_0, p66_1, false)
    end

    local r19_151 = r19_24
    r19_151("fwrite", 20, r19_149)
    r19_151 = r19_24
    r19_151("fputs", 10, r19_149)
    r19_151 = r19_24
    r19_151("file_put_contents", 20, r19_150)
    local r19_152 = {}

    local function r19_153()
      local r67_0 = 0
      for r67_1, r67_2 in ipairs(r19_146) do
        if r67_2.handle then
          r67_2.key = r19_107(r67_2.expr, r67_2.pos, 0)
        else
          r67_2.key = r19_106(r67_2.expr, r67_2.pos, 0)
        end
      end
      for r67_3, r67_4 in ipairs(r19_139) do
        local r67_5 = r19_106(r67_4.expr, r67_4.pos, 0)
        if r67_5 and r67_4.scope ~= nil then
          for r67_6, r67_7 in ipairs(r19_146) do
            r67_0 = r67_0 + 1
            if r67_0 > 256 then
              r19_14["Analysis.Incomplete"] = true
              return
            end
            if r67_7.hot
              and r67_7.key == r67_5
              and r67_7.scope == r67_4.scope
              and r67_7.pos < r67_4.pos then
              local r67_8 = false
              r19_66(r67_4.pos)
              local r67_9, r67_10, r67_11 = ipairs(r19_146)
              local r67_12 = r67_8
              for r67_13, r67_14 in r67_9, r67_10, r67_11 do
                r67_0 = r67_0 + 1
                if r67_0 > 256 then
                  r19_14["Analysis.Incomplete"] = true
                  return
                end
                if r67_14.replaces
                  and not r67_14.hot
                  and r67_14.key == r67_5
                  and r67_14.scope == r67_4.scope
                  and r67_7.pos < r67_14.pos
                  and r67_14.pos < r67_4.pos
                  and r19_100(r67_14.pos, r67_4.pos, r19_64) then
                  r67_12 = true
                end
              end
              if not r67_12 then
                r19_152[#r19_152 + 1] = { key = r67_5, include = r67_4 }
              end
            end
          end
        end
      end
    end

    if r19_147 and r19_140 then
      local r19_154 = r19_153
      r19_154()
    end
    local r19_155 = false
    if next(r19_152) then
      r19_24("unlink", 20,
        function(p68_0, p68_1)
          local r68_0 = r19_103(p68_0)[1]
          local r68_1 = r68_0 and r19_106(r68_0, p68_1, 0)
          local r68_2 = r19_59(p68_1)
          for r68_3, r68_4 in ipairs(r19_152) do
            if r68_1
              and r68_1 == r68_4.key
              and r68_2 == r68_4.include.scope
              and r68_4.include.pos < p68_1 then
              r19_155 = true
            end
          end
        end)
    end
    local r19_156, r19_157, r19_158 = false, false, false
    r19_10, r19_11, r19_12, r19_13 = false, false, 1, 0
    while r19_13 < 60 do
      r19_13 = r19_13 + 1
      local r19_159, r19_160, r19_161 = r19_15(p19_0, "%$([%a_][%w_]*)%(", r19_12)
      if not r19_159 then
        break
      end
      r19_12 = r19_160 + 1
      local r19_162
      if r19_159 > 2 then
        r19_162 = r19_16(p19_0, r19_159 - 2, r19_159 - 1)
      elseif r19_159 > 1 then
        r19_162 = r19_16(p19_0, r19_159 - 1, r19_159 - 1)
      else
        r19_162 = ""
      end
      local r19_163 = r19_16
      r19_163 = r19_163(r19_162, -1)
      if r19_161 ~= "this"
        and r19_162 ~= "->"
        and r19_162 ~= "::"
        and r19_163 ~= "$"
        and r19_163 ~= "\\" then
        r19_10 = true
        local r19_164, r19_165 = r19_15(p19_0, "^%b()", r19_160)
        local r19_166 = nil
        if r19_164 then
          local r19_167 = r19_16
          r19_167 = r19_167(p19_0, r19_164 + 1, r19_165 - 1)
          r19_166 = r19_167
        else
          local r19_168 = r19_16
          r19_168 = r19_168(p19_0, r19_160 + 1, r19_160 + 240)
          r19_166 = r19_168
        end
        if #r19_166 > 1200 then
          r19_166 = r19_16(r19_166, 1, 1200)
        end
        if #r19_166 > 0 and r19_102(r19_166, r19_159) then
          r19_11 = true
          local r19_169 = r19_71[r19_161]
          if r19_169 then
            r19_156 = true
            if r19_169 == "hidden" then
              r19_157 = true
            end
          end
          local r19_170 = r19_101
          r19_170 = r19_170(r19_161, 0)
          if r19_170 == 2 then
            r19_158 = true
          end
        end
      end
    end
    local r19_171, r19_172 = 1, 0
    while r19_172 < 20 do
      r19_172 = r19_172 + 1
      local r19_173, r19_174 = r19_15(p19_0, "%$_%a+%b[]%(", r19_171)
      if not r19_173 then
        break
      end
      r19_171 = r19_174 + 1
      local r19_175 = r19_20
      r19_175 = r19_175(p19_0, "^%$(_%a+)", r19_173)
      if r19_23[r19_175] then
        r19_158 = true
      end
    end

    local function r19_176(p69_0, p69_1)
      local r69_0, r69_1 = r19_20(p69_0, "^([^,]*),(.*)$")
      if not (r69_0 and r19_102(r69_1, p69_1)) then
        return
      end
      local r69_2, r69_3 = r19_20(r69_0, "^\001(!?)([%w_]+)\002$")
      if r69_3 and r19_21[r19_17(r69_3)] then
        r19_156 = true
        if r69_2 == "!" then
          r19_157 = true
        end
        return
      end
      local r69_4 = r19_20(r69_0, "^%$([%a_][%w_]*)$")
      if r69_4 then
        local r69_5 = r19_71[r69_4]
        if r69_5 then
          r19_156 = true
          if r69_5 == "hidden" then
            r19_157 = true
          end
        end
        if r19_101(r69_4, 0) == 2 then
          r19_158 = true
        end
      elseif r19_30(r69_0) then
        r19_158 = true
      end
    end

    local r19_177 = r19_24
    r19_177("call_user_func", 20, r19_176)
    r19_177 = r19_24
    r19_177("call_user_func_array", 20, r19_176)
    r19_177 = r19_24
    r19_177("array_map", 20, r19_176)
    if r19_82 then
      r19_14["Src.ServerAlias"] = true
    end
    if r19_127 then
      r19_14["Sink.Code"] = true
    end
    if r19_133 then
      r19_14["Sink.Cmd"] = true
    end
    if r19_140 then
      r19_14["Sink.DynInclude"] = true
    end
    if r19_128 then
      r19_14["Flow.SrcToCode"] = true
    end
    if r19_129 then
      r19_14["Flow.HeaderToCode"] = true
    end
    if r19_134 then
      r19_14["Flow.SrcToCmd"] = true
    end
    if r19_141 then
      r19_14["Flow.SrcToInclude"] = true
    end
    if r19_147 then
      r19_14["Flow.SrcToFile"] = true
    end
    if r19_155 then
      r19_14["Flow.StageIncludeUnlink"] = true
      r19_14["Flow.SrcStagedInclude"] = true
    end
    if r19_10 then
      r19_14["Indirect.VarCall"] = true
    end
    if r19_11 then
      r19_14["Flow.SrcToVarCall"] = true
    end
    if r19_156 then
      r19_14["Flow.SrcToVarSink"] = true
    end
    if r19_157 then
      r19_14["Flow.SrcToHiddenSink"] = true
    end
    if r19_158 then
      r19_14["Flow.SrcCallee"] = true
    end
    return r19_14
  end
  return r19_14
end

function WsPhpExtract(p70_0, p70_1)
  if type(p70_0) == "string" then
    local r70_0, r70_1 = nil, nil
    local r70_2, r70_3 = string.gsub(p70_0, "[\"'/#?<]", "")
    if r70_3 <= 400 then
      r70_0, r70_1 = WsPhpSkeleton(p70_0, p70_1), false
    else
      r70_0, r70_1 = WsPhpSkeletonFast(p70_0, p70_1)
    end
    if #r70_0 < 6 then
      return {}
    end
    return WsPhpAnalyze(r70_0, r70_1)
  end
  return {}
end
