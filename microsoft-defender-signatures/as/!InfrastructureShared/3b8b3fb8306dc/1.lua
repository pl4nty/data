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
  local r0_5, r0_6 = IsProcNameInParentProcessTree(r0_4.ppid, "\\w3wp.exe", 3)
  if r0_5 then
    local r0_7 = mp.GetParentProcInfo(r0_4.ppid)
    if r0_7
      and type(r0_7.image_path) == "string"
      and string.sub(string.lower(r0_7.image_path), -14) == "\\terraform.exe" then
      return mp.CLEAN
    end
    local r0_8 = bm.get_imagepath()
    if type(r0_8) == "string" then
      local r0_9 = string.match(string.lower(r0_8), "([^\\]+)$")
      local r0_10 = string.gsub(r0_4.command_line, "[%^`]", "")
      local r0_11 = string.lower(r0_10)

      local function r0_12(p1_0)
        local r1_0, r1_1, r1_2 = string.find(r0_10, '^%s*"([^"]+)"', p1_0)
        if not r1_1 then
          r1_0, r1_1, r1_2 = string.find(r0_10, "^%s*'([^']+)'", p1_0)
        end
        if not r1_1 then
          local r1_3, r1_4, r1_5 = string.find(r0_10, "^%s*([^%s;&|]+)", p1_0)
          r1_2 = r1_5
          r1_1 = r1_4
        end
        return r1_2, r1_1
      end

      local r0_13 = r0_9 == "powershell.exe"
        or r0_9 == "pwsh.exe"
        or r0_9 == "cmd.exe"
          and contains(r0_11, { "%f[%w_]powershell[%s%.]", "%f[%w_]pwsh[%s%.]" }, false)
      if r0_13 then
        for r0_14, r0_15 in string.gmatch(r0_11, "%s[%-/]([%a]+)%f[%s]()") do
          if r0_14 == "e"
            or r0_14 == "ec"
            or #r0_14 >= 3 and string.sub("encodedcommand", 1, #r0_14) == r0_14 then
            local r0_16 = r0_12(r0_15)
            if r0_16 and string.match(r0_16, "^[%w+/]*=?=?$") and #r0_16 % 4 == 0 then
              local r0_17 = MpCommon.Base64Decode(r0_16)
              if type(r0_17) == "string" and #r0_17 > 0 and #r0_17 % 2 == 0 and #r0_17 <= 32768 then
                r0_10 = string.gsub(string.gsub(r0_17, "%z", ""), "`", "")
                r0_11 = string.lower(r0_10)
              end
            end
            break
          end
        end
      end
      local r0_18 = {
        exe = true, dll = true, cpl = true, bat = true, cmd = true, com = true, ps1 = true,
        js = true, vbs = true, jse = true, vbe = true, wsf = true, hta = true
      }

      local function r0_19(p2_0)
        if type(p2_0) == "string" then
          local r2_0 = string.match(string.lower(p2_0), "%.([%w]+)$")
          return r2_0 ~= nil and r0_18[r2_0] == true
        end
        return false
      end

      local r0_20 = false
      local r0_21, r0_22, r0_23 = string.gmatch(r0_10, "%s(%-%-?[%a%-]+)%f[%s=]()")
      r0_0, r0_1, r0_2 = false, false, false
      for r0_24, r0_25 in r0_21, r0_22, r0_23 do
        local r0_26 = string.lower(r0_24)
        local r0_27 = r0_12
        r0_27 = r0_27(r0_25 + 1)
        if #r0_26 >= 2 and string.sub("-outfile", 1, #r0_26) == r0_26 then
          local r0_28 = type(r0_27)
          r0_0 = r0_28 == "string" and r0_27 ~= ""
          r0_28 = r0_19
          r0_0, r0_20 = r0_0, r0_28(r0_27)
        end
        if (r0_24 == "-o" or r0_26 == "--output") and r0_19(r0_27) then
          r0_1 = true
        end
        if (r0_24 == "-O" or r0_26 == "--output-document") and r0_19(r0_27) then
          r0_2 = true
        end
      end
      r0_21 = contains(r0_11, { "http://", "https://" })
      if r0_13 then
        local r0_29 = contains(r0_11, { "%f[%w_]iex%f[^%w_]", "%f[%w_]invoke%-expression%f[^%w_]" },
          false)
        local r0_30 = contains(r0_11, { "%f[%w_]invoke%-webrequest%f[^%w_]", "%f[%w_]iwr%f[^%w_]" },
          false)
        local r0_31 = contains(r0_11, { "%.downloadfile%s*%(", "%.downloaddata%s*%(" }, false)
        local r0_32 = contains(r0_11, "::load%s*%(%s*%[byte%[%]%]", false)
        r0_32 = r0_32
          or contains(r0_11, "net.sockets.tcpclient") and contains(r0_11, "%.getstream%s*%(", false)
          or contains(r0_11, "io.memorystream")
            and contains(r0_11, { "frombase64string", ".gzipstream", "::decompress" })
        local r0_33 = false
        if r0_30
          and r0_0
          and not r0_20
          and type(r0_6) == "string"
          and contains(r0_11, "runintegritypowershellcodeonazurevm.ps1")
          and contains(r0_11, "start-integrityscheduledtaskrunner")
          and contains(r0_11,
            {
              "%-timeoutminutes%s+%d+'\"%s*$",
              "%-timeoutminutes%s+%d+'\"%s*>%s*c:\\temp\\integritytestrunstarter%.txt%s+2>&1%s*$"
            },
            false) then
          local r0_34 = mp.GetProcessCommandLine(r0_6)
          if type(r0_34) == "string"
            and contains(string.lower(r0_34), '%-ap%s+"integritytestrunstarterapppool"', false) then
            local r0_35, r0_36 = string.gsub(r0_11, "%f[%w_]invoke%-webrequest%f[^%w_]", "")
            local r0_37 = {
              "^regression%-vm/[%w_/%-]+/regression%-vm%.zip$",
              "^regression%-vm%-third%-party%-.+%.zip$",
              "^regressionvmbinaries%.%d+%.%d+%.%d+%.zip$"
            }
            local r0_38 = {}
            for r0_39 in string.gmatch(r0_11, "invoke%-webrequest%s+'([^']+)'") do
              local r0_40 = string.match(r0_39,
                "^https://twilightsparklestd%.blob%.core%.windows%.net/artifacts/tools/([^?]+)%?[^#]*$")
              if r0_40 then
                for r0_41, r0_42 in ipairs(r0_37) do
                  if contains(r0_40, r0_42, false) then
                    r0_38[r0_41] = true
                  end
                end
              end
            end
            if r0_36 == 3 then
              local r0_43 = r0_38[1]
              if r0_43 then
                local r0_44 = r0_38[2]
                if r0_44 then
                  local r0_45 = r0_38[3]
                  if r0_45 then
                    local r0_46 = not contains(r0_11, "%f[%w_]iwr%f[^%w_]", false)
                    r0_33 = r0_46
                  else
                    r0_33 = r0_45
                  end
                else
                  r0_33 = r0_44
                end
              else
                r0_33 = r0_43
              end
            else
              r0_33 = false
            end
          end
        end
        if r0_31
          or r0_32
          or r0_30 and r0_0 and not r0_33
          or r0_29 and (r0_30 or contains(r0_11, "%.downloadstring%s*%(", false)) then
          return mp.INFECTED
        end
      end
      local r0_47
      if r0_9 == "cmd.exe" then
        r0_47 = true
      else
        r0_47 = r0_13
      end
      if r0_9 == "certutil.exe" or r0_47 and contains(r0_11, "%f[%w_]certutil[%s%.]", false) then
        if r0_21
          and contains(r0_11, { "[%s%-/]urlcache%s", "[%s%-/]verifyctl%s" }, false)
          and not contains(r0_11, "[%-/]urlcache%s+[\"']?%*", false) then
          return mp.INFECTED
        end
        local r0_48, r0_49 = string.find(r0_11, "[%-/]decode%s+")
        if r0_49 then
          local r0_50, r0_51 = r0_12(r0_49 + 1)
          if r0_51 and r0_19(r0_12(r0_51 + 1)) then
            return mp.INFECTED
          end
        end
      end
      local r0_52 = r0_9 == "curl.exe" or r0_47 and contains(r0_11, "%f[%w_]curl[%s%.]", false)
      local r0_53 = r0_9 == "wget.exe" or r0_47 and contains(r0_11, "%f[%w_]wget[%s%.]", false)
      local r0_54 = contains(r0_11,
        { "[|;&]%s*sh%f[^%w_]", "[|;&]%s*bash%f[^%w_]", "[|;&]%s*chmod%s" }, false)
      if r0_21
        and (r0_52 and r0_1
          or r0_53 and r0_2
          or r0_13 and r0_20 and (r0_52 or r0_53)
          or (r0_52 or r0_53) and r0_54) then
        return mp.INFECTED
      end
      r0_3 = r0_9 == "bitsadmin.exe" or r0_47 and contains(r0_11, "%f[%w_]bitsadmin[%s%.]", false)
      if r0_3 and r0_21 and contains(r0_11, { "/transfer%s", "/addfile%s" }, false) then
        return mp.INFECTED
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
