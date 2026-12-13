-- CL4994 FName wide-string constructor, at RVA 0x149B3C0.
function Register()
    return "40 53 48 83 EC 30 48 8B D9 48 8B C2 48 85 D2 74 ?? 44 0F B7 02 66 45 85 C0 74 ?? 45 33 C9 66 90 48 83 C0 02"
end

function OnMatchFound(address)
    return address
end
