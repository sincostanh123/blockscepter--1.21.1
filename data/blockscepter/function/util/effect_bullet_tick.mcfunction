#say main
$execute $(check_mode) block ~ ~ ~ $(breakable) run kill @s
$execute $(check_mode) block ~ ~ ~ $(breakable) run return fail

scoreboard players set @s bs.move_in_tick 0

function blockscepter:util/effect_bullet_step with entity @s data

scoreboard players add @s bs.last_ticks 1
#$execute if score @s bs.last_ticks matches $(life_ticks).. run $(on_crush)
$execute if score @s bs.last_ticks matches $(life_ticks).. run kill @s

