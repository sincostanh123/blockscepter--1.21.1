execute anchored eyes run summon marker ^ ^ ^1 {Tags:["blockscepter_shot_head","blockscepter_block_bullet","blockscepter_bedrock_bullet"],data:{user:0,id:0}}
data modify entity @n[type=marker,tag=blockscepter_bedrock_bullet] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_bedrock_bullet] data.user set from entity @s UUID
data merge entity @n[type=marker,tag=blockscepter_bedrock_bullet] {data:{block:"minecraft:bedrock",condition:"if",break:"#blockscepter:void",time:21,v:5,damage:50,ifcrush:"tp @s ~ ~ ~",effect:"tp @s @s"}}
