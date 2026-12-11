execute if score @s bs.bless_tick matches ..0 run return fail
scoreboard players remove @s bs.bless_tick 1
execute if data entity @s active_effects[{id:"minecraft:darkness"}] run effect clear @s darkness
execute if data entity @s active_effects[{id:"minecraft:slowness"}] run effect clear @s slowness
execute if data entity @s active_effects[{id:"minecraft:blindness"}] run effect clear @s blindness
execute if data entity @s active_effects[{id:"minecraft:poison"}] run effect clear @s poison
execute if data entity @s active_effects[{id:"minecraft:nausea"}] run effect clear @s nausea
execute if data entity @s active_effects[{id:"minecraft:hunger"}] run effect clear @s hunger
execute if data entity @s active_effects[{id:"minecraft:weakness"}] run effect clear @s weakness
execute if data entity @s active_effects[{id:"minecraft:wither"}] run effect clear @s wither
execute if data entity @s active_effects[{id:"minecraft:unluck"}] run effect clear @s unluck
execute if data entity @s active_effects[{id:"minecraft:mining_fatigue"}] run effect clear @s mining_fatigue
execute if data entity @s active_effects[{id:"minecraft:levitation"}] run effect clear @s levitation

$function blockscepter:util/effect_bossbar_tick {effect:"blessed",effect_score_id:"bs.bless_tick",user_id:$(user_id)}

