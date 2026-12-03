execute if entity @s[tag=go.mvis] at @s run particle minecraft:poof ~ ~0.6 ~ 0.3 0.4 0.3 0.05 20 force
tag @s remove go.mvis
execute at @e[tag=go.mpiv,tag=go.mine,limit=1] run tp @s ~ ~300 ~
