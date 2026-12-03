$summon marker ~ ~ ~ {Tags:["blockscepter_calc_motion_args"],data:{entity:"$(entity)",pos:"$(pos)",Motion:1d}}
$function blockscepter:util/calc_motion {v:$(motion_percent)}
data modify entity @n[type=marker,tag=blockscepter_calc_motion_args] data.Motion set from entity @n[type=marker,tag=blockscepter_calc_motion_args] Motion
function blockscepter:util/summon_motioned_entity2 with entity @n[type=marker,tag=blockscepter_calc_motion_args] data
$data modify entity @n[type=$(entity),tag=blockscepter_summoned] Tags append value [$(Tags)]
kill @n[type=marker,tag=blockscepter_calc_motion_args]