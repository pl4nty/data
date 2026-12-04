-- Threat: !InfrastructureShared
-- Name: FileCreationMetadataInfra
-- Type: 1

function rmmAgeInteger(l_1_0)
  return type(l_1_0) == "number" and 0 <= l_1_0 and l_1_0 < 9007199254740992 and l_1_0 % 1 == 0
end

function rmmAgePath(l_2_0)
  if type(l_2_0) ~= "string" or l_2_0 == "" or l_2_0:find("\000", 1, true) or l_2_0:find("|", 1, true) then
    return nil
  end
  l_2_0 = MpCommon.PathToWin32Path(l_2_0)
  if type(l_2_0) == "string" and (l_2_0:sub(1, 4) == "\\\\?\\" or l_2_0:sub(1, 4) == "\\??\\") then
    l_2_0 = l_2_0:sub(5)
  end
  if not (type(l_2_0) == "string" and l_2_0:match("^[a-zA-Z]:\\")) or l_2_0:find("->", 1, true) then
    return nil
  end
  return string.lower(l_2_0)
end
