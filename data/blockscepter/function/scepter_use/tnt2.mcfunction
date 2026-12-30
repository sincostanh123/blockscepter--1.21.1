execute store result score @s bs._val run data get entity @s OnGround
execute if score @s bs._val matches 1 run data modify entity @s fuse set value -1
execute unless block ~ ~1 ~ #blockscepter:air run data modify entity @s fuse set value -1

execute unless block ~-1 ~ ~ #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:0,range:"..51"}
execute unless block ~1 ~ ~ #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:0,range:"50.."}
execute unless block ~ ~ ~-1 #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:2,range:"..51"}
execute unless block ~ ~ ~1 #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:2,range:"50.."}
execute unless block ~-1 ~1 ~ #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:0,range:"..51"}
execute unless block ~1 ~1 ~ #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:0,range:"50.."}
execute unless block ~ ~1 ~-1 #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:2,range:"..51"}
execute unless block ~ ~1 ~1 #blockscepter:air run function blockscepter:scepter_use/tnt2_block_check {axis:2,range:"50.."}

execute as @n[type=!item,dx=0,dy=0,dz=0,distance=0.001..] run function blockscepter:scepter_use/tnt2_entity_check