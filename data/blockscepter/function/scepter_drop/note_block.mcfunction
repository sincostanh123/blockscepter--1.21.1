#$kill @e[type=arrow,nbt={Owner:$(user)}]
playsound block.note_block.banjo master @s ~ ~ ~ 0.5

execute anchored eyes run summon marker ^ ^ ^1 {Tags:["blockscepter_shot_head","blockscepter_note_liser","blockscepter_effect_bullet"],data:{user:0}}
data modify entity @n[type=marker,tag=blockscepter_note_liser] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_note_liser] data.user set from entity @s UUID
data merge entity @n[type=marker,tag=blockscepter_note_liser] {data:{particle:"particle note ~ ~ ~ 0 0 0 0 4 force",condition:"unless",break:"air",time:20,v:3,damage:7,effect:"tp @s @s"}}

function blockscepter:util/cooldown_start {cd:10}