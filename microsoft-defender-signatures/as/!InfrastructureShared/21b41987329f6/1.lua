-- Threat: !InfrastructureShared
-- Name: 21b41987329f6
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = nri.GetURI()
if r0_0 ~= nil and r0_0 ~= "" then
  if nri.IsResponse() then
    return mp.CLEAN
  end
  local r0_1 = {
    ["201c"] = '"', ["201d"] = '"', ff02 = '"', ["2028"] = "\n", ["2029"] = "\n", ["0085"] = "\n",
    ["00a0"] = " ", ["3000"] = " ", ff0e = ".", ff0f = "/", ff3c = "/"
  }
  local r0_2 = {
    [string.char(226, 128, 156)] = '"', [string.char(226, 128, 157)] = '"',
    [string.char(239, 188, 130)] = '"', [string.char(226, 128, 168)] = "\n",
    [string.char(226, 128, 169)] = "\n", [string.char(194, 133)] = "\n",
    [string.char(194, 160)] = " ", [string.char(227, 128, 128)] = " ",
    [string.char(239, 188, 142)] = ".", [string.char(239, 188, 143)] = "/",
    [string.char(239, 188, 188)] = "/"
  }

  local function r0_3(p1_0)
    return string.char(tonumber(p1_0, 16))
  end

  local function r0_4(p2_0)
    p2_0 = string.lower(p2_0)
    local r2_0 = tonumber(p2_0, 16)
    if r2_0 < 128 then
      return string.char(r2_0)
    end
    return r0_1[p2_0] or "%u" .. p2_0
  end

  local function r0_5(p3_0)
    local r3_0 = string.lower(p3_0)
    for r3_1 = 1, 2 do
      r3_0 = string.gsub(r3_0, "%%(%x%x)", r0_3)
      r3_0 = string.lower(r3_0)
      r3_0 = string.gsub(r3_0, "%%u(%x%x%x%x)", r0_4)
    end
    for r3_2, r3_3 in pairs(r0_2) do
      r3_0 = string.gsub(r3_0, r3_2, r3_3)
    end
    return (string.gsub(r3_0, "\\", "/"))
  end

  local function r0_6(p4_0, p4_1)
    local r4_0 = string.find(p4_0, p4_1, 1, true)
    return r4_0 ~= nil
  end

  local function r0_7(p5_0, p5_1)
    local r5_0 = string.gsub(p5_0, "%s+", "")
    local r5_1 = r0_6(p5_0, '"')
    local r5_2 = r0_6(p5_0, "\n") or r0_6(p5_0, "\r")
    local r5_3 = string.find
    r5_3 = r5_3(p5_0, '"%s*,', 1) ~= nil
    local r5_4 = r0_6(r5_0, "sharedsubnew") and r0_6(r5_0, "endsub")
    local r5_5 = r0_6(r5_0, "#if") and r0_6(r5_0, "#const") and r0_6(r5_0, "#endif")
    local r5_6 = r0_6(r5_0, "response")
      and (r0_6(r5_0, ".headers") or r0_6(r5_0, ".write") or r0_6(r5_0, ".end"))
    local r5_7 = r0_6(r5_0, "diagnostics.process.start")
      or r0_6(r5_0, "wscript.shell")
      or r0_6(r5_0, "webclient") and r0_6(r5_0, "downloadstring")
    local r5_8 = r5_6 or r5_7
    local r5_9 = string.find
    r5_9 = r5_9(p5_0, "/%.%.+[%. ;]*/", 1) ~= nil or r0_6(p5_0, "/..?/")
    local r5_10 = r0_6(r5_0, ".aspx") or r0_6(r5_0, "/(x(")
    if r5_4 and r5_8 and r5_1 and r5_2 then
      return "ConstructorInjection"
    end
    if r5_4 and r5_8 and r5_5 then
      return "ConstructorMutation"
    end
    if r5_3 and r5_2 and r5_8 and r5_9 and r5_10 then
      return "InlineInjection"
    end
    if p5_1 then
      if r0_6(p5_0, "/winsxs/") and r0_6(p5_0, "aspnet_webadmin") and r0_6(p5_0, "default.aspx") then
        return "CarrierProbe"
      end
      if r0_6(p5_0, "/nemesiis-waf-probe/") and (r5_3 or r5_2 or r0_6(r5_0, ",1)")) then
        return "NamedWafProbe"
      end
      if r5_3 and (r5_2 or r5_10) then
        return "PartialSyntaxProbe"
      end
      return nil
    end
    return nil
  end

  local r0_8 = #r0_0
  local r0_9 = string.find(r0_0, "?", 1, true)
  local r0_10 = string.find(r0_0, "#", 1, true)
  if r0_9 then
    r0_8 = r0_9 - 1
  end
  if r0_10 and r0_10 - 1 < r0_8 then
    r0_8 = r0_10 - 1
  end
  local r0_11 = string.sub(r0_0, 1, r0_8)
  local r0_12 = r0_11
  local r0_13 = "RelativeOrIncompleteURI"
  local r0_14 = string.find(r0_11, "://", 1, true)
  if r0_14 then
    local r0_15 = string.find(r0_11, "/", r0_14 + 3, true)
    r0_12, r0_13 = r0_15 and string.sub(r0_11, r0_15) or "", "URIPath"
  end
  local r0_16 = r0_7(r0_5(r0_12), true)
  if r0_16 == nil then
    local r0_17 = string.match(string.lower(r0_0), "[%?&]returnurl=([^&#]*)")
    if r0_17 then
      r0_17 = string.gsub(r0_17, "%+", " ")
      local r0_18 = r0_7
      local r0_19 = r0_5
      r0_19 = r0_19(r0_17)
      r0_18 = r0_18(r0_19, false)
      r0_13, r0_16 = "ReturnUrlEmbedded", r0_18
    end
  end
  if r0_16 == nil then
    return mp.CLEAN
  end
  nri.AddTelemetry(nri.Telemetry_HOSTNAME,
    { MatchedFamily = r0_16, MatchedSurface = r0_13, Assessment = "UriArtifactsOnly" })
  return mp.INFECTED
end
return mp.CLEAN
