#生成tnt头
execute anchored eyes run summon marker ^ ^ ^ {Tags:["shot_head","tnt_bullet","block_bullet"],data:{user:1,block:"minecraft:tnt"}} 
data modify entity @n[type=marker,tag=tnt_bullet] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=tnt_bullet] data.user set from entity @s UUID
data merge entity @n[type=marker,tag=tnt_bullet] {data:{block:"minecraft:tnt",condition:"unless",break:"#blockscepter:air",time:30,v:3,damage:1,ifcrush:"summon tnt ^ ^ ^0.75 {fuse:10,NoGravity:1b,explosion_power:4}",effect:"tp @s @s",crush_entity:{}}}
