execute if score @s bs.bless_tick matches ..0 run return fail
scoreboard players remove @s bs.bless_tick 1


$function blockscepter:util/effect_bossbar_tick {effect:"blessed",effect_score_id:"bs.bless_tick",user_id:$(user_id)}

