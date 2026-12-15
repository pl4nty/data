-- Threat: !InfrastructureShared
-- Name: 3b8b3fb8306dc
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0, r0_1, r0_2, r0_3
local r0_4 = bm.get_current_process_startup_info()
if type(r0_4) == "table"
  and type(r0_4.ppid) == "string"
  and r0_4.ppid ~= ""
  and type(r0_4.command_line) == "string"
  and #r0_4.command_line ~= 0
  and not (#r0_4.command_line > 32768) then
  if IsProcNameInParentProcessTree(r0_4.ppid, "\\w3wp.exe", 3) then
    local r0_5 = mp.GetParentProcInfo(r0_4.ppid)
    if r0_5
      and type(r0_5.image_path) == "string"
      and string.sub(string.lower(r0_5.image_path), -14) == "\\terraform.exe" then
      return mp.CLEAN
    end
    local r0_6 = bm.get_imagepath()
    if type(r0_6) == "string" then
      local r0_7 = string.match(string.lower(r0_6), "([^\\]+)$")
      local r0_8 = string.gsub(r0_4.command_line, "[%^`]", "")
      local r0_9 = string.lower(r0_8)

      local function r0_10(p1_0)
        local r1_0, r1_1, r1_2 = string.find(r0_8, '^%s*"([^"]+)"', p1_0)
        if not r1_1 then
          r1_0, r1_1, r1_2 = string.find(r0_8, "^%s*'([^']+)'", p1_0)
        end
        if not r1_1 then
          local r1_3, r1_4, r1_5 = string.find(r0_8, "^%s*([^%s;&|]+)", p1_0)
          r1_2 = r1_5
          r1_1 = r1_4
        end
        return r1_2, r1_1
      end

      local r0_11 = r0_7 == "powershell.exe"
        or r0_7 == "pwsh.exe"
        or r0_7 == "cmd.exe"
          and contains(r0_9, { "%f[%w_]powershell[%s%.]", "%f[%w_]pwsh[%s%.]" }, false)
      if r0_11 then
        for r0_12, r0_13 in string.gmatch(r0_9, "%s[%-/]([%a]+)%f[%s]()") do
          if r0_12 == "e"
            or r0_12 == "ec"
            or #r0_12 >= 3 and string.sub("encodedcommand", 1, #r0_12) == r0_12 then
            local r0_14 = r0_10(r0_13)
            if r0_14 and string.match(r0_14, "^[%w+/]*=?=?$") and #r0_14 % 4 == 0 then
              local r0_15 = MpCommon.Base64Decode(r0_14)
              if type(r0_15) == "string" and #r0_15 > 0 and #r0_15 % 2 == 0 and #r0_15 <= 32768 then
                r0_8 = string.gsub(string.gsub(r0_15, "%z", ""), "`", "")
                r0_9 = string.lower(r0_8)
              end
            end
            break
          end
        end
      end
      local r0_16 = {
        exe = true, dll = true, cpl = true, bat = true, cmd = true, com = true, ps1 = true,
        js = true, vbs = true, jse = true, vbe = true, wsf = true, hta = true
      }

      local function r0_17(p2_0)
        if type(p2_0) == "string" then
          local r2_0 = string.match(string.lower(p2_0), "%.([%w]+)$")
          return r2_0 ~= nil and r0_16[r2_0] == true
        end
        return false
      end

      local r0_18 = false
      local r0_19, r0_20, r0_21 = string.gmatch(r0_8, "%s(%-%-?[%a%-]+)%f[%s=]()")
      r0_0, r0_1, r0_2 = false, false, false
      for r0_22, r0_23 in r0_19, r0_20, r0_21 do
        local r0_24 = string.lower(r0_22)
        local r0_25 = r0_10
        r0_25 = r0_25(r0_23 + 1)
        if #r0_24 >= 2 and string.sub("-outfile", 1, #r0_24) == r0_24 then
          local r0_26 = type(r0_25)
          r0_0 = r0_26 == "string" and r0_25 ~= ""
          r0_26 = r0_17
          r0_0, r0_18 = r0_0, r0_26(r0_25)
        end
        if (r0_22 == "-o" or r0_24 == "--output") and r0_17(r0_25) then
          r0_1 = true
        end
        if (r0_22 == "-O" or r0_24 == "--output-document") and r0_17(r0_25) then
          r0_2 = true
        end
      end
      r0_19 = contains(r0_9, { "http://", "https://" })
      if r0_11 then
        local r0_27 = contains(r0_9, { "%f[%w_]iex%f[^%w_]", "%f[%w_]invoke%-expression%f[^%w_]" },
          false)
        local r0_28 = contains(r0_9, { "%f[%w_]invoke%-webrequest%f[^%w_]", "%f[%w_]iwr%f[^%w_]" },
          false)
        local r0_29 = contains(r0_9, { "%.downloadfile%s*%(", "%.downloaddata%s*%(" }, false)
        local r0_30 = contains(r0_9, "::load%s*%(%s*%[byte%[%]%]", false)
        r0_30 = r0_30
          or contains(r0_9, "net.sockets.tcpclient") and contains(r0_9, "%.getstream%s*%(", false)
          or contains(r0_9, "io.memorystream")
            and contains(r0_9, { "frombase64string", ".gzipstream", "::decompress" })
        if r0_29
          or r0_30
          or r0_28 and r0_0
          or r0_27 and (r0_28 or contains(r0_9, "%.downloadstring%s*%(", false)) then
          return mp.INFECTED
        end
      end
      local r0_31 = r0_7 == "cmd.exe" or r0_11
      if r0_7 == "certutil.exe" or r0_31 and contains(r0_9, "%f[%w_]certutil[%s%.]", false) then
        if r0_19
          and contains(r0_9, { "[%s%-/]urlcache%s", "[%s%-/]verifyctl%s" }, false)
          and not contains(r0_9, "[%-/]urlcache%s+[\"']?%*", false) then
          return mp.INFECTED
        end
        local r0_32, r0_33 = string.find(r0_9, "[%-/]decode%s+")
        if r0_33 then
          local r0_34, r0_35 = r0_10(r0_33 + 1)
          if r0_35 and r0_17(r0_10(r0_35 + 1)) then
            return mp.INFECTED
          end
        end
      end
      local r0_36 = r0_7 == "curl.exe" or r0_31 and contains(r0_9, "%f[%w_]curl[%s%.]", false)
      local r0_37 = r0_7 == "wget.exe" or r0_31 and contains(r0_9, "%f[%w_]wget[%s%.]", false)
      local r0_38 = contains(r0_9,
        { "[|;&]%s*sh%f[^%w_]", "[|;&]%s*bash%f[^%w_]", "[|;&]%s*chmod%s" }, false)
      if r0_19
        and (r0_36 and r0_1
          or r0_37 and r0_2
          or r0_11 and r0_18 and (r0_36 or r0_37)
          or (r0_36 or r0_37) and r0_38) then
        return mp.INFECTED
      end
      r0_3 = r0_7 == "bitsadmin.exe" or r0_31 and contains(r0_9, "%f[%w_]bitsadmin[%s%.]", false)
      if r0_3 and r0_19 and contains(r0_9, { "/transfer%s", "/addfile%s" }, false) then
        return mp.INFECTED
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
