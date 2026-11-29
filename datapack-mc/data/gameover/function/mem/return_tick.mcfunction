# Fase 8: volviendo del recuerdo. En cuanto la escena de la muerte esté cargada, menú otra vez.
execute if score @s go.pt matches 3.. if entity @e[tag=go.cam,tag=go.mine] run return run function gameover:mem/back_done
execute if score @s go.pt matches 100.. run function gameover:mem/back_done
