execute anchored eyes run summon marker ^ ^ ^1 {Tags:["blockscepter_shot_head","blockscepter_block_bullet","blockscepter_bedrock_bullet"],data:{user:0,user_id:0}}
data modify entity @n[type=marker,tag=blockscepter_bedrock_bullet] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_bedrock_bullet] data.user set from entity @s UUID
execute store result entity @n[type=marker,tag=blockscepter_bedrock_bullet] data.user_id int 1 run scoreboard players get @s bs.uuid0
data merge entity @n[type=marker,tag=blockscepter_bedrock_bullet] {data:{block:"minecraft:bedrock",check_mode:"if",breakable:"#blockscepter:void",life_ticks:21,v:5,damage:50,damage_type:"out_of_world",on_crush:"tp @s ~ ~ ~",pass_by_entity:"tp @s @s"}}
