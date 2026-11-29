# h += 0.12 * (t - 160)^2, hasta el tick 174 (unos 23.5 bloques). Después se queda a esa altura.
scoreboard players operation #l go.tmp = #t go.tmp
execute if score #l go.tmp matches 175.. run scoreboard players set #l go.tmp 174
scoreboard players remove #l go.tmp 160
scoreboard players operation #l go.tmp *= #l go.tmp
scoreboard players operation #l go.tmp *= #12 go.tmp
scoreboard players operation #h go.tmp += #l go.tmp
