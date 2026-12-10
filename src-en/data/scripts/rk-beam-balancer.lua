-- Base code from LoudMute! Help by Arc.
--TODO: Make it handle Gravespred scaling pierce. Right now it keeps 2 SP no matter the chaining.

local vter = mods.multiverse.vter
local time_increment = mods.multiverse.time_increment
local delayPerPierce = 2.5
local delayPerHullDamage = 1.5
local delayCap = 10

script.on_internal_event(Defines.InternalEvents.SHIP_LOOP, function(shipManager)
    local antiBeamShip = shipManager
    local beamShip = Hyperspace.ships(1 - shipManager.iShipId)  --otherShip basically.

    if antiBeamShip:HasAugmentation("INTERNAL_RK_BEAM_BALANCER") > 0 then

        if beamShip then
            --temp debugging counter
            local i = 0
            
            --Weapon delay
            for weapon in vter(beamShip:GetWeaponList()) do
                i = i+1

                if weapon.blueprint.typeName == "BEAM" then
                    --print("(W)" .. i .. " is beam")

                    local bp = weapon.blueprint
                    local sp = bp.damage.iShieldPiercing
                    local baseDmg = bp.damage.iDamage

                    --no-hull-beam SP fix
                    if sp > 0 and bp.damage.iDamage < 1 then sp = sp - 1 end

                    --does both cap (10s) and scaling (2s per pierce, 1s per damage)
                    local delay = math.min(delayCap, (sp*delayPerPierce + baseDmg*delayPerHullDamage))

                    --print("(W) SP=" .. sp .. " +Dmg=" .. baseDmg .. " -> " .. delay)
                    
                    --WORKS but can remove charge slowly during cloak, like the weapon was hacked.
                    --weapon.cooldown.first = weapon.cooldown.first - delay*time_increment()/(weapon.cooldown.second+delay)

                    local actualReduction = delay*time_increment()/(weapon.cooldown.second+delay)

                    --deal with fully charged, and with cloak/ASS.
                    --[[ if antiBeamShip.ship.bCloaked then
                        if beamShip:HasAugmentation("ADV_SCANNERS_CLOAK") > 0 and beamShip:GetSystem(7) and not weapon.table["mods.multiverse.manualDecharge"] then --no clue what this table is but ASS uses it so i'm gonna be sure
                            actualReduction = actualReduction * beamShip:GetSystem(7):GetEffectivePower()*.25 --counteract ASS charging a bit
                        else 
                            actualReduction = 0 --no decharging while cloaked
                        end
                    end ]]
                    if weapon.cooldown.first == weapon.cooldown.second then
                        actualReduction = 0
                    elseif antiBeamShip.ship.bCloaked then
                        if beamShip:HasAugmentation("ADV_SCANNERS_CLOAK") > 0 and beamShip:GetSystem(7) and not weapon.table["mods.multiverse.manualDecharge"] then --no clue what this table is but ASS uses it so i'm gonna be sure
                            actualReduction = actualReduction * beamShip:GetSystem(7):GetEffectivePower()*.25 --counteract ASS charging a bit
                        else 
                            actualReduction = 0 --no decharging while cloaked
                        end
                    end
                    
                    weapon.cooldown.first = weapon.cooldown.first - actualReduction
                    
                else
                    --print("(W)" .. i .. " not beam")
                end
            end
            i=0

            --Artillery delay
            for arty in vter(beamShip.artillerySystems) do
                i = i+1

                local weapon = arty.projectileFactory
                --Almost copypaste of Weapon delay code.
                if weapon.blueprint.typeName == "BEAM" then
                    --print("(A)" .. i .. " is beam")

                    local bp = weapon.blueprint
                    local sp = bp.damage.iShieldPiercing
                    local baseDmg = bp.damage.iDamage

                    --no-hull-beam SP fix (blueprints of beams with <1 hull damage have +1 SP than in-game)
                    if sp > 0 and bp.damage.iDamage < 1 then sp = sp - 1 end

                    --does both cap (10s) and scaling (2s per pierce, 1s per damage)
                    local delay = math.min(delayCap, (sp*delayPerPierce + baseDmg*delayPerHullDamage))

                    --print("(A) SP=" .. sp .. " +Dmg=" .. baseDmg .. " -> " .. delay)

                    local actualReduction = delay*time_increment()/(weapon.cooldown.second+delay)

                    --deal with fully charged, and with cloak/ASS.
                    if weapon.cooldown.first == weapon.cooldown.second then
                        actualReduction = 0
                    elseif antiBeamShip.ship.bCloaked then
                        if beamShip:HasAugmentation("ADV_SCANNERS_CLOAK") > 0 and beamShip:GetSystem(7) and not weapon.table["mods.multiverse.manualDecharge"] then --no clue what this table is but ASS uses it so i'm gonna be sure
                            actualReduction = actualReduction * beamShip:GetSystem(7):GetEffectivePower()*.25 --counteract ASS charging a bit
                        else 
                            actualReduction = 0 --no decharging while cloaked
                        end
                    end
                    
                    weapon.cooldown.first = weapon.cooldown.first - actualReduction
                    
                else
                    --print("(A)" .. i .. " not beam")
                end
            
            end
        end
    end
end)

local function round(number, digit_position) 
    local precision = 10^digit_position
    number = number + (precision / 2); -- this causes value #.5 and up to round up
                                        -- and #.4 and lower to round down.
    return math.floor(number / precision) * precision
end

script.on_internal_event(Defines.InternalEvents.WEAPON_RENDERBOX, function(weapon, cooldown, maxCooldown, firstLine, secondLine, thirdLine)
    if Hyperspace.ships.enemy
        and Hyperspace.ships.enemy:GetAugmentationValue("INTERNAL_RK_BEAM_BALANCER") > 0 then 
        --"Not a renderEvent, but does happen per weapon per tick" - Arc.
    
        if weapon.blueprint.typeName == "BEAM" then
            local delay = math.min(delayCap, (weapon.blueprint.damage.iShieldPiercing*delayPerPierce 
                + weapon.blueprint.damage.iDamage*delayPerHullDamage))
            maxCooldown = maxCooldown+delay
            cooldown = cooldown + delay*cooldown/(weapon.cooldown.second+delay) --again, doublecheck this for me?
        end

        -- Avoid too many decimals:
        --return Defines.Chain.CONTINUE, tostring(round(cooldown, -2)), tostring(round(maxCooldown, -2)) + " (slow)", thirdLine
        return Defines.Chain.CONTINUE, tostring(round(cooldown, -2)), tostring(round(maxCooldown, -2)), thirdLine
    end
    
    return Defines.Chain.CONTINUE, firstLine, secondLine, thirdLine
end)