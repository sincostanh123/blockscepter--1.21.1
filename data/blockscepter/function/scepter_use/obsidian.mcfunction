#function blockstaff:tool/summon_ball {Tags:'["shot_head","obsidian_ball","block_bullet"]',r:2}
execute anchored eyes run summon marker ^ ^ ^3 {Tags:["shot_head","obsidian_ball","block_bullet","ball_core"],data:{user:1}}
#data modify entity @n[tag=ball_core,type=marker] Rotation set from entity @s Rotation
execute as @n[tag=ball_core,type=marker] at @s run function blockscepter:tool/summon_ball {Tags:'["shot_head","obsidian_ball","block_bullet"]',r:2}
$execute as @e[tag=obsidian_ball,type=marker,distance=..10] run data modify entity @s data.user set value $(user)
$execute as @e[tag=obsidian_ball,type=marker,distance=..10] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=obsidian_ball,type=marker,distance=..10] run data merge entity @s {data:{block:"minecraft:obsidian",condition:"if",break:"#blockscepter:unbreak",time:3,v:2,damage:30,ifcrush:"tp @s ~ ~ ~",remain:{},effect:"tp @s @s"}}
playsound item.blockgun.hit
function blockscepter:tool/cd/cd1 {cd:20}