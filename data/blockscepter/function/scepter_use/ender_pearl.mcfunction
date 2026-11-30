execute anchored eyes run summon marker ~ ~ ~ {Tags:["staring_marker"],data:{distance:50}}
function blockscepter:tool/staring_block/main {distance:50}
#tp @s @n[type=marker,tag=staring_marker]
$execute as @n[type=marker,tag=staring_marker] at @s unless block ~ ~ ~ #blockscepter:air run tp @p[nbt={UUID:$(user)}] @s
execute as @n[type=marker,tag=staring_marker] at @s if block ~ ~ ~ #blockscepter:air run say "out of range!"
execute at @s run tp @s ~ ~1 ~
kill @n[tag=staring_marker,type=marker]

execute at @s run playsound entity.player.teleport
execute at @s run particle portal ^ ^ ^1 0.8 0.8 0.8 0 80
function blockscepter:tool/cd/cd1 {cd:15}