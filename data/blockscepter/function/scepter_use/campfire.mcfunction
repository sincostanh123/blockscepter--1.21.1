#particle minecraft:flame ^ ^1.6 ^3 0.3 0.3 0.3 0 50 force
playsound item.blockgun.fire

execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^1 ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^-1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^-1 ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}

$execute as @e[tag=blockscepter_flame,type=marker,distance=..5] run data modify entity @s data.user set value $(user)
$execute as @e[tag=blockscepter_flame,type=marker,distance=..5] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_flame,type=marker,distance=..5] run data merge entity @s {data:{particle:"function blockscepter:scepter_use/campfire2",condition:"unless",break:"#blockscepter:easybreak",time:10,v:2,damage:20,effect:"data modify entity @s Fire set value 200s"}}





function blockscepter:util/cooldown_start {cd:20}