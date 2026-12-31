execute anchored eyes run tp @n[tag=blockscepter_staring_block_args,type=marker] ^ ^ ^
data modify entity @n[tag=blockscepter_staring_block_args,type=marker] Rotation set from entity @s Rotation
$scoreboard players set #T bs.val $(distance)
scoreboard players set #c bs.val 10
scoreboard players operation #T bs.val *= #c bs.val
scoreboard players set #t bs.val 0
 
execute as @n[tag=blockscepter_staring_block_args,type=marker] at @s if block ~ ~ ~ #blockscepter:air run function blockscepter:util/staring_block_step