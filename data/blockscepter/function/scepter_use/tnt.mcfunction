
playsound entity.tnt.primed

summon marker ~ ~ ~ {Tags:["motion_marker"]}
function blockscepter:tool/get_motion {v:0.015}


execute anchored eyes run summon tnt ^ ^ ^2 {fuse:35,Tags:["summoned"]}
data modify entity @n[type=tnt,tag=summoned] Motion set from entity @n[tag=motion_marker,type=marker] Motion
kill @n[type=marker,tag=motion_marker]
#data modify entity @n[type=tnt,tag=summoned] Owner set from entity @s UUID
function blockscepter:tool/cd/cd1 {cd:5}
