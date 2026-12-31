#生成tnt头
execute anchored eyes run summon marker ^ ^ ^ {Tags:["blockscepter_shot_head","blockscepter_tnt_bullet","blockscepter_block_bullet"],data:{user:1,block:"minecraft:tnt"}}
data modify entity @n[type=marker,tag=blockscepter_tnt_bullet] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_tnt_bullet] data.user set from entity @s UUID
execute store result entity @n[type=marker,tag=blockscepter_tnt_bullet] data.user_id int 1 run scoreboard players get @s bs.uuid0
data merge entity @n[type=marker,tag=blockscepter_tnt_bullet] {data:{block:"minecraft:tnt",check_mode:"unless",breakable:"#blockscepter:air",life_ticks:30,v:3,damage:1,damage_type:"generic",on_crush:"summon tnt ^ ^ ^ {fuse:10,NoGravity:1b,explosion_power:4}",pass_by_entity:"tp @s @s",crush_on_entity:{}}}
