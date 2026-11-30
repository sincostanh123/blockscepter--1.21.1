#function blockscepter:util/bullet_summon_cluster {Tags:'["blockscepter_shot_head","blockscepter_bedrock_ball","blockscepter_block_bullet"]',r:2}
execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_bedrock_ball","blockscepter_block_bullet","blockscepter_ball_core"],data:{user:1}}
#data modify entity @n[tag=blockscepter_ball_core,type=marker] Rotation set from entity @s Rotation
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run function blockscepter:util/bullet_summon_cluster {Tags:'["blockscepter_shot_head","blockscepter_bedrock_ball","blockscepter_block_bullet"]',r:2}
$execute as @e[tag=blockscepter_bedrock_ball,type=marker,distance=..10] run data modify entity @s data.user set value $(user)
$execute as @e[tag=blockscepter_bedrock_ball,type=marker,distance=..10] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_bedrock_ball,type=marker,distance=..10] run data merge entity @s {data:{block:"minecraft:bedrock",condition:"if",break:"#blockscepter:void",time:12,v:3,damage:50,remain:{},effect:"tp @s @s",ifcrush:"execute as @s[tag=blockscepter_ball_core] run function blockscepter:scepter_use/bedrock2 with entity @s data"}}
playsound item.blockgun.hit
function blockscepter:util/cooldown_start {cd:30}