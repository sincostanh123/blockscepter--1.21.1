execute if score @s bs.dispenser_mode matches 0 run function blockscepter:util/summon_motioned_entity {entity:"arrow",pos:"^ ^ ^1",motion_percent:0.05,Tags:""}
execute if score @s bs.dispenser_mode matches 0 run function blockscepter:util/summon_motioned_entity {entity:"arrow",pos:"^0.7 ^ ^1",motion_percent:0.05,Tags:""}
execute if score @s bs.dispenser_mode matches 0 run function blockscepter:util/summon_motioned_entity {entity:"arrow",pos:"^-0.7 ^ ^1",motion_percent:0.05,Tags:""}

execute if score @s bs.dispenser_mode matches 1 run function blockscepter:util/summon_motioned_entity {entity:"firework_rocket",pos:"^ ^ ^1",motion_percent:0.015,Tags:""}
data merge entity @n[type=firework_rocket,tag=blockscepter_summoned] {FireworksItem:{id:"firework_rocket",components:{"minecraft:fireworks":{flight_duration:3b,explosions:[{colors:[16711680,16776960,16753920],has_trail:1b,has_twinkle:1b,shape:"small_ball"},{colors:[16711680,16776960,16753920],has_trail:1b,has_twinkle:1b,shape:"small_ball"},{colors:[16711680,16776960,16753920],has_trail:1b,has_twinkle:1b,shape:"small_ball"},{colors:[16711680,16776960,16753920],has_trail:1b,has_twinkle:1b,shape:"small_ball"},{colors:[16711680,16776960,16753920],has_trail:1b,has_twinkle:1b,shape:"small_ball"}]}}},LifeTime:30,ShotAtAngle:1b}
data modify entity @n[type=firework_rocket,tag=blockscepter_summoned] Rotation set from entity @s Rotation
data modify entity @n[distance=..3,tag=blockscepter_summoned] Owner set from entity @s UUID

scoreboard players add @s bs.dispenser_mode 1
execute if score @s bs.dispenser_mode matches 2.. run scoreboard players set @s bs.dispenser_mode 0