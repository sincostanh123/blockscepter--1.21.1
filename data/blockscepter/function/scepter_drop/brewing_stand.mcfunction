summon marker ~ ~ ~ {Tags:["motion_marker"]}
function blockscepter:tool/get_motion {v:0.01}


execute anchored eyes run summon potion ^ ^ ^2 {Tags:["summoned"],Item:{id:"splash_potion",components:{"minecraft:potion_contents":{custom_effects:[{id:"minecraft:poison",duration:1800,amplifier:1},{id:"minecraft:weakness",duration:1800,amplifier:1},{id:"minecraft:instant_damage",duration:1800,amplifier:1},{id:"minecraft:slowness",duration:1800,amplifier:3}]}}}}
data modify entity @n[type=potion,tag=summoned] Motion set from entity @n[tag=motion_marker,type=marker] Motion
data modify entity @n[type=potion,tag=summoned] Owner set from entity @s UUID
kill @n[type=marker,tag=motion_marker]

#schedule function blockscepter:freeze 5t append