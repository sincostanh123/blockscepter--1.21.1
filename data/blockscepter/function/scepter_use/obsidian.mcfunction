execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_obsidian_ball","blockscepter_block_bullet","blockscepter_ball_core"],data:{user:1}}
execute as @n[tag=blockscepter_ball_core,type=marker] at @s run function blockscepter:util/summon_marker_sphere {Tags:'["blockscepter_shot_head","blockscepter_obsidian_ball","blockscepter_block_bullet"]',r:2}
$execute as @e[tag=blockscepter_obsidian_ball,type=marker,distance=..10] run data modify entity @s data.user set value $(user)
$execute as @e[tag=blockscepter_obsidian_ball,type=marker,distance=..10] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_obsidian_ball,type=marker,distance=..10] run data merge entity @s {data:{block:"minecraft:obsidian",check_mode:"if",breakable:"#blockscepter:unbreak",life_ticks:3,v:2,damage:30,damage_type:"generic",on_crush:"tp @s ~ ~ ~",keep_block:{},pass_by_entity:"tp @s @s"}}
playsound item.blockgun.hit
function blockscepter:util/cooldown_start {cd:20}