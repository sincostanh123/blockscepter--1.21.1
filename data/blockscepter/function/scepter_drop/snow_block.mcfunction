summon marker ~ ~ ~ {Tags:["motion_marker"]}
function blockscepter:tool/get_motion {v:0.015}


execute anchored eyes run summon snowball ^ ^ ^2 {Tags:["summoned"]}
data modify entity @n[type=snowball,tag=summoned] Motion set from entity @n[tag=motion_marker,type=marker] Motion
data modify entity @n[type=snowball,tag=summoned] Owner set from entity @s UUID

kill @n[type=marker,tag=motion_marker]
