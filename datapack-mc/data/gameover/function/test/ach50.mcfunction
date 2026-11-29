# /function gameover:test/ach50  -> te da 50 logros (repartidos) para probar el carrusel y el menÃº.
# Se registran como conseguidos por ti y ahora, sin avisos en pantalla. Luego muÃ©rete para ver la cinemÃ¡tica.
advancement grant @s only minecraft:adventure/adventuring_time
advancement grant @s only minecraft:adventure/avoid_vibration
advancement grant @s only minecraft:adventure/bullseye
advancement grant @s only minecraft:adventure/crafters_crafting_crafters
advancement grant @s only minecraft:adventure/hero_of_the_village
advancement grant @s only minecraft:adventure/kill_a_mob
advancement grant @s only minecraft:adventure/lighten_up
advancement grant @s only minecraft:adventure/minecraft_trials_edition
advancement grant @s only minecraft:adventure/play_jukebox_in_meadows
advancement grant @s only minecraft:adventure/revaulting
advancement grant @s only minecraft:adventure/shoot_arrow
advancement grant @s only minecraft:adventure/sniper_duel
advancement grant @s only minecraft:adventure/spyglass_at_ghast
advancement grant @s only minecraft:adventure/summon_iron_golem
advancement grant @s only minecraft:adventure/trade
advancement grant @s only minecraft:adventure/trim_with_all_exclusive_armor_patterns
advancement grant @s only minecraft:adventure/under_lock_and_key
advancement grant @s only minecraft:adventure/very_very_frightening
advancement grant @s only minecraft:adventure/who_needs_rockets
advancement grant @s only minecraft:end/dragon_breath
advancement grant @s only minecraft:end/enter_end_gateway
advancement grant @s only minecraft:end/kill_dragon
advancement grant @s only minecraft:end/root
advancement grant @s only minecraft:husbandry/allay_deliver_item_to_player
advancement grant @s only minecraft:husbandry/bred_all_animals
advancement grant @s only minecraft:husbandry/feed_snifflet
advancement grant @s only minecraft:husbandry/froglights
advancement grant @s only minecraft:husbandry/make_a_sign_glow
advancement grant @s only minecraft:husbandry/obtain_sniffer_egg
advancement grant @s only minecraft:husbandry/plant_seed
advancement grant @s only minecraft:husbandry/repair_wolf_armor
advancement grant @s only minecraft:husbandry/safely_harvest_honey
advancement grant @s only minecraft:husbandry/tactical_fishing
advancement grant @s only minecraft:husbandry/uh_oh
advancement grant @s only minecraft:husbandry/wax_on
advancement grant @s only minecraft:nether/all_potions
advancement grant @s only minecraft:nether/charge_respawn_anchor
advancement grant @s only minecraft:nether/distract_piglin
advancement grant @s only minecraft:nether/fast_travel
advancement grant @s only minecraft:nether/get_wither_skull
advancement grant @s only minecraft:nether/netherite_armor
advancement grant @s only minecraft:nether/obtain_crying_obsidian
advancement grant @s only minecraft:nether/ride_strider
advancement grant @s only minecraft:nether/summon_wither
advancement grant @s only minecraft:story/cure_zombie_villager
advancement grant @s only minecraft:story/enter_the_end
advancement grant @s only minecraft:story/follow_ender_eye
advancement grant @s only minecraft:story/lava_bucket
advancement grant @s only minecraft:story/mine_stone
advancement grant @s only minecraft:story/shiny_gear
scoreboard players set #silent go.tmp 2
function gameover:ach/detect
scoreboard players set #silent go.tmp 0
tellraw @s ["",{text:"[Game Over] ",color:"dark_red",bold:true},{text:"50 logros concedidos. MuÃ©rete para ver la animaciÃ³n.",color:"gray",bold:false}]
