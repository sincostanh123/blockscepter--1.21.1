#function blockscepter:util/bullet_summon_cluster {Tags:'["blockscepter_shot_head","blockscepter_bedrock_ball","blockscepter_block_bullet"]',r:2}
execute anchored eyes run summon marker ^ ^ ^4 {Tags:["blockscepter_shot_head","blockscepter_ice_ball","blockscepter_block_bullet","blockscepter_ball_core"],data:{user:1}}
data modify entity @n[tag=blockscepter_ball_core,type=marker] Rotation set from entity @s Rotation
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run function blockscepter:util/bullet_summon_cluster {Tags:'["blockscepter_shot_head","blockscepter_ice_ball","blockscepter_block_bullet"]',r:1}

$execute as @e[tag=blockscepter_ice_ball,type=marker,distance=..10] run data modify entity @s data.user set value $(user)
$execute as @e[tag=blockscepter_ice_ball,type=marker,distance=..10] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_ice_ball,type=marker,distance=..10] run data merge entity @s {data:{block:"minecraft:ice",condition:"unless",break:"#blockscepter:air",time:15,v:1,damage:17,ifcrush:"tp @s ~ ~ ~",remain:{},effect:"data merge entity @s {TicksFrozen:1000s}"}}

function blockscepter:util/cooldown_start {cd:25}