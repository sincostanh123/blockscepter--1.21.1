playsound entity.tnt.primed
function blockscepter:util/summon_motioned_entity {entity:"tnt",pos:"^ ^ ^1",motion_percent:0.015,Tags:""}
data modify entity @n[type=tnt,tag=blockscepter_summoned] fuse set value 35
function blockscepter:util/cooldown_start {cd:5}
