playsound item.blockgun.light master @s ~ ~ ~ 0.5
#生成激光头
execute anchored eyes run summon marker ^ ^ ^1 {Tags:["blockscepter_shot_head","blockscepter_lapis_liser","blockscepter_effect_bullet"],data:{user:1}} 
data modify entity @n[type=marker,tag=blockscepter_lapis_liser] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_lapis_liser] data.user set from entity @s UUID
execute store result entity @n[type=marker,tag=blockscepter_lapis_liser] data.user_id int 1 run scoreboard players get @s bs.uuid0
data merge entity @n[type=marker,tag=blockscepter_lapis_liser] {data:{trail_particle:"particle dust{color:[0d,0d,1d],scale:1} ~ ~ ~ 0.1 0.1 0.1 2 3 force",check_mode:"unless",breakable:"#blockscepter:air",life_ticks:30,v:4,damage:12,damage_type:"magic",pass_by_entity:"effect give @s levitation 5 2",on_crush:"function blockscepter:scepter_use/lapis_block2 with entity @s data",crush_on_entity:{}}}

function blockscepter:util/cooldown_start {cd:5}