# Ejecutado como el mob: sus datos (variante, bebé, nombre, equipo...) sin lo que daría problemas al recrearlo
data remove storage gameover:tmp mn
data modify storage gameover:tmp mn.u set from entity @s UUID
data modify storage gameover:tmp mn.nbt set from entity @s
data remove storage gameover:tmp mn.nbt.UUID
data remove storage gameover:tmp mn.nbt.Pos
data remove storage gameover:tmp mn.nbt.Motion
data remove storage gameover:tmp mn.nbt.Rotation
data remove storage gameover:tmp mn.nbt.Brain
data remove storage gameover:tmp mn.nbt.Passengers
data remove storage gameover:tmp mn.nbt.Leash
data remove storage gameover:tmp mn.nbt.leash
data remove storage gameover:tmp mn.nbt.Tags
data remove storage gameover:tmp mn.nbt.HurtTime
data remove storage gameover:tmp mn.nbt.DeathTime
data remove storage gameover:tmp mn.nbt.FallDistance
data remove storage gameover:tmp mn.nbt.fall_distance
data remove storage gameover:tmp mn.nbt.Fire
data remove storage gameover:tmp mn.nbt.AngerTime
data remove storage gameover:tmp mn.nbt.AngryAt
data remove storage gameover:tmp mn.nbt.anger_end_time
data remove storage gameover:tmp mn.nbt.angry_at
data remove storage gameover:tmp mn.nbt.home_pos
data remove storage gameover:tmp mn.nbt.last_hurt_by_mob
data remove storage gameover:tmp mn.nbt.last_hurt_by_player
data modify storage gameover:tmp snapnbt append from storage gameover:tmp mn
