$data modify storage gameover:tmp ci.key set from storage gameover:ach p$(id).list[$(i)].key
$data modify storage gameover:tmp ci.icon set from storage gameover:ach p$(id).list[$(i)].icon
data modify storage gameover:tmp ci.who set value "?"
data modify storage gameover:tmp ci.time set value "?"
$data modify storage gameover:tmp ci.who set from storage gameover:ach p$(id).list[$(i)].who
$data modify storage gameover:tmp ci.time set from storage gameover:ach p$(id).list[$(i)].time
