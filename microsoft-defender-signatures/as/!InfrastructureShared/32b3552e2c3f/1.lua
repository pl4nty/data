-- Threat: !InfrastructureShared
-- Name: 32b3552e2c3f
-- Type: 21
-- Includes: LuaFuncHelper

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = this_sigattrlog[1]
if r0_0 and r0_0.matched then
  local r0_1 = r0_0.utf8p2
  if type(r0_1) == "string" and r0_1:find("PageDrop", 1, true) and r0_1:find("FilePath", 1, true) then
    local r0_2 = safeJsonDeserialize(r0_1)
    local r0_3 = type(r0_2) == "table" and r0_2.Correlation
    local r0_4 = type(r0_3) == "table" and r0_3.Drop
    if type(r0_3) == "table" and r0_3.Pattern == "PageDrop" then
      if type(r0_4) == "table" and type(r0_4.FilePath) == "string" and r0_4.FilePath ~= "" then
        local r0_5 = safeJsonSerialize(r0_3, 200)
        if type(r0_5) == "string" and r0_5 ~= "" then
          if type(r0_2.AdditionalInfo) == "string" then
            bm.add_related_string("AdditionalInfo", r0_2.AdditionalInfo, bm.RelatedStringBMReport)
          end
          bm.add_related_string("Pattern", "PageDrop", bm.RelatedStringBMReport)
          if type(r0_3.Worker) == "table" and type(r0_3.Worker.ProcessId) == "string" then
            bm.add_related_string("WorkerProcessId", r0_3.Worker.ProcessId, bm.RelatedStringBMReport)
          end
          if type(r0_3.Seed) == "table" and type(r0_3.Seed.Queue) == "string" then
            bm.add_related_string("SeedQueue", r0_3.Seed.Queue, bm.RelatedStringBMReport)
          end
          bm.add_related_string("CorrelationEvidence", r0_5, bm.RelatedStringBMReport)
          bm.add_related_string("Mode", "FileContainment", bm.RelatedStringBMReport)
          bm.add_threat_file(r0_4.FilePath)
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
