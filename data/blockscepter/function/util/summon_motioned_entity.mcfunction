$data modify storage blockscepter:args motion set value {entity:"$(entity)",pos:"$(pos)"}
$function blockscepter:util/calc_motion {v:$(motion_percent)}
function blockscepter:util/summon_motioned_entity2 with storage blockscepter:args motion
$data modify entity @n[type=$(entity),tag=blockscepter_summoned] Tags append value [$(Tags)]
