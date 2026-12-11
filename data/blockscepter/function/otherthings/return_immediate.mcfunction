summon marker ~ ~ ~ {Tags:["blockscepter_return_immediate_args"],data:{x:0,y:0,z:0,dimension:""}}
data modify entity @n[type=marker,tag=blockscepter_return_immediate_args] data.x set from entity @s LastDeathLocation.pos[0]
data modify entity @n[type=marker,tag=blockscepter_return_immediate_args] data.y set from entity @s LastDeathLocation.pos[1]
data modify entity @n[type=marker,tag=blockscepter_return_immediate_args] data.z set from entity @s LastDeathLocation.pos[2]
data modify entity @n[type=marker,tag=blockscepter_return_immediate_args] data.dimension set from entity @s LastDeathLocation.dimension
function blockscepter:otherthings/return_immediate2 with entity @n[type=marker,tag=blockscepter_return_immediate_args] data
kill @n[type=marker,tag=blockscepter_return_immediate_args]