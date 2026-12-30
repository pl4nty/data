-- Threat: !InfrastructureShared
-- Name: 6bb3ab964332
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
  local r0_2 = string.match(r0_1, "\\([^\\]+)$")
  if r0_2 == nil then
    return mp.CLEAN
  end
  local r0_3 = bm.get_imagepath()
  if type(r0_3) == "string" then
    local r0_4 = string.lower(r0_3)
    local r0_5 = {
      ["wscript.exe"] = true, ["cscript.exe"] = true, ["mshta.exe"] = true, ["rundll32.exe"] = true,
      ["reg.exe"] = true, ["cmd.exe"] = true, ["powershell.exe"] = true, ["pwsh.exe"] = true,
      ["certutil.exe"] = true
    }
    local r0_6 = string.match(r0_4, "([^\\]+)$")
    if r0_6 ~= nil and r0_5[r0_6] then
      local r0_7 = string.match
      r0_7 = r0_7(r0_1, "\\programdata\\(zz%d%d%d%d+probe)\\")
        or string.match(r0_1, "\\programdata\\(zz%d%d%d%d+)\\")
      local r0_8 = string.match
      r0_8 = r0_8(r0_1, "\\temp\\(zz%d%d%d%d+[%w_]*%.ps1)$")
        or string.match(r0_1, "\\temp\\(zz%d%d%d%d+[%w_]*%.vbs)$")
      if r0_7 == nil and r0_8 == nil then
        return mp.CLEAN
      end
      local r0_9 = string.find(r0_4, "\\sfapplications\\", 1, true)
      if not r0_9
        and not string.find(r0_4, "\\wfroot\\_app\\", 1, true)
        and not string.find(r0_4, "\\kryon robot\\", 1, true)
        and not string.find(r0_4, "\\x-ways forensics\\", 1, true)
        and not string.match(r0_4, "\\sqlps%.exe$") then
        if r0_7 ~= nil then
          local r0_10 = string.match(r0_2, "^zzd%d*%.dll$")
          r0_10 = r0_10
            or r0_2 == "zzd_ran.txt"
            or string.match(r0_2, "^bk_.+%.txt$")
            or string.match(r0_2, "^cred_")
            or string.match(r0_2, "^zz%d%d%d%d+")
          if not r0_10 then
            return mp.CLEAN
          end
        end
        bm.add_related_file(r0_0)
        bm.add_related_string("ArtexForkZzArtifact", r0_2, bm.RelatedStringBMReport)
        TrackPidAndTechniqueBM("BM", "T1555", "ArtexForkZzProbeStaging")
        return mp.INFECTED
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
