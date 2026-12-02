summon marker ~ ~ ~ {Tags:["blockscepter_calc_motion_args"]}
function blockscepter:util/calc_motion {v:0.015}

execute anchored eyes run summon breeze_wind_charge ^ ^ ^-1 {Tags:["blockscepter_summoned"]}
data modify entity @n[type=breeze_wind_charge,tag=blockscepter_summoned] Motion set from entity @n[tag=blockscepter_calc_motion_args,type=marker] Motion
# data modify entity @n[type=breeze_wind_charge,tag=blockscepter_summoned] Owner set from entity @s UUID

kill @n[type=marker,tag=blockscepter_calc_motion_args]