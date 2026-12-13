-- CL4994 StaticConstructObject_Internal entry, at RVA 0x16BBC80.
function Register()
    return "4C 8B DC 55 53 49 8D AB F8 FD FF FF 48 81 EC F8 02 00 00 48 8B 05 ?? ?? ?? ?? 48 33 C4 48 89 85 D0 01 00 00 8B 41 70 33 DB 49 89 73 10 48 8D 71 28"
end

function OnMatchFound(address)
    return address
end
