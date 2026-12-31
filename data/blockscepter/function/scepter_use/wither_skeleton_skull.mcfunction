function blockscepter:util/calc_motion {v:0.020}

playsound entity.wither.shoot

execute anchored eyes run summon wither_skull ^ ^ ^2 {Tags:["blockscepter_summoned"]}
execute anchored eyes run summon wither_skull ^0.7 ^ ^2 {Tags:["blockscepter_summoned"]}
execute anchored eyes run summon wither_skull ^-0.7 ^ ^2 {Tags:["blockscepter_summoned"]}
execute as @e[type=wither_skull,tag=blockscepter_summoned,distance=..4] run data modify entity @s Motion set from storage blockscepter:args motion.Motion
