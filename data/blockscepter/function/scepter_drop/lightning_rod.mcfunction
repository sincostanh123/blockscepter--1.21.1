execute anchored eyes run summon marker ^ ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_lightning_bullet","blockscepter_block_bullet"],data:{user:1,block:"minecraft:lightning_rod"}}
data modify entity @n[type=marker,tag=blockscepter_lightning_bullet] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_lightning_bullet] data.user set from entity @s UUID
execute store result entity @n[type=marker,tag=blockscepter_lightning_bullet] data.user_id int 1 run scoreboard players get @s bs.uuid0
data merge entity @n[type=marker,tag=blockscepter_lightning_bullet] {data:{block:"minecraft:lightning_rod[facing=down]",check_mode:"unless",breakable:"#blockscepter:easybreak",life_ticks:30,v:3,damage:0,damage_type:"generic",on_crush:"summon lightning_bolt ^ ^ ^0.75",pass_by_entity:"summon lightning_bolt ~ ~ ~"}}
