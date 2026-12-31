execute unless data entity @s LastDeathLocation run return fail
data modify storage blockscepter:args death set from entity @s LastDeathLocation
data modify storage blockscepter:args death.x set from storage blockscepter:args death.pos[0]
data modify storage blockscepter:args death.y set from storage blockscepter:args death.pos[1]
data modify storage blockscepter:args death.z set from storage blockscepter:args death.pos[2]
function blockscepter:otherthings/return_immediate2 with storage blockscepter:args death
