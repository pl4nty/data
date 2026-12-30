-- Threat: !InfrastructureShared
-- Name: 4fb3c3de9890
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0
if this_sigattrlog[1] ~= nil and this_sigattrlog[1].matched then
  r0_0 = this_sigattrlog[1].utf8p1
elseif this_sigattrlog[2] ~= nil and this_sigattrlog[2].matched then
  r0_0 = this_sigattrlog[2].utf8p1
end
if type(r0_0) == "string" then
  local r0_1 = string.lower(r0_0)
  local r0_2, r0_3 = string.match(r0_1, "^(.*)\\([^\\]+)$")
  if r0_2 ~= nil and r0_3 ~= nil then
    local r0_4 = {
      ["reg.exe"] = true, ["cmd.exe"] = true, ["powershell.exe"] = true, ["pwsh.exe"] = true,
      ["certutil.exe"] = true
    }
    local r0_5 = bm.get_imagepath()
    if type(r0_5) == "string" then
      local r0_6 = string.match(string.lower(r0_5), "([^\\]+)$")
      if r0_6 ~= nil and r0_4[r0_6] then
        local r0_7 = string.find(r0_1, "\\rapid7\\insight agent\\", 1, true)
        if r0_7 then
          return mp.CLEAN
        end
        local r0_8 = string.gsub(r0_3, "%.gz$", "")
        if not string.match(r0_8, "%.hiv$") and not string.match(r0_8, "%.save$") then
          return mp.CLEAN
        end
        local r0_9 = string.match(r0_8, "(sam)%.%a+$")
        r0_9 = r0_9
          or string.match(r0_8, "(system)%.%a+$")
          or string.match(r0_8, "(security)%.%a+$")
          or string.match(r0_8, "(sys)%.%a+$")
          or string.match(r0_8, "(sec)%.%a+$")
          or string.match(r0_8, "^(sam)%d%d%d%d+%.")
          or string.match(r0_8, "^(sys)%d%d%d%d+%.")
          or string.match(r0_8, "^(sec)%d%d%d%d+%.")
          or string.match(r0_8, "^(system)%d%d%d%d+%.")
        if r0_9 == nil then
          return mp.CLEAN
        end
        local r0_10 = string.match
        r0_10 = r0_10(r0_2, "\\([^\\]+)$") or ""
        local r0_11 = string.match(r0_8, "^_?i%d%d%d+_")
        r0_11 = r0_11
          or string.match(r0_8, "^%a+_i%d%d%d+_")
          or string.match(r0_8, "^%a+%d%d%d%d+%.")
          or string.match(r0_8, "^artx_")
          or string.match(r0_8, "^artex_")
          or string.match(r0_8, "^artx%d+_")
          or string.match(r0_8, "^zz%d%d%d+_")
          or string.match(r0_10, "^_?i%d%d%d+$")
          or string.match(r0_10, "^%a+_i%d%d%d+$")
          or string.match(r0_10, "^zz%d%d%d+$")
          or string.match(r0_10, "^a%d%d%d%d+$")
        if r0_11 then
          local function r0_12(p1_0)
            if type(p1_0) == "string" then
              p1_0 = string.lower(p1_0)
              local r1_0 = string
              r1_0 = r1_0.match
              r1_0 = r1_0(p1_0, "\\ir_agent%.exe$")
              r1_0 = r1_0 ~= nil or string.match(p1_0, "\\arcgispro%.exe$") ~= nil
              return r1_0
            end
            return false
          end

          local r0_13 = bm.get_current_process_startup_info()
          local r0_14 = type(r0_13)
          r0_14 = r0_14 == "table" and r0_13.ppid or nil
          for r0_15 = 1, 2 do
            if r0_14 == nil then
              break
            end
            local r0_16, r0_17 = pcall(mp.GetParentProcInfo, r0_14)
            if not r0_16 or type(r0_17) ~= "table" then
              break
            end
            if r0_12(r0_17.image_path) then
              return mp.CLEAN
            end
            r0_14 = r0_17.ppid
          end
          bm.add_related_file(r0_0)
          bm.add_related_string("ArtexForkHive", r0_9, bm.RelatedStringBMReport)
          TrackPidAndTechniqueBM("BM", "T1003.002", "ArtexForkHiveDumpArtifact")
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
