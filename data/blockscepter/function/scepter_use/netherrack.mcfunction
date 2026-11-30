summon marker ~ ~ ~ {Tags:["shot_head","block_bullet","netherrack_ball","ball_core","staring_marker"]}
function blockscepter:tool/staring_block/main {distance:10}
execute as @n[tag=ball_core,type=marker] at @s run tag @e[distance=..2,type=!item] add _netherrack_tagged

execute as @n[tag=ball_core,type=marker] at @s run tp @s ~ ~7 ~
data modify entity @n[tag=ball_core,type=marker] Rotation set value [0f,90f]

execute as @n[tag=ball_core,type=marker] at @s run function blockscepter:tool/summon_ball {Tags:'["shot_head","netherrack_ball","block_bullet"]',r:2}

$execute as @e[tag=netherrack_ball,type=marker,distance=..25] run data modify entity @s data.user set value $(user)
execute as @e[tag=netherrack_ball,type=marker,distance=..25] run data modify entity @s Rotation set value [0f,90f]
execute as @e[tag=netherrack_ball,type=marker,distance=..25] run data merge entity @s {data:{block:"minecraft:netherrack",condition:"unless",break:"#blockscepter:easybreak",time:9,v:1,damage:1,ifcrush:"tp @s ~ ~ ~",remain:{},effect:"tp ~ ~-3 ~"}}

function blockscepter:tool/cd/cd1 {cd:20}
#execute as @e[type=!item,distance=..0.5,nbt=!{UUID:$(user)}] at @s run tp ~ ~-1 ~