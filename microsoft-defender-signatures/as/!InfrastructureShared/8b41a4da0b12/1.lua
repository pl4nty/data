-- Threat: !InfrastructureShared
-- Name: 8b41a4da0b12
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0
if this_sigattrlog[3].matched then
  r0_0 = this_sigattrlog[3].utf8p1
end
if r0_0 == nil then
  return mp.CLEAN
end
local r0_1 = nri.GetURI()
if r0_1 ~= nil and r0_1 ~= "" then
  if nri.IsResponse() then
    return mp.CLEAN
  end
  local r0_2 = nri.GetRawRequestBlob()

  local function r0_3(p1_0, p1_1)
    local r1_0 = string.find(p1_0, p1_1, 1, true)
    return r1_0 ~= nil
  end

  local r0_4
  if r0_1 == nil then
    r0_4 = false
  else
    local r0_5 = r0_3
    r0_5 = r0_5(string.lower(r0_1), "nemesiis")
    r0_4 = r0_5
  end
  local r0_6
  if r0_2 == nil then
    r0_6 = false
  else
    local r0_7 = r0_3
    r0_7 = r0_7(string.lower(r0_2), "nemesiis")
    r0_6 = r0_7
  end
  if not r0_4 and not r0_6 then
    return mp.CLEAN
  end
  local r0_8 = {
    ["201c"] = '"', ["201d"] = '"', ff02 = '"', ["2028"] = "\n", ["2029"] = "\n", ["0085"] = "\n",
    ["00a0"] = " ", ["3000"] = " ", ff0e = ".", ff0f = "/", ff3c = "/"
  }
  local r0_9 = {
    [string.char(226, 128, 156)] = '"', [string.char(226, 128, 157)] = '"',
    [string.char(239, 188, 130)] = '"', [string.char(226, 128, 168)] = "\n",
    [string.char(226, 128, 169)] = "\n", [string.char(194, 133)] = "\n",
    [string.char(194, 160)] = " ", [string.char(227, 128, 128)] = " ",
    [string.char(239, 188, 142)] = ".", [string.char(239, 188, 143)] = "/",
    [string.char(239, 188, 188)] = "/"
  }

  local function r0_10(p2_0)
    return string.char(tonumber(p2_0, 16))
  end

  local function r0_11(p3_0)
    p3_0 = string.lower(p3_0)
    local r3_0 = tonumber(p3_0, 16)
    if r3_0 < 128 then
      return string.char(r3_0)
    end
    return r0_8[p3_0] or "%u" .. p3_0
  end

  local function r0_12(p4_0)
    local r4_0 = string.lower(p4_0)
    for r4_1 = 1, 2 do
      r4_0 = string.gsub(r4_0, "%%(%x%x)", r0_10)
      r4_0 = string.lower(r4_0)
      r4_0 = string.gsub(r4_0, "%%u(%x%x%x%x)", r0_11)
    end
    for r4_2, r4_3 in pairs(r0_9) do
      r4_0 = string.gsub(r4_0, r4_2, r4_3)
    end
    return (string.gsub(r4_0, "\\", "/"))
  end

  local function r0_13(p5_0, p5_1)
    local r5_0 = string.gsub(p5_0, "%s+", "")
    local r5_1 = r0_3(p5_0, '"')
    local r5_2 = r0_3(p5_0, "\n") or r0_3(p5_0, "\r")
    local r5_3 = string.find
    r5_3 = r5_3(p5_0, '"%s*,', 1) ~= nil
    local r5_4 = r0_3(r5_0, "sharedsubnew") and r0_3(r5_0, "endsub")
    local r5_5 = r0_3(r5_0, "#if") and r0_3(r5_0, "#const") and r0_3(r5_0, "#endif")
    local r5_6 = r0_3(r5_0, "response")
      and (r0_3(r5_0, ".headers")
        or r0_3(r5_0, ".appendheader")
        or r0_3(r5_0, ".addheader")
        or r0_3(r5_0, ".write")
        or r0_3(r5_0, ".end"))
    local r5_7 = r0_3(r5_0, "diagnostics.process.start")
      or r0_3(r5_0, "wscript.shell")
      or r0_3(r5_0, "webclient") and r0_3(r5_0, "downloadstring")
    local r5_8 = r5_6 or r5_7
    if r5_4 and r5_8 and r5_1 and r5_2 then
      return "ConstructorInjection", 3
    end
    if r5_4 and r5_8 and r5_5 then
      return "ConstructorMutation", 3
    end
    if r5_3 and r5_2 and r5_8 then
      return "InlineInjection", 3
    end
    if p5_1 then
      if r5_8 and (r5_3 or r0_3(r5_0, ".aspx") and r0_3(r5_0, "/..")) then
        return "CodeArtifactReview", 2
      end
      if r0_3(p5_0, "/nemesiis-waf-probe/") then
        return "NamedProbe", 1
      end
      if r0_3(p5_0, "/winsxs/") and r0_3(p5_0, "aspnet_webadmin") and r0_3(p5_0, "default.aspx") then
        return "CarrierProbe", 1
      end
      if r5_3 and (r5_2 or r0_3(r5_0, ".aspx")) then
        return "SyntaxProbe", 1
      end
      return nil, 0
    end
    return nil, 0
  end

  local function r0_14(p6_0)
    local r6_0 = string.match(p6_0, "^[^?#]*")
    local r6_1 = r6_0
    local r6_2 = "RelativeOrIncompleteURI"
    local r6_3 = string.find(r6_0, "://", 1, true)
    if r6_3 then
      local r6_4 = string.find(r6_0, "/", r6_3 + 3, true)
      r6_1, r6_2 = r6_4 and string.sub(r6_0, r6_4) or "", "URIPath"
    end
    local r6_5, r6_6 = r0_13(r0_12(r6_1), true)
    local r6_7 = string.match(p6_0, "%?([^#]*)")
    if r6_7 then
      r6_7 = "&" .. string.lower(r6_7)
      for r6_8 in string.gmatch(r6_7, "&returnurl=([^&]*)") do
        r6_8 = string.gsub(r6_8, "%+", " ")
        local r6_9, r6_10 = r0_13(r0_12(r6_8), false)
        if r6_6 < r6_10 then
          r6_5 = r6_9
          r6_6 = r6_10
          r6_2 = "ReturnUrlEmbedded"
        end
      end
    end
    return r6_5, r6_2, r6_6
  end

  local r0_15, r0_16 = nil, nil
  local r0_17 = 0
  if r0_4 then
    r0_15, r0_16, r0_17 = r0_14(r0_1)
  end
  if r0_6 then
    local r0_18, r0_19 = r0_13(r0_12(r0_2), false)
    if r0_17 < r0_19 then
      r0_15 = r0_18
      r0_16 = "RequestBlob"
      r0_17 = r0_19
    end
  end
  if r0_15 == nil then
    return mp.CLEAN
  end
  nri.AddTelemetry(nri.Telemetry_HOSTNAME,
    { MatchedFamily = r0_15, MatchedSurface = r0_16, Assessment = "AttemptArtifactsOnly" })
  return mp.INFECTED
end
return mp.CLEAN
