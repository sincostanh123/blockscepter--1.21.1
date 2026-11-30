execute anchored eyes run summon marker ~ ~ ~ {Tags:["blockscepter_staring_block_args"],data:{distance:50}}
function blockscepter:util/staring_block_cast {distance:50}
#tp @s @n[type=marker,tag=blockscepter_staring_block_args]
$execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s unless block ~ ~ ~ #blockscepter:air run tp @p[nbt={UUID:$(user)}] @s
execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s if block ~ ~ ~ #blockscepter:air run say "out of range!"
execute at @s run tp @s ~ ~1 ~
kill @n[tag=blockscepter_staring_block_args,type=marker]

execute at @s run playsound entity.player.teleport
execute at @s run particle portal ^ ^ ^1 0.8 0.8 0.8 0 80
function blockscepter:util/cooldown_start {cd:15}