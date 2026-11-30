#$kill @e[type=arrow,nbt={Owner:$(user)}]
playsound item.blockgun.light master @s ~ ~ ~ 0.5

execute anchored eyes run summon marker ^ ^ ^1 {Tags:["blockscepter_shot_head","blockscepter_redstone_liser","blockscepter_effect_bullet"],data:{user:0}}
data modify entity @n[type=marker,tag=blockscepter_redstone_liser] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=blockscepter_redstone_liser] data.user set from entity @s UUID
data merge entity @n[type=marker,tag=blockscepter_redstone_liser] {data:{particle:"particle dust{color:[1d,0d,0d],scale:2} ~ ~ ~ ~ ~ ~ 1 0 force",condition:"if",break:"#blockscepter:hardbreak",time:30,v:4,damage:20,effect:"tp @s @s"}}

function blockscepter:util/cooldown_start {cd:15}