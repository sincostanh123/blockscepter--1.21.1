execute as @a run execute store result score @s bs.owner_id run scoreboard players get @s bs.uuid0
execute as @a run scoreboard players operation @s bs.owner_id -= @n[type=tnt,tag=blockscepter_summoned] bs.owner_id
execute as @a if score @s bs.owner_id matches 0 run tag @s add blockscepter_tnt_user
execute as @e[distance=..6,tag=!blockscepter_tnt_user] run damage @s 0 player_attack by @n[tag=blockscepter_tnt_user]
execute as @a[tag=blockscepter_tnt_user] run tag @s remove blockscepter_tnt_user