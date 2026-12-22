-- Threat: !InfrastructureShared
-- Name: 84b3cf2581f3
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_current_process_startup_info()
if type(r0_0) == "table" and type(r0_0.command_line) == "string" then
  local r0_1 = r0_0.command_line
  if not (#r0_1 < 20) and not (#r0_1 > 2048) then
    local r0_2 = string.lower(r0_1)
    if not string.find(r0_2, "ftp://", 1, true) and not string.find(r0_2, "http://", 1, true) then
      return mp.CLEAN
    end
    local r0_3 = string.find(r0_2, "\\users\\public\\", 1, true)
      or string.find(r0_2, "%public%\\", 1, true)
      or string.find(r0_2, "\\music\\", 1, true)
    if r0_3 then
      local r0_4, r0_5 = pcall(MpCommon.CommandLineToArgv, r0_1)
      if r0_4 and type(r0_5) == "table" and not (#r0_5 < 3) and not (#r0_5 > 128) then
        local r0_6 = string.lower(bm.get_imagepath() or "")
        local r0_7 = string.match
        r0_7 = r0_7(r0_6, "\\curl%.exe$") ~= nil
        local r0_8, r0_9 = nil, nil
        local r0_10, r0_11, r0_12 = 0, false, false
        if r0_7 then
          local r0_13 = {
            ["--url"] = "url", ["--output"] = "output", ["-o"] = "output", ["--proxy"] = "value",
            ["-x"] = "value", ["--proxy-user"] = "value", ["-U"] = "value", ["--preproxy"] = "value",
            ["--proxy1.0"] = "value", ["--noproxy"] = "value", ["--socks4"] = "value",
            ["--socks4a"] = "value", ["--socks5"] = "value", ["--socks5-hostname"] = "value",
            ["--user"] = "value", ["-u"] = "value", ["--referer"] = "value", ["-e"] = "value",
            ["--header"] = "value", ["-H"] = "value", ["--proxy-header"] = "value",
            ["--user-agent"] = "value", ["-A"] = "value", ["--request"] = "value", ["-X"] = "value",
            ["--cookie"] = "value", ["-b"] = "value", ["--cookie-jar"] = "value", ["-c"] = "value",
            ["--data"] = "value", ["-d"] = "value", ["--data-ascii"] = "value",
            ["--data-raw"] = "value", ["--data-binary"] = "value", ["--data-urlencode"] = "value",
            ["--url-query"] = "value", ["--write-out"] = "value", ["-w"] = "value",
            ["--range"] = "value", ["-r"] = "value", ["--max-time"] = "value", ["-m"] = "value",
            ["--connect-timeout"] = "value", ["--retry"] = "value", ["--retry-delay"] = "value",
            ["--retry-max-time"] = "value", ["--limit-rate"] = "value", ["--speed-time"] = "value",
            ["-y"] = "value", ["--speed-limit"] = "value", ["-Y"] = "value", ["--cacert"] = "value",
            ["--capath"] = "value", ["--cert"] = "value", ["-E"] = "value", ["--key"] = "value",
            ["--interface"] = "value", ["--ftp-port"] = "value", ["-P"] = "value",
            ["--resolve"] = "routing", ["--connect-to"] = "routing", ["--silent"] = "flag",
            ["-s"] = "flag", ["--show-error"] = "flag", ["-S"] = "flag", ["--verbose"] = "flag",
            ["-v"] = "flag", ["--fail"] = "flag", ["-f"] = "flag", ["--fail-with-body"] = "flag",
            ["--location"] = "flag", ["-L"] = "flag", ["--insecure"] = "flag", ["-k"] = "flag",
            ["--globoff"] = "flag", ["-g"] = "flag", ["--disable"] = "flag", ["-q"] = "flag",
            ["--no-buffer"] = "flag", ["-N"] = "flag", ["--get"] = "flag", ["-G"] = "flag",
            ["--ipv4"] = "flag", ["-4"] = "flag", ["--ipv6"] = "flag", ["-6"] = "flag",
            ["--progress-bar"] = "flag", ["-#"] = "flag", ["--create-dirs"] = "flag",
            ["--compressed"] = "flag", ["--ftp-pasv"] = "flag", ["--remote-time"] = "flag",
            ["-R"] = "flag", ["--path-as-is"] = "flag", ["--retry-connrefused"] = "flag",
            ["--retry-all-errors"] = "flag", ["--ssl-no-revoke"] = "flag",
            ["--ssl-revoke-best-effort"] = "flag", ["--http1.0"] = "flag", ["-0"] = "flag",
            ["--http1.1"] = "flag", ["--http2"] = "flag", ["--tlsv1"] = "flag", ["-1"] = "flag",
            ["--tlsv1.0"] = "flag", ["--tlsv1.1"] = "flag", ["--tlsv1.2"] = "flag",
            ["--tlsv1.3"] = "flag", ["--no-progress-meter"] = "flag", ["--ssl"] = "flag",
            ["--ftp-ssl"] = "flag", ["--ssl-reqd"] = "flag", ["--no-ssl-reqd"] = "flag",
            ["--ftp-create-dirs"] = "flag", ["--ftp-skip-pasv-ip"] = "flag",
            ["--disable-epsv"] = "flag", ["--disable-eprt"] = "flag", ["--ntlm"] = "flag",
            ["--negotiate"] = "flag", ["--anyauth"] = "flag", ["--basic"] = "flag",
            ["--digest"] = "flag", ["--proxy-ntlm"] = "flag", ["--proxy-negotiate"] = "flag",
            ["--proxy-anyauth"] = "flag", ["--proxy-basic"] = "flag", ["--proxy-digest"] = "flag",
            ["--proxy-insecure"] = "flag", ["--tcp-nodelay"] = "flag", ["--no-keepalive"] = "flag",
            ["--no-sessionid"] = "flag", ["--parallel"] = "flag", ["-Z"] = "flag",
            ["--remote-header-name"] = "flag", ["-J"] = "flag", ["--include"] = "flag",
            ["-i"] = "flag", ["--junk-session-cookies"] = "flag", ["-j"] = "flag",
            ["--use-ascii"] = "flag", ["-B"] = "flag", ["--netrc"] = "flag", ["-n"] = "flag",
            ["--continue-at"] = "value", ["-C"] = "value", ["--max-filesize"] = "value",
            ["--keepalive-time"] = "value", ["--dns-servers"] = "value", ["--tls-max"] = "value",
            ["--ciphers"] = "value", ["--max-redirs"] = "value", ["--ftp-method"] = "value",
            ["--local-port"] = "value", ["--doh-url"] = "value", ["--parallel-max"] = "value"
          }
          local r0_14, r0_15 = 2, false
          while #r0_5 >= r0_14 do
            local r0_16 = r0_5[r0_14]
            if type(r0_16) ~= "string" then
              return mp.CLEAN
            end
            local r0_17, r0_18 = nil, nil
            if r0_15 or string.sub(r0_16, 1, 1) ~= "-" then
              r0_17, r0_18 = "url", r0_16
            elseif r0_16 == "--" then
              r0_15 = true
            elseif string.sub(r0_16, 1, 2) == "--" then
              local r0_19 = string.find(r0_16, "=", 1, true)
              local r0_20 = r0_19 and string.sub(r0_16, 1, r0_19 - 1) or r0_16
              r0_17 = r0_13[r0_20]
              if not r0_17 or r0_17 == "flag" and r0_19 then
                return mp.CLEAN
              end
              if r0_19 then
                r0_12, r0_15, r0_17, r0_18 = r0_12, r0_15, r0_17, string.sub(r0_16, r0_19 + 1)
              elseif r0_20 == "--ssl-reqd" or r0_20 == "--no-ssl-reqd" then
                r0_12 = r0_20 == "--ssl-reqd"
              end
            else
              if #r0_16 == 1 then
                return mp.CLEAN
              end
              for r0_21 = 2, #r0_16 do
                r0_17 = r0_13["-" .. string.sub(r0_16, r0_21, r0_21)]
                if not r0_17 then
                  return mp.CLEAN
                end
                if r0_17 ~= "flag" then
                  if #r0_16 > r0_21 then
                    r0_12, r0_15, r0_17, r0_18 = r0_12, r0_15, r0_17, string.sub(r0_16, r0_21 + 1)
                  end
                  break
                end
              end
            end
            if r0_17 and r0_17 ~= "flag" then
              if r0_18 == nil then
                r0_14 = r0_14 + 1
                r0_14, r0_18 = r0_14, r0_5[r0_14]
              end
              if type(r0_18) ~= "string" then
                return mp.CLEAN
              end
              if r0_17 == "url" then
                if not string.match(r0_18, "^%a[%w%+%.%-]*://") then
                  return mp.CLEAN
                end
                r0_10 = r0_10 + 1
                if not r0_8 then
                  r0_8 = r0_18
                end
              elseif r0_17 == "output" then
                if r0_9 ~= nil then
                  return mp.CLEAN
                end
                r0_9 = r0_18
              elseif r0_17 == "routing" then
                r0_11 = true
              end
            end
            r0_14 = r0_14 + 1
          end
        elseif string.match(r0_6, "\\certutil%.exe$") or string.match(r0_6, "\\bitsadmin%.exe$") then
          r0_8, r0_9, r0_10, r0_11, r0_12 = r0_5[#r0_5 - 1], r0_5[#r0_5], r0_10, r0_11, r0_12
        end
        if type(r0_8) == "string" and type(r0_9) == "string" then
          local r0_22, r0_23 = string.match(string.lower(r0_8), "^(%a+)://([^/%s\"'?#]+)")
          if r0_22 ~= "ftp" and r0_22 ~= "http" then
            return mp.CLEAN
          end
          if r0_22 == "ftp" and r0_12 then
            return mp.CLEAN
          end
          r0_9 = string.lower(r0_9)
          if string.match(r0_9, "%.exe$") then
            if not string.match(r0_9, "^%a:\\users\\public\\")
              and not string.match(r0_9, "^%%public%%\\")
              and not string.find(r0_9, "\\music\\", 1, true) then
              return mp.CLEAN
            end
            local r0_24 = string.match(r0_9, "([^\\/]+)$") or r0_9
            if r0_7
              and r0_10 == 1
              and r0_22 == "http"
              and not r0_11
              and (string.match(r0_24, "^mpam%-[%w%-]+%.exe$")
                or string.match(r0_24, "^mpas%-[%w%-]+%.exe$"))
              and (r0_23 == "go.microsoft.com"
                or r0_23 == "definitionupdates.microsoft.com"
                or r0_23 == "download.microsoft.com") then
              return mp.CLEAN
            end
            local r0_25, r0_26, r0_27 = r0_0.ppid, nil, 1
            while r0_27 <= 4 and r0_25 ~= nil and r0_26 == nil do
              local r0_28, r0_29 = pcall(mp.GetParentProcInfo, r0_25)
              if r0_28 and type(r0_29) == "table" and type(r0_29.image_path) == "string" then
                local r0_30 = string.lower(r0_29.image_path)
                if string.sub(r0_30, -17) == "\\inetsrv\\w3wp.exe" then
                  r0_26 = "iis"
                elseif string.sub(r0_30, -21) == "\\system32\\svchost.exe" then
                  local r0_31, r0_32 = pcall(mp.GetProcessCommandLine, r0_29.ppid)
                  if r0_31 and type(r0_32) == "string" and #r0_32 <= 2048 then
                    local r0_33, r0_34 = pcall(MpCommon.CommandLineToArgv, r0_32)
                    if r0_33 and type(r0_34) == "table" and #r0_34 <= 128 then
                      for r0_35 = 2, #r0_34 - 1 do
                        if type(r0_34[r0_35]) == "string"
                          and string.lower(r0_34[r0_35]) == "-s"
                          and type(r0_34[r0_35 + 1]) == "string"
                          and string.lower(r0_34[r0_35 + 1]) == "schedule" then
                          r0_26 = "task"
                        end
                      end
                    end
                  end
                  r0_25 = nil
                else
                  r0_25 = r0_29.ppid
                end
              else
                r0_25 = nil
              end
              r0_27 = r0_27 + 1
            end
            if r0_26 == nil then
              return mp.CLEAN
            end
            local r0_36 = r0_23 and string.match(r0_23, "([^@]+)$") or nil
            local r0_37 = r0_36 and string.match(r0_36, "^([%w%.%-]+):?%d*$") or nil
            local r0_38 = r0_37 and string.match(r0_37, "^(%d+%.%d+%.%d+%.%d+)$") or nil
            bm.add_related_string("IISNemesStagerLineage", r0_26, bm.RelatedStringBMReport)
            bm.add_related_string("IISNemesStagerScheme", r0_22, bm.RelatedStringBMReport)
            if r0_37 ~= nil then
              bm.add_related_string("IISNemesStagerHost", r0_37, bm.RelatedStringBMReport)
            end
            if r0_38 ~= nil then
              bm.add_related_string("IISNemesStagerIp", r0_38, bm.RelatedStringBMReport)
            end
            TrackPidAndTechniqueBM("BM", "T1105", "IISNemesFtpStager")
            return mp.INFECTED
          end
          return mp.CLEAN
        end
        return mp.CLEAN
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
