# Macro: $(name) $(life) $(deaths) $(pos)
$scoreboard players set @s go.side $(pos)
$scoreboard players display name @s go.side ["",{object:"player",player:{name:"$(name)"}},{text:" $(name)",color:"white"}]
$scoreboard players display numberformat @s go.side fixed ["",{text:"$(life)",color:"green"},{text:"  ☠",color:"dark_red"},{text:"$(deaths)",color:"red"}]
