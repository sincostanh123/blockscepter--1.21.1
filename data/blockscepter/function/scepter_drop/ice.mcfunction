execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_ice_ball","blockscepter_block_bullet","blockscepter_ball_core"],data:{user:1}}
data modify entity @n[tag=blockscepter_ball_core,type=marker] Rotation set from entity @s Rotation
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run function blockscepter:util/summon_marker_sphere {Tags:'["blockscepter_shot_head","blockscepter_ice_ball","blockscepter_block_bullet"]',r:1}

$execute as @e[tag=blockscepter_ice_ball,type=marker,distance=..10] run data modify entity @s data merge value {user:$(user),user_id:$(user_id)}
$execute as @e[tag=blockscepter_ice_ball,type=marker,distance=..10] run data modify entity @s Rotation set from entity @n[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_ice_ball,type=marker,distance=..10] run data merge entity @s {data:{block:"minecraft:ice",check_mode:"unless",breakable:"#blockscepter:air",life_ticks:15,v:1,damage:17,damage_type:"freeze",on_crush:"tp @s ~ ~ ~",keep_block:{},pass_by_entity:"data merge entity @s {TicksFrozen:1000s}"}}

# playsound block..break
function blockscepter:util/cooldown_start {cd:25}