execute anchored eyes run summon marker ~ ~ ~ {Tags:["blockscepter_staring_block_args"],data:{distance:15}}
function blockscepter:util/staring_block_cast {distance:15}
execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s unless block ~ ~ ~ #blockscepter:air unless block ~ ~ ~ #blockscepter:unbreak run place feature mega_jungle_tree ~ ~1 ~
execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s unless block ~ ~ ~ #blockscepter:air unless block ~ ~ ~ #blockscepter:unbreak run particle composter ~ ~ ~ 1 1 1 0 40 force
execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s unless block ~ ~ ~ #blockscepter:air unless block ~ ~ ~ #blockscepter:unbreak as @e[distance=..1.6] run tp @s ~ ~35 ~
kill @n[tag=blockscepter_staring_block_args,type=marker]
playsound item.bone_meal.use
function blockscepter:util/cooldown_start {cd:15}