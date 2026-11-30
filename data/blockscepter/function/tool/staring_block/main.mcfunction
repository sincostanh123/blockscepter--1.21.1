execute anchored eyes run tp @n[tag=staring_marker,type=marker] ^ ^ ^
data modify entity @n[tag=staring_marker,type=marker] Rotation set from entity @s Rotation
$scoreboard players set #T _val $(distance)
scoreboard players set #t _val 0
 
execute as @n[tag=staring_marker,type=marker] at @s if block ~ ~ ~ #blockscepter:air run function blockscepter:tool/staring_block/circulate