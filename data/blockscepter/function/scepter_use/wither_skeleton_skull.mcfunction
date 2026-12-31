# function blockscepter:util/calc_motion {v:0.020}
# execute anchored eyes run summon wither_skull ^ ^ ^1.5 {Tags:["blockscepter_summoned"]}
# execute anchored eyes run summon wither_skull ^0.7 ^ ^1 {Tags:["blockscepter_summoned"]}
# execute anchored eyes run summon wither_skull ^-0.7 ^ ^1 {Tags:["blockscepter_summoned"]}
# execute as @e[type=wither_skull,tag=blockscepter_summoned,distance=..4] run data modify entity @s Motion set from storage blockscepter:args motion.Motion

function blockscepter:util/summon_motioned_entity {entity:"wither_skull",pos:"^ ^ ^1.5",motion_percent:0.02,Tags:""}
function blockscepter:util/summon_motioned_entity {entity:"wither_skull",pos:"^-0.7 ^ ^1",motion_percent:0.02,Tags:""}
function blockscepter:util/summon_motioned_entity {entity:"wither_skull",pos:"^0.7 ^ ^1",motion_percent:0.02,Tags:""}

playsound entity.wither.shoot
function blockscepter:util/cooldown_start {cd:10}