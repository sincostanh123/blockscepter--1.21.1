summon marker ~ ~ ~ {Tags:["blockscepter_shot_head","blockscepter_block_bullet","blockscepter_netherrack_ball","blockscepter_ball_core","blockscepter_staring_block_args"]}
function blockscepter:util/staring_block_cast {distance:10}
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run tag @e[distance=..2,type=!item] add blockscepter_netherrack_tagged

execute as @n[tag=blockscepter_ball_core,type=marker] at @s run tp @s ~ ~7 ~
data modify entity @n[tag=blockscepter_ball_core,type=marker] Rotation set value [0f,90f]

execute as @n[tag=blockscepter_ball_core,type=marker] at @s run function blockscepter:util/bullet_summon_cluster {Tags:'["blockscepter_shot_head","blockscepter_netherrack_ball","blockscepter_block_bullet"]',r:2}

$execute as @e[tag=blockscepter_netherrack_ball,type=marker,distance=..25] run data modify entity @s data.user set value $(user)
execute as @e[tag=blockscepter_netherrack_ball,type=marker,distance=..25] run data modify entity @s Rotation set value [0f,90f]
execute as @e[tag=blockscepter_netherrack_ball,type=marker,distance=..25] run data merge entity @s {data:{block:"minecraft:netherrack",condition:"unless",break:"#blockscepter:easybreak",time:9,v:1,damage:1,ifcrush:"tp @s ~ ~ ~",remain:{},effect:"tp ~ ~-3 ~"}}

function blockscepter:util/cooldown_start {cd:20}
#execute as @e[type=!item,distance=..0.5,nbt=!{UUID:$(user)}] at @s run tp ~ ~-1 ~