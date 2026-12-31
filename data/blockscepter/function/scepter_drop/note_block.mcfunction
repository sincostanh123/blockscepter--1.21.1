playsound block.note_block.banjo master @s ~ ~ ~ 0.5

execute anchored eyes run summon marker ^ ^ ^1 {Tags:["blockscepter_shot_head","blockscepter_note_liser","blockscepter_effect_bullet"],data:{user:0}}
data modify entity @n[type=marker,tag=blockscepter_note_liser] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_note_liser] data.user set from entity @s UUID
execute store result entity @n[type=marker,tag=blockscepter_note_liser] data.user_id int 1 run scoreboard players get @s bs.uuid0
data merge entity @n[type=marker,tag=blockscepter_note_liser] {data:{trail_particle:"particle note ~ ~ ~ 0 0 0 0 4 force",check_mode:"unless",breakable:"air",life_ticks:20,v:3,damage:7,damage_type:"magic",pass_by_entity:"tp @s @s",on_crush:"tp @s @s"}}

function blockscepter:util/cooldown_start {cd:10}