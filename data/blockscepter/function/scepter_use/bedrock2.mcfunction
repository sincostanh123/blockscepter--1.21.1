# tag @s add blockscepter_explosion_core
function blockscepter:util/bullet_summon_cluster {Tags:'["blockscepter_shot_head","blockscepter_bedrock_explosion","blockscepter_block_bullet"]',r:2}
execute as @e[type=marker,tag=blockscepter_bedrock_explosion,distance=..7] facing entity @s eyes run tp ~ ~ ~
execute as @e[type=marker,tag=blockscepter_bedrock_explosion,distance=..7] run data modify entity @s data set value {block:"minecraft:bedrock",condition:"if",break:"#blockscepter:void",time:4,v:3,damage:50,ifcrush:"tp @s ~ ~ ~",remain:{},track:{},effect:"tp @s @s"}
$execute as @e[type=marker,tag=blockscepter_bedrock_explosion,distance=..7] run data modify entity @s data.user set value $(user)

