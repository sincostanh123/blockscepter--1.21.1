execute anchored eyes run summon marker ~ ~ ~ {Tags:["staring_marker"],data:{distance:15}}
function blockscepter:tool/staring_block/main {distance:15}
execute as @n[type=marker,tag=staring_marker] at @s unless block ~ ~ ~ #blockscepter:air unless block ~ ~ ~ #blockscepter:unbreak run place feature mega_jungle_tree ~ ~1 ~
execute as @n[type=marker,tag=staring_marker] at @s unless block ~ ~ ~ #blockscepter:air unless block ~ ~ ~ #blockscepter:unbreak run particle composter ~ ~ ~ 1 1 1 0 40 force
execute as @n[type=marker,tag=staring_marker] at @s unless block ~ ~ ~ #blockscepter:air unless block ~ ~ ~ #blockscepter:unbreak as @e[distance=..1.6] run tp @s ~ ~35 ~
kill @n[tag=staring_marker,type=marker]
playsound item.bone_meal.use
function blockscepter:tool/cd/cd1 {cd:15}