function blockscepter:util/summon_motioned_entity {entity:"ender_pearl",pos:"^ ^ ^1",motion_percent:0.015,Tags:""}
data modify entity @n[type=ender_pearl,tag=blockscepter_summoned] Owner set from entity @s UUID
