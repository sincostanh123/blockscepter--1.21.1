playsound entity.tnt.primed
function blockscepter:util/summon_motioned_entity {entity:"tnt",pos:"^ ^ ^1",motion_percent:0.02,Tags:""}
data modify entity @n[type=tnt,tag=blockscepter_summoned] fuse set value 50
execute store result score @n[type=tnt,tag=blockscepter_summoned] bs.owner_id run scoreboard players get @s bs.uuid0
function blockscepter:util/cooldown_start {cd:5}
