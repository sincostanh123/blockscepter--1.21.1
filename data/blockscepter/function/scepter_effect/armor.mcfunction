execute if score @s bs.armor_tick matches ..0 run attribute @s minecraft:generic.armor modifier remove blockscepter:armor_scepter
execute if score @s bs.armor_tick matches ..0 run attribute @s minecraft:generic.armor_toughness modifier remove blockscepter:armor_scepter
execute if score @s bs.armor_tick matches ..0 run return fail
scoreboard players remove @s bs.armor_tick 1
$function blockscepter:util/effect_bossbar_tick {effect:"armor",effect_score_id:"bs.armor_tick",user_id:$(user_id)}


