execute store result score @s bs.owner_id run data get entity @s UUID[0]
scoreboard players operation @s bs.owner_id -= @n[type=tnt,tag=blockscepter_summoned] bs.owner_id
execute unless score @s bs.owner_id matches 0 run data merge entity @n[type=tnt,tag=blockscepter_summoned] {fuse:-1}