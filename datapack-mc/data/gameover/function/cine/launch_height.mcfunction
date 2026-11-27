# h += 0.12 * (t - 160)^2  -> unos 190 bloques en 2 segundos
scoreboard players operation #l go.tmp = #t go.tmp
scoreboard players remove #l go.tmp 160
scoreboard players operation #l go.tmp *= #l go.tmp
scoreboard players operation #l go.tmp *= #12 go.tmp
scoreboard players operation #h go.tmp += #l go.tmp
