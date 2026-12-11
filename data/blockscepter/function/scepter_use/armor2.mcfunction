scoreboard players remove @s bs.armor_tick 1
execute if score @s bs.armor_tick matches ..0 run attribute @s minecraft:generic.armor modifier remove blockscepter:armor_scepter
execute if score @s bs.armor_tick matches ..0 run attribute @s minecraft:generic.armor_toughness modifier remove blockscepter:armor_scepter