function blockscepter:util/summon_motioned_entity {entity:"fireball",pos:"^ ^ ^2",motion_percent:0.020,Tags:""}
data modify entity @n[type=fireball,tag=blockscepter_summoned] Owner set from entity @s UUID
playsound item.firecharge.use