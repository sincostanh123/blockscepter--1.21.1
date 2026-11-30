execute anchored eyes run summon ender_pearl ^ ^ ^1 {Tags:["summoned"]}
data modify entity @n[type=ender_pearl,tag=summoned] Owner set from entity @s UUID
execute anchored eyes run summon marker ~ ~ ~ {Tags:["motion_marker"]}
function blockscepter:tool/get_motion {v:0.015}
data modify entity @n[type=ender_pearl,tag=summoned] Motion set from entity @n[type=marker,tag=motion_marker] Motion

function blockscepter:tool/cd/cd1 {cd:10}