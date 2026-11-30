
playsound entity.tnt.primed

summon marker ~ ~ ~ {Tags:["blockscepter_calc_motion_args"]}
function blockscepter:util/calc_motion {v:0.015}


execute anchored eyes run summon tnt ^ ^ ^2 {fuse:35,Tags:["blockscepter_summoned"]}
data modify entity @n[type=tnt,tag=blockscepter_summoned] Motion set from entity @n[tag=blockscepter_calc_motion_args,type=marker] Motion
kill @n[type=marker,tag=blockscepter_calc_motion_args]
#data modify entity @n[type=tnt,tag=blockscepter_summoned] Owner set from entity @s UUID
function blockscepter:util/cooldown_start {cd:5}
