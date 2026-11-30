summon marker ~ ~ ~ {Tags:["blockscepter_calc_motion_args"]}
function blockscepter:util/calc_motion {v:0.020}

playsound entity.wither.shoot

execute anchored eyes run summon wither_skull ^ ^ ^2 {Tags:["blockscepter_summoned"]}
execute anchored eyes run summon wither_skull ^0.7 ^ ^2 {Tags:["blockscepter_summoned"]}
execute anchored eyes run summon wither_skull ^-0.7 ^ ^2 {Tags:["blockscepter_summoned"]}
execute as @e[type=wither_skull,tag=blockscepter_summoned,distance=..4] run data modify entity @s Motion set from entity @n[tag=blockscepter_calc_motion_args,type=marker] Motion
kill @n[type=marker,tag=blockscepter_calc_motion_args]