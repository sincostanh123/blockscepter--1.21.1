execute anchored eyes run tp @n[tag=blockscepter_staring_block_args,type=marker] ^ ^ ^
data modify entity @n[tag=blockscepter_staring_block_args,type=marker] Rotation set from entity @s Rotation
$scoreboard players set #T _val $(distance)
scoreboard players set #c _val 10
scoreboard players operation #T _val *= #c _val
scoreboard players set #t _val 0
 
execute as @n[tag=blockscepter_staring_block_args,type=marker] at @s if block ~ ~ ~ #blockscepter:air run function blockscepter:util/staring_block_step