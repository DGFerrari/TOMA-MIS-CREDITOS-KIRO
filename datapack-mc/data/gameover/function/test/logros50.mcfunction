# /function gameover:test/logros50
# Da 50 logros (ninguno de desafío, para que no suenen 50 músicas) y los registra al momento
# sin avisos en pantalla. Después muérete (p. ej. /kill) para ver el carrusel y el menú.
advancement grant @s only minecraft:story/root
advancement grant @s only minecraft:story/mine_stone
advancement grant @s only minecraft:story/upgrade_tools
advancement grant @s only minecraft:story/smelt_iron
advancement grant @s only minecraft:story/obtain_armor
advancement grant @s only minecraft:story/lava_bucket
advancement grant @s only minecraft:story/iron_tools
advancement grant @s only minecraft:story/deflect_arrow
advancement grant @s only minecraft:story/form_obsidian
advancement grant @s only minecraft:story/mine_diamond
advancement grant @s only minecraft:story/enter_the_nether
advancement grant @s only minecraft:story/shiny_gear
advancement grant @s only minecraft:story/enchant_item
advancement grant @s only minecraft:story/cure_zombie_villager
advancement grant @s only minecraft:story/follow_ender_eye
advancement grant @s only minecraft:story/enter_the_end
advancement grant @s only minecraft:nether/root
advancement grant @s only minecraft:nether/find_fortress
advancement grant @s only minecraft:nether/obtain_blaze_rod
advancement grant @s only minecraft:nether/get_wither_skull
advancement grant @s only minecraft:nether/brew_potion
advancement grant @s only minecraft:nether/find_bastion
advancement grant @s only minecraft:nether/loot_bastion
advancement grant @s only minecraft:nether/distract_piglin
advancement grant @s only minecraft:nether/obtain_crying_obsidian
advancement grant @s only minecraft:nether/obtain_ancient_debris
advancement grant @s only minecraft:nether/charge_respawn_anchor
advancement grant @s only minecraft:nether/ride_strider
advancement grant @s only minecraft:nether/ride_strider_in_overworld_lava
advancement grant @s only minecraft:nether/summon_wither
advancement grant @s only minecraft:nether/create_beacon
advancement grant @s only minecraft:adventure/root
advancement grant @s only minecraft:adventure/kill_a_mob
advancement grant @s only minecraft:adventure/shoot_arrow
advancement grant @s only minecraft:adventure/sleep_in_bed
advancement grant @s only minecraft:adventure/trade
advancement grant @s only minecraft:adventure/throw_trident
advancement grant @s only minecraft:adventure/ol_betsy
advancement grant @s only minecraft:adventure/voluntary_exile
advancement grant @s only minecraft:adventure/honey_block_slide
advancement grant @s only minecraft:adventure/salvage_sherd
advancement grant @s only minecraft:adventure/use_lodestone
advancement grant @s only minecraft:adventure/spyglass_at_parrot
advancement grant @s only minecraft:adventure/spyglass_at_ghast
advancement grant @s only minecraft:husbandry/root
advancement grant @s only minecraft:husbandry/plant_seed
advancement grant @s only minecraft:husbandry/breed_an_animal
advancement grant @s only minecraft:husbandry/tame_an_animal
advancement grant @s only minecraft:husbandry/fishy_business
advancement grant @s only minecraft:husbandry/wax_on

scoreboard players set #silent go.tmp 2
function gameover:ach/detect
scoreboard players set #silent go.tmp 0
tellraw @s ["",{text:"[Game Over] ",color:"dark_red",bold:true},{text:"50 logros de prueba concedidos. Usa ",color:"gray",bold:false},{text:"/kill",color:"yellow",bold:false},{text:" para ver la animación.",color:"gray",bold:false}]
