# Macro: $(x) $(z) posición relativa al pivote, $(c1) $(c2) colores
$summon minecraft:firework_rocket ~$(x) ~1 ~$(z) {LifeTime:16,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"large_ball",colors:[I;$(c1),$(c2)],fade_colors:[I;16777215],has_twinkle:true,has_trail:true}]}}}}
playsound minecraft:entity.firework_rocket.launch master @a[tag=go.aud] ~ ~ ~ 1 1
