data modify storage blockscepter:args pickaxe set value {fortune:0,silk_touch:0}
data modify storage blockscepter:args pickaxe.fortune set from entity @s Inventory[-1].components."minecraft:enchantments".levels."minecraft:fortune"
data modify storage blockscepter:args pickaxe.silk_touch set from entity @s Inventory[-1].components."minecraft:enchantments".levels."minecraft:silk_touch"

summon marker ^ ^ ^ {Tags:["blockscepter_staring_block_args"]}
function blockscepter:util/staring_block_cast {distance:6}

execute as @n[tag=blockscepter_staring_block_args,type=marker] at @s unless block ~ ~ ~ air unless block ~ ~ ~ #blockscepter:unbreak run function blockscepter:scepter_use/pickaxe2 with storage blockscepter:args pickaxe
kill @n[type=marker,tag=blockscepter_staring_block_args]
