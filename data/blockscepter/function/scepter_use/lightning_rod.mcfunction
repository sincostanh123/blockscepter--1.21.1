$kill @e[type=arrow,nbt={Owner:$(user)}]
summon marker ~ ~ ~ {Tags:["blockscepter_staring_block_args"],data:{distance:50}}
function blockscepter:util/staring_block_cast {distance:50}
execute as @n[type=marker,tag=blockscepter_staring_block_args] at @s run summon lightning_bolt ~ ~ ~
kill @n[tag=blockscepter_staring_block_args,type=marker]