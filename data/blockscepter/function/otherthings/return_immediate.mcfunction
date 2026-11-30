summon marker ~ ~ ~ {Tags:["fp.ri_args"],data:{x:0,y:0,z:0,dimension:""}}
data modify entity @n[type=marker,tag=fp.ri_args] data.x set from entity @s LastDeathLocation.pos[0]
data modify entity @n[type=marker,tag=fp.ri_args] data.y set from entity @s LastDeathLocation.pos[1]
data modify entity @n[type=marker,tag=fp.ri_args] data.z set from entity @s LastDeathLocation.pos[2]
data modify entity @n[type=marker,tag=fp.ri_args] data.dimension set from entity @s LastDeathLocation.dimension
function blockscepter:return_immediate2 with entity @n[type=marker,tag=fp.ri_args] data
kill @n[type=marker,tag=fp.ri_args]