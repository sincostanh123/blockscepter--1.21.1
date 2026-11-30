playsound entity.player.hurt_freeze
execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^1 ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^-1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^-1 ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}


$execute as @e[tag=blockscepter_ice,type=marker,distance=..5] run data modify entity @s data.user set value $(user)
$execute as @e[tag=blockscepter_ice,type=marker,distance=..5] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_ice,type=marker,distance=..5] run data merge entity @s {data:{particle:"particle minecraft:dust_color_transition{from_color:[0.5d,0.5d,1d],to_color:[0.8d,0.8d,1d],scale:2} ~ ~ ~ 0.5 0.5 0.5 0 5",condition:"unless",break:"#blockscepter:air",time:16,v:2,damage:17,effect:"data merge entity @s {TicksFrozen:1000s}"}}

function blockscepter:util/cooldown_start {cd:20}