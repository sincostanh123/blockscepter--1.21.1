
execute anchored eyes run summon marker ^ ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_lightning_bullet","blockscepter_block_bullet"],data:{user:1,block:"minecraft:lightning_rod"}} 
data modify entity @n[type=marker,tag=blockscepter_lightning_bullet] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_lightning_bullet] data.user set from entity @s UUID
data merge entity @n[type=marker,tag=blockscepter_lightning_bullet] {data:{block:"minecraft:lightning_rod[facing=down]",condition:"unless",break:"#blockscepter:easybreak",time:30,v:3,damage:1,ifcrush:"summon lightning_bolt ^ ^ ^0.75",effect:"summon lightning_bolt ~ ~ ~"}}
#execute as @e[distance=..1.6,type=!item,nbt=!{UUID:$(user)}] run summon lightning_bolt ~ ~ ~