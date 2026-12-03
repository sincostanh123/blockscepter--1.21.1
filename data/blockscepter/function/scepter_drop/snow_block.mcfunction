function blockscepter:util/summon_motioned_entity {entity:"snowball",pos:"^ ^ ^2",motion_percent:0.015,Tags:""}
data modify entity @n[type=snowball,tag=blockscepter_summoned] Owner set from entity @s UUID
