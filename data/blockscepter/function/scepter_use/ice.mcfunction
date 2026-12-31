playsound entity.player.hurt_freeze
execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^1 ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^-1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^-1 ^2 {Tags:["blockscepter_shot_head","blockscepter_ice","blockscepter_effect_bullet"],data:{user:1}}

$execute as @e[tag=blockscepter_ice,type=marker,distance=..5] run data modify entity @s data merge value {user:$(user),user_id:$(user_id)}
$execute as @e[tag=blockscepter_ice,type=marker,distance=..5] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_ice,type=marker,distance=..5] run data merge entity @s {data:{trail_particle:"particle minecraft:dust_color_transition{from_color:[0.5d,0.5d,1d],to_color:[0.8d,0.8d,1d],scale:2} ~ ~ ~ 0.5 0.5 0.5 0 5",check_mode:"unless",breakable:"#blockscepter:air",life_ticks:16,v:2,damage:17,damage_type:"freeze",pass_by_entity:"data merge entity @s {TicksFrozen:1000s}",on_crush:"tp @s @s"}}

function blockscepter:util/cooldown_start {cd:20}