--example adding new components (this is patch order independent, can be in addons before or after OG)
--REF: IPS part 1
local added2 = false
script.on_internal_event(Defines.InternalEvents.ON_TICK, function()
	if (not mods.og) or added2 then return end
	added2 = true
	--mods.og.addComponent("OG_TURRET_LASER_1", "IPS_LASER_BLASTER", 1) --Burst Laser (nearly all Power levels)
	
	mods.og.addComponent("OG_TURRET_LASER_2", "RK_HEAVY_POPPER_1", 1) --Heavy Laser
	mods.og.addComponent("OG_TURRET_LASER_2", "RK_HEAVY_POPPER_2", 1)
    mods.og.addComponent("OG_TURRET_LASER_2", "RK_HEAVY_POPPER_3", 1)
    mods.og.addComponent("OG_TURRET_LASER_2", "DJMOD_LASER_BPS", 1)
	
	mods.og.addComponent("OG_TURRET_LASER_PIERCE", "RK_SHOTPHASER", 1) --Pierce Laser
	mods.og.addComponent("OG_TURRET_LASER_PIERCE", "DJMOD_LASER_BPS", 1)
	
	mods.og.addComponent("OG_TURRET_LASER_CHAINGUN", "DJMOD_LASER_BPS", 1) --Vulcan Laser (all Chain Lasers except Chainger for some reason)
	
	mods.og.addComponent("OG_TURRET_LASER_TRIPLET", "DJMOD_LASER_BPS", 1) --Triplet Laser

	mods.og.addComponent("OG_TURRET_LASER_BIO", "RK_RAIN_OF_ION", 1) --RAD Laser
	mods.og.addComponent("OG_TURRET_LASER_BIO", "RK_RAIN_OF_ION_ELITE", 1)
	mods.og.addComponent("OG_TURRET_LASER_BIO", "DJMOD_LASER_BPS", 1)
	
	mods.og.addComponent("OG_TURRET_LASER_HULL", "DJMOD_LASER_BPS", 1) --Hull Laser

	mods.og.addComponent("OG_TURRET_LASER_PARTICLE", "RK_FOCUS_FIRE", 1)	--Particle Accelerator (Laser)
	
	mods.og.addComponent("OG_TURRET_ION_1", "RK_RAIN_OF_ION", 1) --Ion Blaster (standard Ions Only)
    mods.og.addComponent("OG_TURRET_ION_1", "RK_RAIN_OF_ION_ELITE", 1)

    mods.og.addComponent("OG_TURRET_ION_PIERCE", "RK_SHOTPHASER", 1) --Phaser (Phaser Ions)
	
	mods.og.addComponent("OG_TURRET_ION_FIRE", "RK_RAIN_OF_ION", 1) --Fire Ion (all Exotic Ions except Phasers)
    mods.og.addComponent("OG_TURRET_ION_FIRE", "RK_RAIN_OF_ION_ELITE", 1)
	
	mods.og.addComponent("OG_TURRET_ION_BIO", "RK_RAIN_OF_ION", 1) --Radion
	mods.og.addComponent("OG_TURRET_ION_BIO", "RK_RAIN_OF_ION_ELITE", 1)
	
	mods.og.addComponent("OG_TURRET_MISSILE_1", "RK_UNLOADER", 1) --Light Missile (up to 2 DMG per shot)
    mods.og.addComponent("OG_TURRET_MISSILE_1", "RK_MISSLAUNCHER_2_BATTERY", 1)
	
	mods.og.addComponent("OG_TURRET_MISSILE_2", "RK_OXY_FIREFILL_MISSILES", 1) --Heavy Missile (3+ Damage and some Exotic Missiles, Ascelpius is MIA)
	mods.og.addComponent("OG_TURRET_MISSILE_2", "RK_OXY_FIREFILL_MISSILES_ELITE", 1)
	
	--mods.og.addComponent("OG_TURRET_FLAK_1", "IPS_SHOTGUN_CHARGEGUN", 1) --Flak (all Standard forms)
	
	mods.og.addComponent("OG_TURRET_FOCUS_1", "DJMOD_BAM_FISSUREBEAM", 1) --Pinpoint (all standard Pinpoints, and standard Beams up until Glaive-likes)
	mods.og.addComponent("OG_TURRET_FOCUS_1", "DJMOD_BAM_FISSUREBEAM_ELITE", 1)
	mods.og.addComponent("OG_TURRET_FOCUS_1", "RK_BPS_FOCUS_STATUS", 1)
	
	mods.og.addComponent("OG_TURRET_FOCUS_BIO", "RK_KILLALL_BEAM", 1) --RAD Pinpoint
    mods.og.addComponent("OG_TURRET_FOCUS_BIO", "RK_KILLALL_BEAM_ELITE", 1)
    mods.og.addComponent("OG_TURRET_FOCUS_BIO", "RK_FOCUS_FIRE", 1)
	
	mods.og.addComponent("OG_TURRET_FOCUS_CHAIN", "RK_KILLALL_BEAM", 1) --Chainpoint (all Chaining standard Beams and Pinpoints)
	mods.og.addComponent("OG_TURRET_FOCUS_CHAIN", "RK_KILLALL_BEAM_ELITE", 1)
	
	--Micro-Turret weapons (Conserve-guns can only be used for these, not for big turrets.)
	--mods.og.addComponent("OG_TURRET_LASER_MINI_1", "IPS_LASER_BURST_1_PLAYER", 1) --Micro: Burst Laser (up to 3 Shots)
	
	--mods.og.addComponent("OG_TURRET_LASER_MINI_2", "IPS_LASER_CHAINGUN_LIGHT", 1) --Micro: Light Laser

	mods.og.addComponent("OG_TURRET_LASER_MINI_PARTICLE", "RK_FOCUS_FIRE", 1)	--Micro: Particle Accelerator (Laser)

	mods.og.addComponent("OG_TURRET_LASER_MINI_BIO", "RK_BOMBLAUNCHER_ANTIBIO_REPAIR", 1)	--Micro: RAD Laser
	mods.og.addComponent("OG_TURRET_LASER_MINI_BIO", "RK_FOCUS_FIRE", 1)
	mods.og.addComponent("OG_TURRET_LASER_MINI_BIO", "DJMOD_LASER_BPS", 1)
	
	mods.og.addComponent("OG_TURRET_ION_MINI_1", "RK_RAIN_OF_ION", 1) --Micro: Ion (standard Ions Only)
	mods.og.addComponent("OG_TURRET_ION_MINI_1", "RK_RAIN_OF_ION_ELITE", 1)

	mods.og.addComponent("OG_TURRET_ION_MINI_FIRE", "RK_RAIN_OF_ION", 1) --Micro: Fire Ion
	mods.og.addComponent("OG_TURRET_ION_MINI_FIRE", "RK_RAIN_OF_ION_ELITE", 1)
	
	mods.og.addComponent("OG_TURRET_FOCUS_MINI_1", "RK_FOCUS_FIRE", 1) --Micro: Pinpoint (Pinpoints-only, no Beams)
	mods.og.addComponent("OG_TURRET_FOCUS_MINI_1", "RK_BPS_FOCUS_STATUS", 1)
	
	--mods.og.addComponent("OG_TURRET_FLAK_MINI_1", "IPS_SHOTGUN_CHARGEGUN", 1) --Micro: Flak (all Standard forms)
	
	mods.og.addComponent("OG_TURRET_MISSILE_MINI_1", "RK_UNLOADER", 1) --Micro: Missile (up to 2 DMG per shot)
	mods.og.addComponent("OG_TURRET_MISSILE_MINI_1", "DJMOD_RAIN_OF_FIRE", 1)
end)