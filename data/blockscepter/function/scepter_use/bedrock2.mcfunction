tag @s add explosion_core
function blockscepter:tool/summon_ball {Tags:'["shot_head","bedrock_explosion","block_bullet"]',r:2}
execute as @e[type=marker,tag=bedrock_explosion,distance=..7] facing entity @s eyes run tp ~ ~ ~
execute as @e[type=marker,tag=bedrock_explosion,distance=..7] run data modify entity @s data set value {block:"minecraft:bedrock",condition:"if",break:"#blockscepter:void",time:4,v:3,damage:50,ifcrush:"tp @s ~ ~ ~",remain:{},track:{},effect:"tp @s @s"}
$execute as @e[type=marker,tag=bedrock_explosion,distance=..7] run data modify entity @s data.user set value $(user)

