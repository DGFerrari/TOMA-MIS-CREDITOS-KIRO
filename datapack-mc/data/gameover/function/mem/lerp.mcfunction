# Interpola entre storage gameover:tmp A y B ({x,y,z centésimas, yaw, pitch}) con #f/20 -> storage L
execute store result score #ax go.tmp run data get storage gameover:tmp A.x
execute store result score #ay go.tmp run data get storage gameover:tmp A.y
execute store result score #az go.tmp run data get storage gameover:tmp A.z
execute store result score #bx go.tmp run data get storage gameover:tmp B.x
execute store result score #by go.tmp run data get storage gameover:tmp B.y
execute store result score #bz go.tmp run data get storage gameover:tmp B.z
execute store result score #ar go.tmp run data get storage gameover:tmp A.yaw 10
execute store result score #br go.tmp run data get storage gameover:tmp B.yaw 10
execute store result score #ap go.tmp run data get storage gameover:tmp A.pitch 10
execute store result score #bp go.tmp run data get storage gameover:tmp B.pitch 10

scoreboard players operation #bx go.tmp -= #ax go.tmp
scoreboard players operation #bx go.tmp *= #f go.tmp
scoreboard players operation #bx go.tmp /= #20 go.tmp
scoreboard players operation #ax go.tmp += #bx go.tmp
scoreboard players operation #by go.tmp -= #ay go.tmp
scoreboard players operation #by go.tmp *= #f go.tmp
scoreboard players operation #by go.tmp /= #20 go.tmp
scoreboard players operation #ay go.tmp += #by go.tmp
scoreboard players operation #bz go.tmp -= #az go.tmp
scoreboard players operation #bz go.tmp *= #f go.tmp
scoreboard players operation #bz go.tmp /= #20 go.tmp
scoreboard players operation #az go.tmp += #bz go.tmp

# Giro por el camino corto
scoreboard players operation #br go.tmp -= #ar go.tmp
execute if score #br go.tmp matches 1801.. run scoreboard players remove #br go.tmp 3600
execute if score #br go.tmp matches ..-1801 run scoreboard players add #br go.tmp 3600
scoreboard players operation #br go.tmp *= #f go.tmp
scoreboard players operation #br go.tmp /= #20 go.tmp
scoreboard players operation #ar go.tmp += #br go.tmp
scoreboard players operation #bp go.tmp -= #ap go.tmp
scoreboard players operation #bp go.tmp *= #f go.tmp
scoreboard players operation #bp go.tmp /= #20 go.tmp
scoreboard players operation #ap go.tmp += #bp go.tmp

execute store result storage gameover:tmp L.x double 0.01 run scoreboard players get #ax go.tmp
execute store result storage gameover:tmp L.y double 0.01 run scoreboard players get #ay go.tmp
execute store result storage gameover:tmp L.z double 0.01 run scoreboard players get #az go.tmp
execute store result storage gameover:tmp L.yaw float 0.1 run scoreboard players get #ar go.tmp
execute store result storage gameover:tmp L.pitch float 0.1 run scoreboard players get #ap go.tmp
