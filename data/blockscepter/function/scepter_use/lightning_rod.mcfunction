$kill @e[type=arrow,nbt={Owner:$(user)}]
summon marker ~ ~ ~ {Tags:["staring_marker"],data:{distance:50}}
function blockscepter:tool/staring_block/main {distance:50}
execute as @n[type=marker,tag=staring_marker] at @s run summon lightning_bolt ~ ~ ~
kill @n[tag=staring_marker,type=marker]