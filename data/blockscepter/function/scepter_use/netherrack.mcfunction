summon marker ~ ~ ~ {Tags:["blockscepter_shot_head","blockscepter_block_bullet","blockscepter_netherrack_ball","blockscepter_ball_core","blockscepter_staring_block_args"]}
function blockscepter:util/staring_block_cast {distance:10}
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run tag @e[distance=..2,type=!item] add blockscepter_netherrack_tagged
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run tp @s ~ ~7 ~
data modify entity @n[tag=blockscepter_ball_core,type=marker] Rotation set value [0f,90f]
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run function blockscepter:util/summon_marker_sphere {Tags:'["blockscepter_shot_head","blockscepter_netherrack_ball","blockscepter_block_bullet"]',r:2}

$execute as @e[tag=blockscepter_netherrack_ball,type=marker,distance=..25] run data modify entity @s data merge value {user:$(user),user_id:$(user_id)}
execute as @e[tag=blockscepter_netherrack_ball,type=marker,distance=..25] run data modify entity @s Rotation set value [0f,90f]
execute as @e[tag=blockscepter_netherrack_ball,type=marker,distance=..25] run data merge entity @s {data:{block:"minecraft:netherrack",check_mode:"unless",breakable:"#blockscepter:easybreak",life_ticks:9,v:1,damage:1,damage_type:"generic",on_crush:"tp @s ~ ~ ~",keep_block:{},pass_by_entity:"tp ~ ~-3 ~"}}

function blockscepter:util/cooldown_start {cd:20}