summon marker ~ ~ ~ {Tags:["mine_marker"],data:{fortune:0,silk_touch:0}}
data modify entity @n[type=marker,tag=mine_marker] data.fortune set from entity @s Inventory[-1].components."minecraft:enchantments".levels."minecraft:fortune"
data modify entity @n[type=marker,tag=mine_marker] data.silk_touch set from entity @s Inventory[-1].components."minecraft:enchantments".levels."minecraft:silk_touch"

summon marker ^ ^ ^ {Tags:["staring_marker"]}
function blockscepter:tool/staring_block/main {distance:6}

execute as @n[tag=staring_marker,type=marker] at @s unless block ~ ~ ~ air run function blockscepter:scepter_use/pickaxe2 with entity @n[type=marker,tag=mine_marker] data
kill @n[type=marker,tag=mine_marker]
kill @n[type=marker,tag=staring_marker]
