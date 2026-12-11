#say main
scoreboard players set @s bs.move_in_tick 0

function blockscepter:util/bullet_effect_step with entity @s data

scoreboard players add @s bs.last_ticks 1
#$execute if score @s bs.last_ticks matches $(life_ticks).. run $(on_crush)
$execute if score @s bs.last_ticks matches $(life_ticks).. run kill @s

