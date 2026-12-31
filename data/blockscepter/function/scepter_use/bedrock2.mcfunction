# tag @s add blockscepter_explosion_core
function blockscepter:util/summon_marker_sphere {Tags:'["blockscepter_shot_head","blockscepter_bedrock_explosion","blockscepter_block_bullet"]',r:2}
execute as @e[type=marker,tag=blockscepter_bedrock_explosion,distance=..7] facing entity @s eyes run tp ~ ~ ~
execute as @e[type=marker,tag=blockscepter_bedrock_explosion,distance=..7] run data modify entity @s data set value {block:"minecraft:bedrock",check_mode:"if",breakable:"#blockscepter:void",life_ticks:4,v:3,damage:50,damage_type:"out_of_world",on_crush:"tp @s ~ ~ ~",keep_block:{},leave_trail:{},pass_by_entity:"tp @s @s"}
$execute as @e[type=marker,tag=blockscepter_bedrock_explosion,distance=..7] run data modify entity @s data merge value {user:$(user),user_id:$(user_id)}

