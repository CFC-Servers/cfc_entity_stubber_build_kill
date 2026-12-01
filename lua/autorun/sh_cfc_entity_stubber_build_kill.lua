hook.Add( "EasyRocketJumps_ScaleDamage", "DisableNitroReduction", function( _ent, dmginfo )
    if dmginfo:GetInflictor():GetClass() == "m9k_nitro_vapor" then
        return 1
    end
end )

hook.Add( "PreRegisterSWEP", "CFC_EntityStubber_CustomPatches", function( swep )
    if not swep then return end
    if not swep.Category then return end
    if swep.Category == "Simple Weapons: Half-Life 2" then
        swep.AdminOnly = true
        swep.Spawnable = false
    end

    if string.find( swep.Category, "M9K" ) then
        swep.CanShootWhileRunning = true
    end

    if swep.Category == "CW 2.0" then
        swep.SprintingEnabled = false
    end
end )
