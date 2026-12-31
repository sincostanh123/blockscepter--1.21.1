playsound item.blockgun.fire

execute anchored eyes run summon marker ^ ^ ^3 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^1 ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^-1 ^ ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}
execute anchored eyes run summon marker ^ ^-1 ^2 {Tags:["blockscepter_shot_head","blockscepter_flame","blockscepter_effect_bullet"],data:{user:1}}

$execute as @e[tag=blockscepter_flame,type=marker,distance=..5] run data modify entity @s data merge value {user:$(user),user_id:$(user_id)}
$execute as @e[tag=blockscepter_flame,type=marker,distance=..5] run data modify entity @s Rotation set from entity @p[nbt={UUID:$(user)}] Rotation
execute as @e[tag=blockscepter_flame,type=marker,distance=..5] run data merge entity @s {data:{trail_particle:"function blockscepter:scepter_use/campfire2",check_mode:"unless",breakable:"#blockscepter:easybreak",life_ticks:10,v:2,damage:20,damage_type:"in_fire",pass_by_entity:"data modify entity @s Fire set value 200s",on_crush:"tp @s @s"}}

function blockscepter:util/cooldown_start {cd:20}