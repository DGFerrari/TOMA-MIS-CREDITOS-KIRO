function gameover:cine/events/hurt
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.08 20 force @a[tag=go.aud]
playsound minecraft:entity.player.hurt_on_fire master @a[tag=go.aud] ~ ~ ~ 1 0.75
