local CWCategories = {
    ["cw_flash_grenade"] = "Specialties",
    ["cw_frag_grenade"] = "Specialties",
    ["cw_smoke_grenade"] = "Specialties",
    ["cw_m249_official"] = "Machine Guns",
    ["cw_extrema_ratio_official"] = "Specialties",
    ["cw_fiveseven"] = "Pistols",
    ["cw_m1911"] = "Pistols",
    ["cw_p99"] = "Pistols",
    ["cw_makarov"] = "Pistols",
    ["cw_mr96"] = "Pistols",
    ["cw_deagle"] = "Pistols",
    ["cw_g3a3"] = "Assault Rifles",
    ["cw_ak74"] = "Assault Rifles",
    ["cw_akm_official"] = "Assault Rifles",
    ["cw_ar15"] = "Assault Rifles",
    ["cw_famasg2_official"] = "Assault Rifles",
    ["cw_scarh"] = "Assault Rifles",
    ["cw_g36c"] = "Assault Rifles",
    ["cw_l85a2"] = "Assault Rifles",
    ["cw_m14"] = "Assault Rifles",
    ["cw_m3super90"] = "Shotguns",
    ["cw_xm1014_official"] = "Shotguns",
    ["cw_saiga12k_official"] = "Shotguns",
    ["cw_shorty"] = "Shotguns",
    ["cw_ump45"] = "Submachine Guns",
    ["cw_mp7_official"] = "Submachine Guns",
    ["cw_mac11"] = "Submachine Guns",
    ["cw_mp9_official"] = "Submachine Guns",
    ["cw_mp5"] = "Submachine Guns",
    ["cw_l115"] = "Sniper Rifles",
    ["cw_svd_official"] = "Sniper Rifles",
    ["cw_vss"] = "Sniper Rifles"
}

hook.Add( "EasyRocketJumps_ScaleDamage", "DisableNitroReduction", function( _ent, dmginfo )
    if dmginfo:GetInflictor():GetClass() == "m9k_nitro_vapor" then
        return 1
    end
end )

hook.Add( "PreRegisterSWEP", "CFC_EntityStubber_CustomPatches", function( swep, class )
    if not swep then return end
    if not swep.Category then return end
    if swep.Category == "Simple Weapons: Half-Life 2" then
        swep.AdminOnly = true
        swep.Spawnable = false
    end

    if string.find( swep.Category, "M9K" ) then
        local subCat = string.gsub( swep.Category, "^[mM]9[kK]%s+", "" )

        if subCat == "Pistols" then
            swep.CanShootWhileRunning = true
        end

        swep.Category = "M9K"
        swep.SubCategory = subCat
    end

    if swep.Category == "CW 2.0" then
        swep.SprintingEnabled = false
        swep.SubCategory = CWCategories[class] or "Other"
    end
end )
