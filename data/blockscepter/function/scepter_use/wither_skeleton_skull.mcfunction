summon marker ~ ~ ~ {Tags:["motion_marker"]}
function blockscepter:tool/get_motion {v:0.020}

playsound entity.wither.shoot

execute anchored eyes run summon wither_skull ^ ^ ^2 {Tags:["summoned"]}
execute anchored eyes run summon wither_skull ^0.7 ^ ^2 {Tags:["summoned"]}
execute anchored eyes run summon wither_skull ^-0.7 ^ ^2 {Tags:["summoned"]}
execute as @e[type=wither_skull,tag=summoned,distance=..4] run data modify entity @s Motion set from entity @n[tag=motion_marker,type=marker] Motion
kill @n[type=marker,tag=motion_marker]