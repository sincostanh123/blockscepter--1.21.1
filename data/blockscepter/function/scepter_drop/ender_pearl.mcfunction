execute anchored eyes run summon ender_pearl ^ ^ ^1 {Tags:["blockscepter_summoned"]}
data modify entity @n[type=ender_pearl,tag=blockscepter_summoned] Owner set from entity @s UUID
execute anchored eyes run summon marker ~ ~ ~ {Tags:["blockscepter_calc_motion_args"]}
function blockscepter:util/calc_motion {v:0.015}
data modify entity @n[type=ender_pearl,tag=blockscepter_summoned] Motion set from entity @n[type=marker,tag=blockscepter_calc_motion_args] Motion

function blockscepter:util/cooldown_start {cd:10}