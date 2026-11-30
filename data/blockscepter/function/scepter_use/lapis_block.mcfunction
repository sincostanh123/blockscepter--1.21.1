playsound item.blockgun.light master @s ~ ~ ~ 0.5
#生成激光头
execute anchored eyes run summon marker ^ ^ ^1 {Tags:["shot_head","lapis_liser","effect_bullet"],data:{user:1}} 
data modify entity @n[type=marker,tag=lapis_liser] Rotation set from entity @s Rotation
data modify entity @n[type=marker,tag=lapis_liser] data.user set from entity @s UUID
data merge entity @n[type=marker,tag=lapis_liser] {data:{particle:"particle dust{color:[0d,0d,1d],scale:3} ~ ~ ~ ~ ~ ~ 1 0 force",condition:"unless",break:"#blockscepter:air",time:30,v:4,damage:12,effect:"effect give @s levitation 5 2"}}
#scoreboard players set @n[type=marker,tag=lapis_liser] last_ticks 100