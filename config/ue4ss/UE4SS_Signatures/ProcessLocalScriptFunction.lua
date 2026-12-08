-- CL4785 ProcessLocalScriptFunction entry, at RVA 0x1203F54.
-- Match the function prologue directly instead of the old ProcessInternal path.

function Register()
    return "48 89 5C 24 08 55 56 57 48 83 EC 70 48 8B 05 ?? ?? ?? ?? 48 33 C4 48 89 44 24 60 48 8B 6A 10 48 8D BA A1 00 00 00 48 8B 42 20 49 8B F0 48 8B DA 80 38 04 74 ?? 80 3F 00"
end

function OnMatchFound(MatchAddress)
    return MatchAddress
end
